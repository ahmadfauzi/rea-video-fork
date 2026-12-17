# Memakai fork ini di Claude Code cloud

Panduan singkat untuk pemilik fork. Semua perubahan dari upstream (JuneYaooo/rea-video) tercatat di bagian terakhir.

## 1. Pengaturan environment

Buka pengaturan environment di claude.ai/code (bisa environment baru, atau environment yang sudah dipakai pabrik video).

**Akses jaringan.** Pilih **Limited** dengan **Allow package managers** dicentang. Daftar bawaan itu sudah mencakup PyPI, paket Ubuntu (untuk ffmpeg), dan unduhan rilis GitHub (untuk model suara).

Kalau environment memakai pilihan yang hanya mengizinkan package manager tanpa daftar bawaan lengkap, tambahkan domain ini:

- `github.com`
- `objects.githubusercontent.com`
- `release-assets.githubusercontent.com`

**Setup script (disarankan).** Tempel ini di kolom Setup script:

```bash
#!/bin/bash
curl -fsSL https://raw.githubusercontent.com/ahmadfauzi/rea-video-fork/main/scripts/cloud_setup.sh -o /tmp/rea_setup.sh \
  && REA_FORCE_SETUP=1 bash /tmp/rea_setup.sh || true
```

Skrip ini memasang ffmpeg, CLI `rea-video`, dan model pemisah suara (±216 MB). Kalau selesai dalam ±5 menit, hasilnya di-cache, jadi sesi berikutnya langsung siap.

Setup script wajib kalau satu sesi berisi beberapa repo (misalnya fork ini + `videomotion-generation` + repo video), karena di sesi multi-repo hook SessionStart tidak jalan.

Untuk sesi yang hanya berisi repo ini, hook di `.claude/settings.json` menjalankan skrip yang sama secara otomatis. Jadi setup script hanya mempercepat.

## 2. Memberi video ke sesi

Repo ini **publik**. Jangan upload video ke sini.

Cara yang disarankan:

1. Buat repo **privat**, misalnya `video-referensi`.
2. Upload video lewat GitHub web (batas 25 MB per file lewat browser).
3. Saat memulai sesi, lampirkan repo privat itu bersama fork ini.
4. Minta Claude: "Baca `rea-video-fork/CLAUDE.md` dulu, lalu bedah video `video-referensi/<nama>.mp4`." Kalimat pertama penting di sesi multi-repo, supaya aturan fork ini pasti terbaca.

Jangan pakai video yang menampilkan pasien atau data pribadi orang lain.

## 3. Contoh perintah ke Claude

- "Bedah video ini, jelaskan tiap shot dibuat pakai apa."
- "Ini AI atau bukan? Sebutkan buktinya."
- "Bedah video ini lalu buatkan brief untuk pabrik video explainer."

## 4. Batasan

- VM cloud punya sekitar 4 vCPU dan tanpa GPU. Video di atas 1 menit bisa butuh beberapa menit, terutama di bagian pemisahan suara.
- Laporan HTML hanya tersedia dalam Bahasa Inggris atau Mandarin. Jawaban Claude tetap dalam Bahasa Indonesia.
- Akurasi deteksi AI turun pada video yang sudah dikompres ulang oleh TikTok/Instagram. Claude akan melihat frame sendiri untuk mengeceknya.

## 5. Sinkron dengan upstream

Jangan klik "Sync fork" begitu saja. Upstream berubah hampir setiap hari, dan bisa menimpa perubahan di bawah. Kalau mau sinkron, minta Claude membuat branch baru, menggabungkan upstream, lalu mengecek bahwa file-file berikut tetap sesuai.

Perubahan fork ini:

| File | Perubahan |
|---|---|
| `skills/rea-video/SKILL.md` | Ditambah bagian "Aturan fork ini": Bahasa Indonesia, tanpa VLM pihak ketiga, privasi pasien, tanpa sponsor, hak cipta |
| `skills/rea-video/references/remake-tools.md` | Ditulis ulang tanpa sponsor |
| `skills/rea-video/references/chatcut.md`, `doubao.md` | Dihapus |
| `skills/rea-video/references/remake.md` | Rujukan ChatCut dihapus |
| `skills/rea-video/references/brief-explainer.md` | Baru: format brief untuk pabrik video explainer |
| `CLAUDE.md` | Baru: petunjuk Claude dalam Bahasa Indonesia |
| `.claude/settings.json`, `scripts/cloud_setup.sh` | Baru: pemasangan otomatis di cloud |
| `.claude/skills/rea-video` | Baru: tautan ke `skills/rea-video` supaya skill termuat |
| `.gitignore` | `CLAUDE.md` tidak lagi diabaikan; `input/` dan file video di root diabaikan |
| `docs/cloud-id.md` | Panduan ini |
