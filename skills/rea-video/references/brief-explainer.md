# Brief untuk pabrik video explainer

Pakai panduan ini setelah `apply-review` selesai, kalau pengguna ingin meniru gaya video referensi untuk video explainer-nya sendiri (HyperFrames/Remotion, misalnya repo `videomotion-generation`). Hasilnya satu file: `out/<nama>/brief-explainer.md`, berbahasa Indonesia.

Tujuannya meniru **struktur**, bukan isi atau aset. Brief ini dibaca oleh agent di repo pabrik video, jadi tulis angka yang bisa langsung dipakai.

## Sumber data

Ambil dari paket VIDEO.md, bukan dari `breakdown.json`:

| Bagian brief | Baca dari |
|---|---|
| Struktur cerita, hook, naskah | `video/content.md`, kolom `story` di `video/timeline.md` |
| Tempo, durasi shot, transisi, keyframe | `video/rhythm.md` |
| Caption dan teks di layar | `video/packaging.md` |
| Narasi, BGM, BPM, efek suara | `video/sound.md` |
| Jenis visual per shot | kolom `made~` di `video/timeline.md` |
| Warna dan tata letak | bagian "Code build" di `report.md` (dengan `--lang en`), gambar `shots/shot_XXX.jpg` |

Aturan angka:

- Tulis hanya angka yang ada di file itu. Kalau tidak terukur, tulis "tidak terukur". Jangan mengisi dengan angka kebiasaan.
- Tandai nilai hasil tebakan (kolom dengan `~`, atau penilaianmu sendiri dari gambar) dengan "(perkiraan)".
- Waktu ditulis dalam detik dengan satu desimal.

## Isi brief

```markdown
# Brief referensi: <nama video>

Sumber: <nama file> · <durasi> detik · <rasio, mis. 9:16> · dibedah <tanggal>
Ringkasan: <satu kalimat: video ini menjelaskan apa, dengan cara apa>

## 1. Pola hook (0-3 detik)
- Apa yang terlihat dan terdengar di 3 detik pertama
- Kenapa menarik (pola: pertanyaan, kejutan, angka, masalah sehari-hari, dll.)

## 2. Alur cerita
| Bagian | Detik | Fungsi (hook / konteks / info / bukti / belokan / kesimpulan / ajakan) | Isinya dalam satu kalimat |

## 3. Tempo
- Jumlah shot, potongan per menit, durasi shot rata-rata dan rentangnya
- Pola tempo (mis. cepat di awal, melambat di penjelasan)
- Transisi yang dipakai dan durasinya
- Potongan pas di ketukan musik atau tidak

## 4. Caption
- Mengikuti narasi kata per kata atau hanya kata kunci
- Posisi, jumlah kata per layar, warna, outline/latar, kata yang disorot
- Cara muncul (pop, ketik, geser, dll.)

## 5. Suara
- Narasi: suara manusia atau TTS, kecepatan bicara kalau terukur
- BGM: genre/suasana, BPM, keras-pelannya terhadap narasi
- Efek suara: di momen apa saja (mis. saat teks muncul, saat transisi)

## 6. Visual
- Jenis visual per bagian (motion graphic kode, ilustrasi, 3D, footage, rekaman layar)
- Palet warna (kode hex kalau ada), gaya ilustrasi, kepadatan elemen

## 7. Parameter siap pakai
| Parameter | Nilai referensi | Saran untuk video kita |
| Durasi total | | |
| Jumlah beat/scene | | |
| Durasi per beat | | |
| Gaya caption | | |
| BPM musik | | |
| Titik efek suara | | |

## 8. Ditiru vs tidak ditiru
- Ditiru: struktur, tempo, pola hook, gaya caption
- Tidak ditiru: musik, footage, ilustrasi, logo, karakter, kalimat naskah yang khas

## 9. Catatan kepatuhan (wajib untuk konten nakes)
- Bagian referensi yang tidak boleh ditiru untuk konten dokter gigi: testimoni pasien, before-after, klaim "paling/terbaik/dijamin", harga promo, wajah atau data pasien
- Klaim kesehatan di referensi yang perlu dicek ulang sumbernya sebelum dipakai
```

## Setelah brief jadi

- Ringkas isinya ke pengguna dalam 5-8 baris, lalu sebutkan path file-nya.
- Jangan commit brief ke repo ini (folder `out/` di-.gitignore). Kalau pengguna ingin brief ini dipakai di repo pabrik video, salin isinya ke repo itu, hanya kalau repo itu ikut dilampirkan ke sesi dan pengguna memintanya.
- Kalau repo pabrik punya format brief atau storyboard sendiri, ikuti format itu dan petakan bagian 1-7 ke kolom-kolomnya.
