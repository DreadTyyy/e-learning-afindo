# E Learning Afindo | Flutter Case Study
Aplikasi E Learning sederhana: melihat daftar kelas, melihat detail kelas, memilih kelas, dan streaming video.

Data diambil dari mock API berupa file json statis melalui repositori yang dapat diakses melalui [e-learning-afindo-mock](https://github.com/DreadTyyy/e-learning-afindo-mock).

## Detail Link Proyek
1. Repository aplikasi flutter: [https://github.com/DreadTyyy/e-learning-afindo](https://github.com/DreadTyyy/e-learning-afindo)
2. Repository mock API json: [https://github.com/DreadTyyy/e-learning-afindo-mock](https://github.com/DreadTyyy/e-learning-afindo-mock)
3. Desain aplikasi: [https://www.figma.com/design/EQ7AizAutAGfC20dcg6r5h/Afindo-Studi-Kasus?node-id=7-721&sublayer-id=I7-721%3B7-133%3B7-116&t=Vjjez0hxOK0kQTw6-1](https://www.figma.com/design/EQ7AizAutAGfC20dcg6r5h/Afindo-Studi-Kasus?node-id=7-721&sublayer-id=I7-721%3B7-133%3B7-116&t=Vjjez0hxOK0kQTw6-1)
4. Video demo: [https://drive.google.com/drive/folders/1tHYBuihL073ZRKRH1N7OWCqX2TI3O3ui?usp=sharing](https://drive.google.com/drive/folders/1tHYBuihL073ZRKRH1N7OWCqX2TI3O3ui?usp=sharing)
5. Google drive: [https://drive.google.com/drive/folders/1tHYBuihL073ZRKRH1N7OWCqX2TI3O3ui?usp=sharing](https://drive.google.com/drive/folders/1tHYBuihL073ZRKRH1N7OWCqX2TI3O3ui?usp=sharing)

---
---

## Requirement
### Minimum Platform
| Kebutuhan         | Versi             |
| :--               | :--               |
| Flutter           | >= 3.5.2          |
| Sdk               | >= 3.12.2         |
| Koneksi Internet  | Pengambilan data online |

### Package Utama

1. `flutter_riverpod` \
Digunakan sebagai manajemen state aplikasi. Dipakai untuk memudahkan proses development untuk pengambilan state secara global tanpa harus menurunkan state sebagai parameter/argumen.
2. `go_router` \
Digunakan sebagai routing berbasis path. 
3. `dio` \
Digunakan sebagai HTTP client integrasi ke API. Dipakai untuk memudahkan proses handling loading, eror, dan pengambilan data untuk visualisasi ke UI.
4. `video_player` \
Digunakan sebagai pemutar video streaming berbasis url.
5. `chewie` \
Digunakan sebagai kontrol pemutar video diatas `video_player`. Dipakai untuk memudahkan diadakannya kontrol play, pause, seek, jump in, full screen, dll dengan customable UI.

## Instalasi
1. Pastikan Flutter sudah terpasang dan siap dipakai:
 
```bash
flutter doctor
```
 
2. Clone repository:
 
```bash
git clone https://github.com/DreadTyyy/elearning_afindo.git
cd elearning_afindo
```
 
3. Pasang dependensi:
 
```bash
flutter pub get
```
 
4. Jalankan aplikasi (perangkat atau emulator harus sudah terhubung):
 
```bash
flutter devices
flutter run
```

## Konfigurasi
Alamat mock API diatur lewat `BASE_URL` dan memiliki nilai bawaan,
sehingga `flutter run` bisa langsung dijalankan tanpa konfigurasi tambahan.

Nilai bawaan ada di `lib/.../api_client.dart`:
 
```dart
const baseUrl = String.fromEnvironment(
  'BASE_URL',
  defaultValue: 'https://raw.githubusercontent.com/<username>/e-learning-afindo-mock/main',
);
```
 
> Ganti `<username>` sesuai akun GitHub yang menyimpan repository mock.

Untuk memakai alamat lain tanpa mengubah kode, gunakan file env:

```bash
flutter run --dart-define-from-file=env/dev.json
flutter build apk --release --dart-define-from-file=env/prod.json
```

Isi `env/dev.json`:

```json
{ "BASE_URL": "https://example.com" }
```

### Penyesuaian ke API Asli

Aplikasi dirancang agar perpindahan dari mock ke API asli hanya menyentuh lapisan data.
UI, provider, dan repository tidak perlu diubah.

**1. Ubah `BASE_URL`** ke alamat API asli melalui file env di atas.

**2. Sesuaikan endpoint** di `lib/data/api/`:

| Kebutuhan | Mock (sekarang) | API asli (contoh) |
|---|---|---|
| Daftar course | `GET courses.json` | `GET /courses` |
| Daftar lesson | `GET courses/{courseId}.json` | `GET /courses/{courseId}` |

```dart
// Mock
_client.dio.get('courses.json');

// API asli
_client.dio.get('courses');
```

**3. Pastikan bentuk respons sama.** Aplikasi mengharapkan data dibungkus dalam field `data`:

```json
{
  "data": [
    {
      "id": "c1",
      "title": "Dasar Pemrograman Dart",
      "description": "Mempelajari sintaks dasar Dart.",
      "instructor": "Rina Wijaya",
      "thumbnailUrl": null,
      "totalLessons": 2
    }
  ]
}
```

Jika nama field atau pembungkusnya berbeda, ubah di `fromJson` pada model
dan pada parsing `rawData['data']` pada model data.

## Izin platform
 
Android: izin internet sudah ditambahkan pada
`android/app/src/main/AndroidManifest.xml`.
 
```xml
<uses-permission android:name="android.permission.INTERNET" />
```
 
Seluruh URL mock memakai HTTPS. Jika memakai alamat HTTP, aktifkan konfigurasi cleartext
traffic di Android dan App Transport Security di iOS.

---
---

## Mock API
### Struktur Tabel
Tabel `courses`
| field         | type          | Default       |
| :---          | :---          | :---          |
| id            | int           | not null      |
| title         | varchar       | null          |
| description   | varchar       | null          |
| instructor    | varchar       | null          |
| thumbnail     | varchar       | null          |
| created_at    | time_stap     | time_stamp    |

Tabel `lessons`
| field         | type          | Default       |
| :---          | :---          | :---          |
| id            | int           | not null      |
| title         | varchar       | null          |
| duration      | int           | 0             |
| video_url     | varchar       | null          |
| created_at    | time_stap     | time_stamp    |
| course_id     | int           | not null      |

Note:
- `duration` merujuk pada durasi video pembelajaran dalam satuan detik.

### ERD Preview
![Diagram Alur](https://raw.githubusercontent.com/DreadTyyy/e-learning-afindo-mock/main/erd.png) 

### Detail API
Detail mengenai API: endpoint, response, dan bentuk data dapat diakses langsung melalui repository [e-learning-afindo-mock](https://github.com/DreadTyyy/e-learning-afindo-mock).

## Asumsi
- Video bersifat contoh dan tidak selalu sesuai dengan judul.
- Pemutaran video pembelajaran dilakukan secara stream.
- Daftar materi/lesson disimpan selama 5 menit ketika tidak digunakan.
- Tidak ada fitur login.
- Tidak ada fitur stream koneksi dalam pemutaran video.

---
---
## Daftar Kebatasan
- Data yang diambil langsung berupa JSON statis.
- Tidak ada pagination, pencarian, atau filter course.
- Belum ada opsi download/pemutaran video offline.
- Posisi terakhir tontonan hanya dijalankan saat "Coba lagi", tidak disimpan
  saat aplikasi ditutup.
- Belum ada fitur putar otomatis ke materi berikutnya setelah video selesai.
