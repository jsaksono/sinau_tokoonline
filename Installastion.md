# Panduan Instalasi Online Shop

## Prerequisites yang Harus Diinstall

1. **Node.js & npm**
   - Download dari: https://nodejs.org/
   - Versi minimum: v18.0.0
   - Verifikasi instalasi: `node --version` dan `npm --version`

2. **PostgreSQL**
   - Download dari: https://www.postgresql.org/download/
   - Versi minimum: v14.0
   - Verifikasi instalasi: `psql --version`

## Langkah-Langkah Instalasi

### 1. Persiapan Database

#### Windows:
1. Buka pgAdmin atau Command Prompt
2. Login ke PostgreSQL:
   ```bash
   psql -U postgres
   ```
3. Buat database baru:
   ```sql
   CREATE DATABASE online_shop;
   ```
4. Verifikasi database:
   ```sql
   \l
   ```
5. Keluar dari psql:
   ```sql
   \q
   ```

#### Mac/Linux:
```bash
# Login ke PostgreSQL
sudo -u postgres psql

# Buat database
CREATE DATABASE online_shop;

# Keluar
\q
```

### 2. Setup Backend (Nest.js)

```bash
# Masuk ke folder backend
cd backend

# Install semua dependencies
npm install

# Copy file .env.example ke .env
cp .env.example .env

# Edit file .env sesuai konfigurasi PostgreSQL Anda
# Gunakan text editor favorit (VSCode, Notepad++, dll)
# Ubah bagian ini sesuai kredensial PostgreSQL Anda:
# DB_HOST=localhost
# DB_PORT=5432
# DB_USERNAME=postgres
# DB_PASSWORD=password_anda
# DB_DATABASE=online_shop
# PORT=3001
```

### 3. Jalankan Backend

```bash
# Masih di folder backend
npm run start:dev
```

Jika berhasil, Anda akan melihat output:
```
Application is running on: http://localhost:3001
```

**Catatan:** Biarkan terminal ini tetap berjalan. TypeORM akan otomatis membuat tabel-tabel yang diperlukan (synchronize: true).

### 4. (Opsional) Seed Data Awal

Buka terminal baru untuk menjalankan seed data:

```bash
# Di folder backend
psql -U postgres -d online_shop -f seed.sql

# Atau jika menggunakan pgAdmin, copy paste isi file seed.sql dan execute
```

### 5. Setup Frontend (Next.js)

Buka terminal baru:

```bash
# Dari root folder project, masuk ke frontend
cd frontend

# Install semua dependencies
npm install

# (Opsional) Buat file .env.local
# Copy dari .env.local.example
cp .env.local.example .env.local

# Jika tidak membuat .env.local, aplikasi akan menggunakan default: http://localhost:3001
```

### 6. Jalankan Frontend

```bash
# Masih di folder frontend
npm run dev
```

Jika berhasil, Anda akan melihat output:
```
- ready started server on 0.0.0.0:3000, url: http://localhost:3000
```

### 7. Akses Aplikasi

Buka browser dan akses:
```
http://localhost:3000
```

Anda akan melihat Dashboard Online Shop.

## Struktur Folder Setelah Instalasi

```
online-shop/
├── backend/
│   ├── node_modules/        # Dependencies (jangan di-commit)
│   ├── dist/                # Build output (jangan di-commit)
│   ├── src/                 # Source code
│   ├── .env                 # Environment variables (jangan di-commit)
│   ├── package.json
│   └── tsconfig.json
│
└── frontend/
    ├── node_modules/        # Dependencies (jangan di-commit)
    ├── .next/               # Build output (jangan di-commit)
    ├── src/                 # Source code
    ├── .env.local           # Environment variables (jangan di-commit)
    ├── package.json
    └── next.config.js
```

## Testing API

### Menggunakan Browser
Buka browser dan akses:
- http://localhost:3001/categories
- http://localhost:3001/products
- http://localhost:3001/orders

### Menggunakan Postman atau cURL

```bash
# Get all categories
curl http://localhost:3001/categories

# Create new category
curl -X POST http://localhost:3001/categories \
  -H "Content-Type: application/json" \
  -d '{"name": "Test Category", "description": "Test Description"}'

# Get all products
curl http://localhost:3001/products

# Create new product
curl -X POST http://localhost:3001/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test Product",
    "description": "Test Description",
    "price": 99.99,
    "stock": 10,
    "categoryId": 1
  }'
```

## Troubleshooting

### Error: Cannot connect to database

**Masalah:** Backend tidak bisa connect ke PostgreSQL

**Solusi:**
1. Pastikan PostgreSQL service sedang running
   - Windows: Cek di Services (services.msc)
   - Mac: `brew services list`
   - Linux: `sudo systemctl status postgresql`

2. Cek kredensial di file `.env`:
   - DB_USERNAME dan DB_PASSWORD harus sesuai dengan PostgreSQL Anda
   - Default PostgreSQL user adalah 'postgres'

3. Cek apakah database `online_shop` sudah dibuat:
   ```bash
   psql -U postgres -l
   ```

### Error: Port 3000 is already in use

**Masalah:** Port 3000 sudah digunakan aplikasi lain

**Solusi:**
```bash
# Jalankan frontend di port lain
npm run dev -- -p 3002

# Atau kill process yang menggunakan port 3000
# Windows:
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# Mac/Linux:
lsof -ti:3000 | xargs kill -9
```

### Error: Port 3001 is already in use

**Masalah:** Port 3001 sudah digunakan aplikasi lain

**Solusi:**
1. Ubah PORT di file `.env` backend
2. Update `NEXT_PUBLIC_API_URL` di frontend jika diperlukan

### Error: Module not found

**Masalah:** Dependencies tidak terinstall dengan benar

**Solusi:**
```bash
# Hapus node_modules dan install ulang
rm -rf node_modules package-lock.json
npm install

# Atau gunakan
npm ci
```

### CORS Error di Browser Console

**Masalah:** Frontend tidak bisa mengakses backend

**Solusi:**
1. Pastikan backend sudah running
2. Cek CORS configuration di `backend/src/main.ts`
3. Pastikan origin sesuai dengan URL frontend Anda

### Database Tables Not Created

**Masalah:** Tabel tidak otomatis dibuat

**Solusi:**
1. Pastikan `synchronize: true` di `database.config.ts`
2. Restart backend server
3. Cek log untuk error messages

## Tips Development

1. **Hot Reload**
   - Backend dan Frontend sudah support hot reload
   - Perubahan code akan otomatis ter-reload

2. **Debugging**
   - Backend: Gunakan VSCode debugger atau console.log
   - Frontend: Gunakan React DevTools dan browser console

3. **Database GUI**
   - Gunakan pgAdmin atau DBeaver untuk melihat database
   - Lebih mudah untuk explore data

4. **API Testing**
   - Gunakan Postman atau Insomnia untuk test API
   - Bisa save collections untuk testing berulang

## Next Steps

Setelah berhasil instalasi:
1. Buat beberapa kategori
2. Tambahkan produk-produk
3. Coba buat order
4. Explore kode dan modifikasi sesuai kebutuhan

## Support

Jika mengalami masalah:
1. Cek dokumentasi di README.md
2. Cek error messages di terminal
3. Cek browser console untuk frontend errors
4. Cek PostgreSQL logs untuk database issues