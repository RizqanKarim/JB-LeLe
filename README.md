# JB LeLe — Aplikasi Web Marketplace

**JB LeLe** adalah aplikasi web marketplace berbasis **Laravel** (PHP 8.3+), **PostgreSQL**, **Tailwind CSS**, dan **Vite**. Proyek ini dirancang dengan arsitektur MVC yang bersih (`Requests`, `Policies`, `Services`), standar kualitas kode otomatis (Laravel Pint & Larastan), serta siap dideploy ke produksi menggunakan Docker di Render.

---

## Prasyarat Sistem

Pastikan perangkat lunak berikut sudah terpasang di lingkungan lokal Anda:

- **Laragon** (disarankan untuk Windows)
- **PHP >= 8.3** dengan ekstensi: `pdo_pgsql`, `pgsql`, `gd`, `zip`, `mbstring`, `bcmath`, `openssl`, `tokenizer`, `xml`, `ctype`, `fileinfo`
- **Composer >= 2.x**
- **PostgreSQL >= 15**
- **Node.js >= 20 / 22** dan **npm**
- **Git**

---

## Panduan Setup Lokal (PostgreSQL + Laragon)

Ikuti langkah-langkah berikut untuk menjalankan proyek di komputer lokal:

### 1. Clone Repositori
```bash
git clone <url-repositori-jb-lele> C:\laragon\www\JB-LeLe
cd C:\laragon\www\JB-LeLe
```

### 2. Siapkan PostgreSQL di Laragon
1. Buka **Laragon** dan pastikan layanan **PostgreSQL** sudah diaktifkan serta berjalan (jika belum tersedia di Laragon, tambahkan service PostgreSQL atau jalankan PostgreSQL lokal pada port `5432`).
2. Buat database baru bernama `jb_lele` melalui **pgAdmin**, **DBeaver**, atau terminal `psql`:
   ```sql
   CREATE DATABASE jb_lele;
   ```
3. Pastikan ekstensi `pdo_pgsql` dan `pgsql` aktif di `php.ini` Laragon (Menu **Laragon > PHP > Extensions > pdo_pgsql & pgsql**).

### 3. Install Dependensi Backend & Frontend
```bash
composer install
npm install
```

### 4. Konfigurasi Environment (`.env`)
Salin `.env.example` menjadi `.env`:
```bash
cp .env.example .env
```
Sesuaikan kredensial PostgreSQL pada file `.env`:
```env
DB_CONNECTION=pgsql
DB_HOST=127.0.0.1
DB_PORT=5432
DB_DATABASE=jb_lele
DB_USERNAME=postgres
DB_PASSWORD=password_anda
DB_SSLMODE=prefer
```
Lalu generate application key:
```bash
php artisan key:generate
```

### 5. Jalankan Migrasi Database & Build Aset
```bash
php artisan migrate
npm run build
```

### 6. Jalankan Server Pengembangan
- **Melalui Laragon:** Aktifkan *Auto virtual hosts* dan akses `http://jb-lele.test`, atau
- **Melalui Artisan + Vite:**
  ```bash
  # Terminal 1 (Backend)
  php artisan serve

  # Terminal 2 (Frontend Vite HMR)
  npm run dev
  ```

---

## Pengecekan Kualitas Kode & Testing

Sebelum melakukan push atau membuat Pull Request, pastikan seluruh pengecekan berikut lulus:

```bash
# 1. Cek format kode dengan Laravel Pint
./vendor/bin/pint --test

# 2. Cek analisis statis dengan Larastan (PHPStan level 5)
./vendor/bin/phpstan analyse

# 3. Jalankan unit & feature test
php artisan test
```

---

## Aturan Git Workflow

Untuk menjaga kualitas dan stabilitas kode tim, seluruh kontributor wajib mengikuti aturan berikut:

1. **Branch Utama**
   - `main`: Branch produksi (stabil, siap deploy).
   - `develop`: Branch integrasi pengembangan.

2. **Konvensi Penamaan Branch**
   Buat branch baru dari `develop` sesuai tiket Jira:
   - Fitur baru: `feature/JBL-xxx` (contoh: `feature/JBL-101-katalog-produk`)
   - Perbaikan bug: `bugfix/JBL-xxx` (contoh: `bugfix/JBL-102-fix-checkout-total`)

3. **Aturan Pull Request (PR)**
   - Gunakan template PR yang tersedia di `.github/pull_request_template.md` dan sertakan referensi tiket Jira (`JBL-xxx`).
   - **PR ke `main` wajib mendapatkan minimal 1 approval** dari anggota tim lain.
   - **CI harus berstatus hijau** (lulus `./vendor/bin/pint --test`, `./vendor/bin/phpstan analyse`, dan `php artisan test`) sebelum PR dapat di-merge.
   - Dilarang keras melakukan *direct push* ke branch `main`.
