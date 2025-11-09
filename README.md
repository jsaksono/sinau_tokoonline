# Online Shop - Full Stack Application

Aplikasi online shop sederhana yang dibangun dengan Next.js (Frontend), Nest.js (Backend), dan PostgreSQL (Database).

## 🚀 Fitur

- **Dashboard Admin** dengan statistik real-time
- **Manajemen Kategori** - CRUD kategori produk
- **Manajemen Produk** - CRUD produk dengan gambar
- **Manajemen Order** - Lihat dan kelola pesanan pelanggan
- **Update Status Order** - Ubah status pesanan (Pending, Processing, Shipped, Delivered, Cancelled)
- **Responsive Design** dengan Tailwind CSS

## 🛠️ Tech Stack

### Frontend
- **Next.js 14** - React framework
- **TypeScript** - Type safety
- **Tailwind CSS** - Styling
- **Axios** - HTTP client
- **React Icons** - Icon library
- **React Toastify** - Notifications

### Backend
- **Nest.js** - Node.js framework
- **TypeScript** - Type safety
- **TypeORM** - ORM untuk database
- **PostgreSQL** - Database
- **Class Validator** - Validasi data

## 📋 Prerequisites

Pastikan Anda sudah menginstall:
- Node.js (v18 atau lebih tinggi)
- PostgreSQL (v14 atau lebih tinggi)
- npm atau yarn

## 🔧 Instalasi

### 1. Clone Repository

```bash
git clone <repository-url>
cd online-shop
```

### 2. Setup Database

Buat database PostgreSQL:

```sql
CREATE DATABASE online_shop;
```

### 3. Setup Backend

```bash
cd backend

# Install dependencies
npm install

# Copy .env.example ke .env dan sesuaikan konfigurasi
cp .env.example .env

# Edit .env sesuai konfigurasi database Anda
# DB_HOST=localhost
# DB_PORT=5432
# DB_USERNAME=postgres
# DB_PASSWORD=your_password
# DB_DATABASE=online_shop
# PORT=3001

# Jalankan backend
npm run start:dev
```

Backend akan berjalan di `http://localhost:3001`

### 4. Setup Frontend

```bash
cd frontend

# Install dependencies
npm install

# Buat file .env.local (opsional)
# NEXT_PUBLIC_API_URL=http://localhost:3001

# Jalankan frontend
npm run dev
```

Frontend akan berjalan di `http://localhost:3000`

## 📁 Struktur Project

```
online-shop/
├── backend/
│   ├── src/
│   │   ├── config/           # Konfigurasi database
│   │   ├── entities/         # TypeORM entities
│   │   ├── modules/          # Feature modules
│   │   │   ├── categories/
│   │   │   ├── products/
│   │   │   └── orders/
│   │   ├── app.module.ts
│   │   └── main.ts
│   ├── package.json
│   └── tsconfig.json
│
└── frontend/
    ├── src/
    │   ├── app/              # Next.js pages (App Router)
    │   │   ├── categories/
    │   │   ├── products/
    │   │   └── orders/
    │   ├── components/       # React components
    │   ├── lib/              # API client
    │   └── types/            # TypeScript types
    ├── package.json
    └── next.config.js
```

## 🔌 API Endpoints

### Categories
- `GET /categories` - Get all categories
- `GET /categories/:id` - Get category by ID
- `POST /categories` - Create new category
- `PATCH /categories/:id` - Update category
- `DELETE /categories/:id` - Delete category

### Products
- `GET /products` - Get all products
- `GET /products?categoryId=:id` - Get products by category
- `GET /products/:id` - Get product by ID
- `POST /products` - Create new product
- `PATCH /products/:id` - Update product
- `DELETE /products/:id` - Delete product

### Orders
- `GET /orders` - Get all orders
- `GET /orders/:id` - Get order by ID
- `POST /orders` - Create new order
- `PATCH /orders/:id/status` - Update order status
- `DELETE /orders/:id` - Delete order

## 💾 Database Schema

### Categories
- id (PK)
- name
- description
- createdAt
- updatedAt

### Products
- id (PK)
- name
- description
- price
- stock
- imageUrl
- categoryId (FK)
- createdAt
- updatedAt

### Orders
- id (PK)
- customerName
- customerEmail
- customerPhone
- shippingAddress
- totalAmount
- status
- createdAt
- updatedAt

### Order Items
- id (PK)
- orderId (FK)
- productId (FK)
- quantity
- price

## 🎨 Screenshots

### Dashboard
Halaman dashboard menampilkan statistik:
- Total Products
- Total Orders
- Total Categories
- Total Revenue

### Products Management
- Tambah produk baru
- Edit produk
- Hapus produk
- Filter berdasarkan kategori

### Categories Management
- CRUD kategori

### Orders Management
- Lihat semua pesanan
- Detail pesanan
- Update status pesanan

## 🚀 Deployment

### Backend
1. Build aplikasi: `npm run build`
2. Jalankan: `npm run start:prod`
3. Set environment variables di server

### Frontend
1. Build aplikasi: `npm run build`
2. Jalankan: `npm start`
3. Set environment variables

## 🐛 Troubleshooting

### Database Connection Error
- Pastikan PostgreSQL sudah running
- Cek kredensial database di file .env
- Pastikan database `online_shop` sudah dibuat

### CORS Error
- Pastikan frontend URL sudah ditambahkan di CORS configuration backend
- Default: `http://localhost:3000`

### Port Already in Use
- Backend: Ubah PORT di .env
- Frontend: Jalankan dengan port lain: `npm run dev -- -p 3001`

## 📝 License

MIT License

## 👨‍💻 Author

Dibuat dengan ❤️ untuk pembelajaran