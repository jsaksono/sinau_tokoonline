# 🚀 Quick Start Guide

Panduan cepat untuk menjalankan Online Shop dalam 5 menit!

## Prerequisites ✓

Pastikan sudah terinstall:
- [ ] Node.js (v18+)
- [ ] PostgreSQL (v14+)
- [ ] npm atau yarn

## Step 1: Database Setup (1 menit)

```bash
# Buat database
createdb online_shop

# Atau menggunakan psql
psql -U postgres
CREATE DATABASE online_shop;
\q
```

## Step 2: Backend Setup (2 menit)

```bash
# Masuk ke folder backend
cd backend

# Install dependencies
npm install

# Copy environment file
cp .env.example .env

# Edit .env jika perlu (sesuaikan dengan kredensial PostgreSQL Anda)
# Buka dengan text editor, lalu ubah:
# DB_USERNAME=postgres
# DB_PASSWORD=your_password

# Jalankan backend
npm run start:dev
```

✅ Backend running di: http://localhost:3001

## Step 3: Frontend Setup (2 menit)

**Buka terminal baru**, jangan tutup terminal backend!

```bash
# Masuk ke folder frontend
cd frontend

# Install dependencies
npm install

# Jalankan frontend
npm run dev
```

✅ Frontend running di: http://localhost:3000

## Step 4: Seed Data (Opsional)

Jika ingin data sample:

```bash
# Di terminal baru
cd backend
psql -U postgres -d online_shop -f seed.sql
```

## Step 5: Test Aplikasi! 🎉

Buka browser: **http://localhost:3000**

Anda akan melihat:
- Dashboard dengan statistik
- Menu sidebar: Dashboard, Products, Categories, Orders

### Test CRUD:

1. **Buat Category**
   - Klik "Categories" di sidebar
   - Klik "Add Category"
   - Isi form dan klik "Create"

2. **Buat Product**
   - Klik "Products" di sidebar
   - Klik "Add Product"
   - Pilih category yang sudah dibuat
   - Isi form dan klik "Create"

3. **Lihat Orders**
   - Klik "Orders" di sidebar
   - Lihat daftar order (jika sudah seed data)

## 🎯 Commands Reference

### Backend
```bash
# Development
npm run start:dev

# Production build
npm run build
npm run start:prod

# Seed database
psql -U postgres -d online_shop -f seed.sql
```

### Frontend
```bash
# Development
npm run dev

# Production build
npm run build
npm run start
```

## 🐛 Troubleshooting

### Port sudah digunakan?
```bash
# Backend (port 3001)
# Windows: netstat -ano | findstr :3001
# Mac/Linux: lsof -ti:3001 | xargs kill -9

# Frontend (port 3000)
# Atau jalankan di port lain:
npm run dev -- -p 3002
```

### Database connection error?
1. Cek PostgreSQL running: `pg_isready`
2. Cek kredensial di `.env`
3. Cek database exists: `psql -l`

### CORS error?
- Pastikan backend sudah running
- Cek URL di frontend: `NEXT_PUBLIC_API_URL=http://localhost:3001`

## 📚 Documentation

- **README.md** - Overview lengkap
- **INSTALLATION.md** - Panduan detail
- **API_DOCUMENTATION.md** - API reference
- **PROJECT_SUMMARY.md** - Ringkasan project

## ✨ That's It!

Aplikasi sudah berjalan! Sekarang Anda bisa:
- Explore semua fitur
- Modifikasi sesuai kebutuhan
- Deploy ke production

**Happy Coding! 🚀**