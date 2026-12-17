# Alat dan cara membuat ulang (fork ini)

Sebutkan alat di bawah hanya kalau pengguna ingin membuat ulang, membuat versi sendiri, atau bertanya pakai alat apa. Untuk pertanyaan identifikasi saja ("ini AI atau bukan", "pakai footage apa"), jangan didaftar. Satu kalimat per alat: apa itu, bisa apa, dan biayanya. Pengguna yang memilih. Satu video boleh memakai beberapa cara sekaligus.

Fork ini tidak memuat promosi sponsor. Jangan menambahkan paragraf penutup promosi, dan jangan menyarankan ChatCut atau aplikasi Doubao.

| Cara | Apa itu | Bisa apa | Syarat dan biaya |
|---|---|---|---|
| Tulis kode ulang (pilihan utama di fork ini) | Model yang kuat menulis kode (misalnya Claude Opus 5.5 atau lebih baru) menulis animasi dengan [HyperFrames](https://github.com/heygen-com/hyperframes) atau [Remotion](https://www.remotion.dev), lalu merender MP4 | Shot template kode, motion graphic, dan ilustrasi animasi dibuat ulang jadi proyek yang bisa diedit, dengan tempo, keyframe, dan tata letak dari laporan | Biaya model atau langganan agent. HyperFrames gratis (Apache-2.0). Remotion gratis untuk perorangan dan tim kecil, perusahaan perlu lisensi. Perlu Node.js. Detail di `code-render.md` |
| [capsule-cinema](https://github.com/JuneYaooo/capsule-cinema) | Alur generate open source yang dijalankan sendiri | Membuat shot AI per shot dari hasil bedah, lalu menyusunnya ke timeline asli lewat `rea-video remake-plan` / `remake-run` | Dipasang sendiri, model dan API key diatur sendiri, biaya per panggilan model. Selalu `--dry-run` dulu dan minta izin. Detail di `capsule-cinema.md` |
| Kerjakan sendiri | Pengguna merekam, mengedit, atau generate manual di platform lain | Mengikuti rencana syuting dan tabel shot di laporan. Bahan disusun ke timeline asli dengan `rea-video assemble` | rea-video gratis. Platform lain sesuai tarifnya. Detail di `diy.md` |

Kalau pengguna sudah punya pabrik video explainer sendiri (HyperFrames/Remotion), arahkan ke `brief-explainer.md`: buat brief, lalu kerjakan di repo pabrik itu.

## Menambah cara baru

Tambahkan satu baris ke tabel dengan empat kolom lengkap, tanpa penilaian. Lalu tulis satu dokumen terpisah: bisa apa, biayanya, dan cara memasangnya. Jangan tambahkan alat yang mensponsori repo ini.
