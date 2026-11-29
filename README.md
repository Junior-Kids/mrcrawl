Mr. Crawl

Advanced Web Reconnaissance & Security Assessment Toolkit

Mr. Crawl adalah toolkit web reconnaissance berbasis Python yang dirancang untuk membantu memetakan permukaan serangan (attack surface) pada aplikasi web.

Toolkit ini menggabungkan static crawling, headless browser rendering menggunakan Playwright, pengumpulan data historis melalui Wayback Machine, serta intelligent fuzzing untuk mengidentifikasi endpoint, file sensitif, dan indikasi awal potensi kerentanan.

«[!IMPORTANT]
Mr. Crawl ditujukan untuk pengujian keamanan yang sah (authorized security testing), riset keamanan, dan tujuan edukasi. Gunakan hanya pada sistem yang Anda miliki atau telah mendapatkan izin untuk mengujinya.»

---

⚠️ Important Warnings

1. Linux Environment Only

Mr. Crawl dirancang dan diuji khusus untuk lingkungan Linux.

Supported environments:

- Kali Linux (Desktop)
- Ubuntu
- Debian
- Linux Mint
- WSL (Windows Subsystem for Linux)
- NetHunter Proot (Rooted)

Unsupported environments:

- Termux standar tanpa Proot.

Beberapa dependensi sistem, seperti GCC, library NSS, dan Chromium, memiliki keterbatasan kompatibilitas pada Termux standar.

Memaksakan instalasi pada lingkungan yang tidak didukung dapat menyebabkan kegagalan dependensi atau crash pada Playwright, termasuk error "Target crashed".

2. False Positives & False Negatives

«[!WARNING]
Jangan menganggap seluruh hasil pemindaian sebagai bukti kerentanan yang valid.»

Seperti alat pemindaian otomatis lainnya, Mr. Crawl memiliki keterbatasan deteksi.

False Positive

Alat melaporkan suatu temuan sebagai indikasi masalah keamanan, padahal kondisi tersebut belum tentu merupakan kerentanan nyata.

Contohnya:

- Halaman Soft 404 terdeteksi sebagai file sensitif.
- Respons WAF dianggap sebagai indikasi kebocoran informasi.
- Pantulan parameter URL dianggap sebagai Open Redirect.
- Pesan error biasa dianggap sebagai indikasi SQL Injection.

False Negative

Alat tidak menemukan indikasi kerentanan meskipun masalah tersebut mungkin ada.

Hal ini dapat terjadi ketika:

- Endpoint membutuhkan autentikasi.
- WAF memblokir permintaan pemindaian.
- Endpoint dibuat secara dinamis melalui JavaScript.
- Respons aplikasi tidak memperlihatkan pesan error.
- Mekanisme keamanan aplikasi membatasi aktivitas crawling.

Verification is mandatory.

Setiap temuan harus ditinjau dan diverifikasi secara manual sebelum dinyatakan sebagai kerentanan yang valid.

---

✨ Features

Feature| Description
Static & Dynamic Crawling| Menggabungkan "curl_cffi" dan Playwright/Chromium untuk mengumpulkan informasi halaman, menjalankan JavaScript, serta mengamati aktivitas XHR, Fetch, dan WebSocket.
Deep JavaScript Analysis| Menganalisis JavaScript inline dan eksternal untuk mengidentifikasi endpoint, parameter API, serta pola string sensitif.
Browser-Based Reconnaissance| Mengamati aktivitas aplikasi web melalui browser berbasis Chromium.
Passive Reconnaissance| Mengintegrasikan Wayback Machine CDX API untuk menemukan URL historis.
Sensitive File Discovery| Memeriksa keberadaan file yang berpotensi mengekspos konfigurasi atau informasi sensitif, seperti ".env", ".git/config", dan file backup.
Smart Fuzzing| Menganalisis respons aplikasi, Soft 404, refleksi parameter, serta indikasi error SQL.
Endpoint Prioritization| Mengurutkan endpoint berdasarkan prioritas analisis.
Automated Reporting| Menghasilkan laporan pemindaian dalam format JSON dan HTML interaktif.

JavaScript Analysis

Modul analisis JavaScript dirancang untuk mengidentifikasi beberapa pola informasi, termasuk:

- API endpoints.
- API parameters.
- Firebase configuration patterns.
- AWS-related identifiers.
- Stripe-related identifiers.
- JWT-like strings.

«Deteksi pola string tidak otomatis membuktikan bahwa suatu kredensial valid, aktif, atau dapat digunakan. Seluruh hasil membutuhkan verifikasi.»

Reconnaissance & Discovery

Mr. Crawl menggabungkan beberapa pendekatan pengumpulan informasi:

- Static page crawling.
- Browser-rendered page analysis.
- Historical URL discovery.
- JavaScript endpoint extraction.
- Sensitive file discovery.
- Response-based analysis.

---

📦 Installation

Requirements

- Linux environment.
- Python 3.
- Git.
- GCC dan system development libraries.
- Chromium-related dependencies.

1. Clone Repository

git clone https://github.com/Junior-Kids/mrcrawl.git
cd mrcrawl

2. Run Auto Installer

chmod +x install.sh
./install.sh

Installer akan mendeteksi lingkungan eksekusi dan menyiapkan dependensi yang diperlukan, termasuk:

- System dependencies.
- GCC dan Python development libraries.
- Chromium dependencies.
- Python virtual environment.
- Python packages.

3. Activate Virtual Environment

Setiap kali membuka terminal baru, aktifkan kembali virtual environment:

source venv/bin/activate

---

🚀 Usage

Basic Syntax

python3 run.py <target_url> [options]

Examples

1. Basic Scan

Menjalankan pemindaian dengan konfigurasi default.

python3 run.py https://example.com

Default configuration:

- Crawl depth: "2"
- Maximum pages: "20"

2. Extended Scan

Menjalankan pemindaian dengan kedalaman dan batas halaman yang lebih besar.

python3 run.py https://example.com -d 3 -m 50 -o hasil_scan

3. Help Menu

Menampilkan daftar argumen dan opsi yang tersedia.

python3 run.py -h

Command-Line Options

Argument| Description| Default
"<target_url>"| URL target yang akan dianalisis.| Required
"-d", "--depth"| Menentukan kedalaman crawling.| "2"
"-m", "--max-pages"| Membatasi jumlah halaman yang di-crawl.| "20"
"-o", "--output"| Menentukan nama file output tanpa ekstensi.| "recon_result"
"-h", "--help"| Menampilkan menu bantuan.| —

---

🔍 Detection Limitations

Setiap modul memiliki karakteristik dan keterbatasan deteksi yang berbeda.

Module| Potential False Positive| Potential False Negative
Dirbuster| Soft 404 atau SPA catch-all dianggap sebagai file sensitif.| File tidak ditemukan karena pemblokiran WAF atau perubahan path.
Fuzzer – Open Redirect| Refleksi URL dianggap sebagai redirect aktif.| Redirect berbasis JavaScript tidak teridentifikasi melalui pemeriksaan HTTP header.
Fuzzer – SQL Error| Pesan "syntax error" biasa dianggap sebagai indikasi kebocoran SQL.| Blind SQL Injection tidak menghasilkan pesan error yang terlihat.
JSAnalyzer| String acak, hash CSS, atau pola serupa dianggap sebagai token.| Informasi sensitif tersembunyi melalui encoding atau tersebar di beberapa file.
Browser Engine| —| Aktivitas API tidak tertangkap karena timeout, pembatasan jaringan, atau mekanisme anti-bot.

Hasil pemindaian harus diperlakukan sebagai indikasi awal, bukan kesimpulan akhir.

---

📁 Output Structure

Setelah proses pemindaian selesai, Mr. Crawl menghasilkan dua file laporan pada direktori kerja.

File| Description
"<output_name>.json"| Data hasil pemindaian dalam format JSON, termasuk endpoint, parameter, hasil analisis, dan temuan lainnya.
"<output_name>.html"| Laporan visual interaktif yang dapat dibuka melalui browser.

JSON Report

Berguna untuk:

- Analisis lanjutan.
- Integrasi dengan tools lain.
- Pemrosesan data otomatis.
- Dokumentasi hasil reconnaissance.

HTML Report

Berguna untuk:

- Visualisasi hasil pemindaian.
- Peninjauan endpoint.
- Membaca temuan.
- Dokumentasi hasil assessment.

---

🛠️ Technical Notes

1. Source Code Protection (Cython)

Source code utama dikompilasi menggunakan Cython menjadi shared object (".so") untuk melindungi implementasi internal.

File "run.py" berfungsi sebagai entry point yang memanggil modul hasil kompilasi, yaitu "mrcrawl.so".

2. Python Version Compatibility

File ".so" hasil kompilasi memiliki ketergantungan terhadap versi Python dan ABI yang digunakan saat proses kompilasi.

Contohnya, modul yang dikompilasi menggunakan Python 3.11 belum tentu kompatibel dengan Python 3.12.

Jika terjadi error seperti "ModuleNotFoundError", periksa:

- Versi Python yang sedang digunakan.
- Kesesuaian ABI modul.
- Ketersediaan file ".so".
- Dependensi hasil kompilasi.

Jika source code aslinya tersedia, lakukan kompilasi ulang pada environment target.

3. Rate Limiting & Network Restrictions

Beberapa aplikasi web menerapkan pembatasan terhadap permintaan otomatis, seperti:

- Rate limiting.
- Web Application Firewall (WAF).
- Anti-bot protection.
- Temporary IP restrictions.
- Request throttling.

Kondisi tersebut dapat memengaruhi kelengkapan hasil pemindaian.

Lakukan pengujian dengan batas permintaan yang wajar dan sesuai izin pemilik sistem.

---

🔐 Responsible Use

Mr. Crawl merupakan alat bantu untuk kegiatan web reconnaissance dan security assessment.

Pengguna bertanggung jawab untuk:

- Memastikan adanya izin sebelum melakukan pengujian.
- Mematuhi kebijakan keamanan dan ketentuan layanan target.
- Menghindari gangguan terhadap ketersediaan layanan.
- Menjaga kerahasiaan informasi yang ditemukan.
- Melakukan verifikasi manual terhadap setiap temuan.

---

📌 Disclaimer

Mr. Crawl disediakan untuk keperluan edukasi, penelitian keamanan, dan pengujian sistem yang telah mendapatkan otorisasi.

Developer tidak bertanggung jawab atas kerusakan, penyalahgunaan, atau aktivitas ilegal yang dilakukan menggunakan perangkat lunak ini.

Use responsibly. Test ethically. Verify everything.
