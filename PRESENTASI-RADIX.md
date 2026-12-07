# Script Presentasi Radix

## 1. Pembukaan

> Selamat pagi/siang. Saya akan mempresentasikan **Radix**, platform pembelajaran Basis Data berbasis web yang menggabungkan materi teori, kuis, latihan SQL, ERD Puzzle, progress belajar, XP, badge, leaderboard, dan sertifikat.

> Tujuan Radix: membuat pembelajaran database lebih interaktif, terstruktur, serta langsung bisa dipraktikkan.

## 2. Masalah

> Pembelajaran database biasanya memisahkan materi, latihan SQL, dan evaluasi. Mahasiswa harus berpindah-pindah tools sehingga progress sulit dipantau.

> Radix menyatukan seluruh proses: membaca materi, menjawab kuis, menjalankan query SQL, menyusun ERD, serta memantau pencapaian.

## 3. Target Pengguna

### Student

- Membaca materi.
- Mengerjakan kuis.
- Berlatih SQL.
- Menyelesaikan ERD Puzzle.
- Mendapatkan XP dan badge.
- Melihat progress, leaderboard, dan sertifikat.

### Admin

- Mengelola modul dan materi.
- Mengelola kuis.
- Mengelola SQL Lab.
- Mengelola ERD Puzzle.
- Mengelola badge, user, dan audit log.

## 4. Demo Student

### Login dan Dashboard

> Saya mulai dengan login sebagai student.

Tunjukkan:

- Halaman login.
- Dashboard.
- Progress keseluruhan.
- Daftar modul.
- Status modul: terkunci, berjalan, atau selesai.
- XP dan navigasi utama.

> Dashboard memakai data dinamis dari database. Progress, XP, dan status penyelesaian mengikuti user yang login.

### Materi

> Berikutnya saya membuka salah satu modul.

Tunjukkan:

- Daftar topik.
- Materi pembelajaran.
- Navigasi topik sebelumnya dan berikutnya.
- Tombol **Tandai selesai**.
- Check Your Understanding.
- Annotation atau catatan materi.

> Setelah topik selesai, progress user diperbarui dan alur belajar dapat dilanjutkan.

### Quiz

> Setelah membaca materi, student dapat mengerjakan kuis.

Tunjukkan:

- Pertanyaan dan pilihan jawaban.
- Submit kuis.
- Hasil nilai.
- Status lulus atau belum lulus.
- Pembahasan.

> Jawaban divalidasi di server. Jawaban kurang atau ID pertanyaan tidak valid akan ditolak.

### SQL Lab

> Fitur utama berikutnya adalah SQL Lab.

Tunjukkan:

- Daftar SQL Lab.
- Status progress atau **Selesai**.
- Editor SQL.
- Schema/data latihan.
- Tombol **Run**.
- Output query.
- Tombol **Submit**.
- Rangkuman hasil semua query.

> SQL Lab menggunakan SQL.js sehingga query dijalankan langsung di browser. Hasil query dibandingkan dengan expected result. Retry berulang tidak menggandakan progress step.

### ERD Puzzle

> ERD Puzzle melatih pemahaman entity, attribute, relation, dan cardinality.

Tunjukkan:

- Daftar puzzle.
- Canvas ERD.
- Komponen entity dan attribute.
- Drag and drop.
- Pemilihan relation.
- Cardinality.
- Submit puzzle.
- Score dan feedback.

> Skor dihitung dari komponen, relasi, dan cardinality. Attempt disimpan sehingga riwayat dapat dilihat kembali.

### Gamifikasi dan Sertifikat

> Radix menggunakan gamifikasi untuk menjaga motivasi belajar.

Tunjukkan:

- XP.
- Badge.
- Leaderboard.
- Riwayat progress.
- Sertifikat.

> Setelah seluruh modul published selesai, student dapat membuka sertifikat dan mencetak atau menyimpannya sebagai PDF.

## 5. Demo Admin

> Selanjutnya saya masuk sebagai admin.

Tunjukkan:

- Admin dashboard.
- Content management.
- SQL Lab management.
- Quiz management.
- ERD Puzzle management.
- Badge management.
- User management.
- Audit log.

> Admin dapat membuat, mengubah, dan menghapus konten. Nested resource divalidasi agar data dari lab atau puzzle lain tidak dapat diubah secara salah.

## 6. Security dan Validasi

> Perlindungan yang diterapkan:

- Authentication untuk halaman student.
- Middleware admin untuk halaman administrasi.
- CSRF protection.
- Login throttling.
- Learning submission throttling.
- Validasi input server-side.
- Publication check pada course, module, topic, quiz, SQL Lab, dan ERD Puzzle.
- Ownership check pada nested resource.
- Validasi endpoint dan cardinality ERD.
- Konten unpublished tidak dapat diakses lewat URL langsung.

## 7. PWA

> Radix mendukung Progressive Web App.

Tunjukkan atau jelaskan:

- Manifest aplikasi.
- Service worker.
- Install app dari browser.
- Offline shell.
- Icon aplikasi.

> Aplikasi dapat dipasang seperti aplikasi biasa pada browser/perangkat yang mendukung PWA.

## 8. Teknologi

- Laravel.
- PHP.
- MySQL.
- Blade.
- Tailwind CSS.
- Vite.
- JavaScript.
- SQL.js.
- Service Worker.
- PHPUnit.

## 9. Testing

> Automated regression test sudah tersedia.

```text
54 tests passed
190 assertions
npm run build passed
route:cache passed
view:cache passed
git diff --check passed
```

> Test mencakup authentication, dashboard, publication boundary, SQL Lab, ERD Puzzle, admin flow, PWA endpoint, dan progress.

## 10. Keterbatasan

- Manual QA browser dan perangkat mobile masih diperlukan.
- Accessibility perlu diuji dengan screen reader nyata.
- Backup dan restore production belum diotomatisasi.
- Monitoring production belum dipasang.
- Queue dan scheduler belum diperlukan untuk fitur saat ini.

## 11. Penutup

> Kesimpulannya, Radix bukan hanya website materi, tetapi platform belajar database yang menggabungkan teori, praktik, evaluasi, progress, dan gamifikasi.

> Fitur utama sudah berjalan, data tersimpan dinamis, akses konten dilindungi, dan automated test tersedia.

> Pengembangan lanjutan berfokus pada manual QA, accessibility, dan kesiapan deployment production.

> Terima kasih. Saya siap menjawab pertanyaan.

## Urutan Demo

1. Login student.
2. Dashboard.
3. Buka materi.
4. Tandai topik selesai.
5. Kerjakan quiz.
6. Buka SQL Lab.
7. Run query.
8. Submit query.
9. Buka ERD Puzzle.
10. Submit puzzle.
11. Tampilkan XP/profile/leaderboard.
12. Login admin.
13. Tampilkan CRUD admin.
14. Tampilkan hasil test.
15. Penutup.

## Jawaban Jika Ditanya Keunggulan

> Keunggulan Radix adalah integrasi pembelajaran dan praktik dalam satu platform. Student tidak hanya membaca materi, tetapi langsung menjalankan SQL, menyusun ERD, mendapatkan feedback, dan melihat progress belajar secara dinamis.
