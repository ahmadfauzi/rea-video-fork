#!/bin/bash
# Memasang ffmpeg dan CLI rea-video di Claude Code cloud. Aman dijalankan berulang:
# langkah yang sudah selesai dilewati.
#
# Dipakai dengan dua cara:
#   1. Hook SessionStart di .claude/settings.json (sesi yang hanya berisi repo ini).
#   2. Disalin ke kolom "Setup script" di pengaturan environment Claude Code cloud.
#      Cara ini perlu untuk sesi dengan beberapa repo (hook tidak jalan di sesi multi-repo),
#      dan hasilnya ikut di-cache selama skrip selesai dalam ±5 menit.
#
# Di laptop skrip ini langsung keluar, kecuali REA_FORCE_SETUP=1.
# REA_FORK_REF memilih branch/tag/commit fork yang dipasang (default: main).

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ] && [ "${REA_FORCE_SETUP:-}" != "1" ]; then
  exit 0
fi

REPO_URL="https://github.com/ahmadfauzi/rea-video-fork"
REF="${REA_FORK_REF:-main}"
VENV="$HOME/.local/share/rea-video/venv"
log() { echo "[rea-video setup] $*" >&2; }

SUDO=""
if [ "$(id -u)" -ne 0 ] && command -v sudo >/dev/null 2>&1; then SUDO="sudo"; fi

# ---- 1. ffmpeg (tidak terpasang bawaan di VM cloud) ----
if ! command -v ffmpeg >/dev/null 2>&1 || ! command -v ffprobe >/dev/null 2>&1; then
  log "memasang ffmpeg..."
  if ! { $SUDO apt-get update -qq && $SUDO env DEBIAN_FRONTEND=noninteractive apt-get install -y -qq ffmpeg; } >/dev/null 2>&1; then
    log "GAGAL memasang ffmpeg. Cek akses jaringan environment (paket Ubuntu harus diizinkan)."
  fi
fi

# ---- 2. CLI rea-video ----
link_bin() {
  for dir in /usr/local/bin "$HOME/.local/bin"; do
    mkdir -p "$dir" 2>/dev/null || $SUDO mkdir -p "$dir" 2>/dev/null
    if ln -sfn "$VENV/bin/rea-video" "$dir/rea-video" 2>/dev/null \
       || $SUDO ln -sfn "$VENV/bin/rea-video" "$dir/rea-video" 2>/dev/null; then
      log "perintah rea-video ditautkan ke $dir"
      return 0
    fi
  done
  log "tidak bisa menautkan perintah; jalankan langsung: $VENV/bin/rea-video"
}

if [ -x "$VENV/bin/rea-video" ]; then
  command -v rea-video >/dev/null 2>&1 || link_bin
else
  # onnxruntime hanya punya paket untuk Python 3.10-3.14
  PY=""
  for c in python3.12 python3.13 python3.11 python3.14 python3.10 python3; do
    if command -v "$c" >/dev/null 2>&1 \
       && "$c" -c 'import sys; sys.exit(not ((3, 10) <= sys.version_info[:2] <= (3, 14)))' 2>/dev/null; then
      PY="$c"; break
    fi
  done
  if [ -z "$PY" ]; then
    log "GAGAL: tidak ada Python 3.10-3.14."
    exit 0
  fi

  # Pakai salinan repo di sesi ini kalau ada; kalau tidak, ambil fork dari GitHub.
  if [ -n "${CLAUDE_PROJECT_DIR:-}" ] && grep -q '^name = "rea-video"' "$CLAUDE_PROJECT_DIR/pyproject.toml" 2>/dev/null; then
    PKG="$CLAUDE_PROJECT_DIR[ocr]"
  else
    PKG="rea-video[ocr] @ git+$REPO_URL@$REF"
  fi

  log "memasang rea-video dengan $("$PY" --version 2>&1) dari $PKG ..."
  mkdir -p "$(dirname "$VENV")"
  if "$PY" -m venv "$VENV" 2>/dev/null && [ -x "$VENV/bin/pip" ]; then
    PIP=("$VENV/bin/python" -m pip)
  elif command -v uv >/dev/null 2>&1 && uv venv -q -p "$PY" "$VENV"; then
    PIP=(uv pip --python "$VENV/bin/python")
  else
    log "GAGAL membuat virtualenv."
    exit 0
  fi

  if "${PIP[@]}" install -q "$PKG"; then
    # Di Python <= 3.12, paket OCR ikut memasang opencv-python yang bentrok dengan opencv-python-headless.
    if "${PIP[@]}" show opencv-python >/dev/null 2>&1; then
      "${PIP[@]}" uninstall -y -q opencv-python >/dev/null 2>&1 || "${PIP[@]}" uninstall -q opencv-python >/dev/null 2>&1
      "${PIP[@]}" install -q --force-reinstall --no-deps "opencv-python-headless>=4.8,<5"
    fi
    link_bin
  else
    log "GAGAL memasang rea-video. Lihat pesan pip di atas."
    rm -rf "$VENV"
    exit 0
  fi
fi

# ---- 3. Model pemisah suara (±67 MB) dan model efek suara (±149 MB), diunduh sekali dan dicek SHA-256 ----
"$VENV/bin/python" - <<'EOF' 2>/dev/null || log "model belum terunduh; akan diunduh saat bedah pertama"
from rea_video import stems, effects
stems.ensure_model()
effects.ensure_model()
EOF

log "siap. Coba: rea-video --help"
exit 0
