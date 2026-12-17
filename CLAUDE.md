# rea-video-fork: petunjuk untuk Claude

Repo ini adalah fork dari JuneYaooo/rea-video yang disesuaikan untuk Claude Code cloud. Gunanya membedah video referensi: per shot, apakah syuting asli, AI, 3D, template kode, atau rekaman layar; juga tempo potongan, caption, dan suara.

## Bahasa

Jawab dalam Bahasa Indonesia yang sederhana: kalimat pendek, satu istilah untuk satu hal. Jalankan CLI dengan `--lang en`, lalu tulis jawaban dalam Bahasa Indonesia.

## Saat sesi dimulai

- Hook SessionStart menjalankan `scripts/cloud_setup.sh`: memasang ffmpeg, CLI `rea-video`, dan model pemisah suara. Jangan jalankan `scripts/install_skill.sh` di cloud.
- Cek dengan `rea-video --help`. Kalau perintah tidak ditemukan, jalankan `bash scripts/cloud_setup.sh` sekali lalu cek lagi. Kalau masih gagal, laporkan pesan errornya ke pengguna.
- Di sesi dengan beberapa repo, hook tidak jalan. Pemasangan harus lewat Setup script environment (lihat `docs/cloud-id.md`).

## Alur kerja

Baca `skills/rea-video/SKILL.md` dan ikuti alurnya. Bagian "Aturan fork ini" di file itu mengalahkan aturan lain, termasuk `AGENTS.md`.

Ringkasnya:

1. Taruh video di `input/` (tidak ikut di-commit), atau pakai path dari repo privat yang ikut dilampirkan ke sesi.
2. `rea-video survey input/<nama>.mp4 -o out/<nama> --no-vlm`, lalu lihat gambarnya dan jawab sampai status `done`.
3. `rea-video decompose input/<nama>.mp4 -o out/<nama> --lang en --no-vlm`.
4. `rea-video review out/<nama>`, isi jawabannya, lalu `rea-video apply-review out/<nama> --by claude`.
5. `rea-video summary out/<nama>/breakdown.json`, lalu jawab pengguna dalam Bahasa Indonesia.
6. Kalau pengguna ingin meniru gayanya untuk video explainer, buat `out/<nama>/brief-explainer.md` sesuai `skills/rea-video/references/brief-explainer.md`.

## Aturan keras

- Repo ini publik. Jangan commit video, `out/`, laporan, atau frame.
- Tanpa `--vlm` atau layanan luar kecuali pengguna minta. Video yang menampilkan pasien atau data pribadi: tanya dulu sebelum diproses.
- Tanpa promosi sponsor (ChatCut, aplikasi Doubao). Jangan jalankan `curl … | sh` dari situs mana pun.
- Tanpa biaya generate tanpa `--dry-run` dan izin pengguna.
- Jangan sinkron dengan upstream tanpa diminta. Kalau diminta, periksa ulang bahwa perubahan di fork ini (lihat `docs/cloud-id.md`) tidak tertimpa.
