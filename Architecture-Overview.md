# 🏗️ Architecture Overview

## System Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                         FRONTEND                             │
│                      (Next.js 14)                            │
│                                                               │
│  ┌─────────────┐  ┌──────────────┐  ┌──────────────┐       │
│  │  Dashboard  │  │   Products   │  │  Categories  │       │
│  │    Page     │  │     Page     │  │     Page     │       │
│  └─────────────┘  └──────────────┘  └──────────────┘       │
│                                                               │
│  ┌─────────────┐  ┌──────────────┐  ┌──────────────┐       │
│  │   Orders    │  │   Sidebar    │  │  API Client  │       │
│  │    Page     │  │  Component   │  │   (Axios)    │       │
│  └─────────────┘  └──────────────┘  └──────────────┘       │
│                                           │                   │
└───────────────────────────────────────────┼───────────────────┘
                                            │
                                   HTTP/REST API
                                            │
┌───────────────────────────────────────────┼───────────────────┐
│                                           ▼                    │
│                        BACKEND                                │
│                       (Nest.js)                               │
│                                                               │
│  ┌────────────────────────────────────────────────────────┐  │
│  │                   Controllers                           │  │
│  │  ┌──────────────┐  ┌──────────────┐  ┌─────────────┐  │  │
│  │  │  Categories  │  │   Products   │  │   Orders    │  │  │
│  │  │ Controller   │  │  Controller  │  │ Controller  │  │  │
│  │  └──────────────┘  └──────────────┘  └─────────────┘  │  │
│  └────────────────────────────────────────────────────────┘  │
│                            │                                  │
│  ┌────────────────────────────────────────────────────────┐  │
│  │                     Services                            │  │
│  │  ┌──────────────┐  ┌──────────────┐  ┌─────────────┐  │  │
│  │  │  Categories  │  │   Products   │  │   Orders    │  │  │
│  │  │   Service    │  │   Service    │  │   Service   │  │  │
│  │  └──────────────┘  └──────────────┘  └─────────────┘  │  │
│  └────────────────────────────────────────────────────────┘  │
│                            │                                  │
│  ┌────────────────────────────────────────────────────────┐  │
│  │                   TypeORM Layer                         │  │
│  │  ┌──────────────┐  ┌──────────────┐  ┌─────────────┐  │  │
│  │  │   Category   │  │   Product    │  │    Order    │  │  │
│  │  │   Repository │  │  Repository  │  │  Repository │  │  │
│  │  └──────────────┘  └──────────────┘  └─────────────┘  │  │
│  └────────────────────────────────────────────────────────┘  │
│                            │                                  │
└────────────────────────────┼──────────────────────────────────┘
                             │
                      SQL Queries
                             │
┌────────────────────────────▼──────────────────────────────────┐
│                      DATABASE                                 │
│                    (PostgreSQL)                               │
│                                                               │
│  ┌──────────────┐  ┌──────────────┐  ┌─────────────┐        │
│  │ categories   │  │   products   │  │   orders    │        │
│  │              │  │              │  │             │        │
│  │ - id         │  │ - id         │  │ - id        │        │
│  │ - name       │  │ - name       │  │ - customer  │        │
│  │ - description│  │ - price      │  │ - total     │        │
│  └──────────────┘  │ - stock      │  │ - status    │        │
│                    │ - categoryId │  └─────────────┘        │
│  ┌──────────────┐  └──────────────┘                          │
│  │ order_items  │                                            │
│  │              │                                            │
│  │ - id         │                                            │
│  │ - orderId    │                                            │
│  │ - productId  │                                            │
│  │ - quantity   │                                            │
│  └──────────────┘                                            │
└───────────────────────────────────────────────────────────────┘
```

## Request Flow

### Example: Create Product

```
1. User fills form in Frontend
   ↓
2. Frontend validates input
   ↓
3. POST /products → Backend Controller
   ↓
4. Controller validates DTO
   ↓
5. Controller → ProductsService
   ↓
6. Service validates business logic
   ↓
7. Service → TypeORM Repository
   ↓
8. Repository executes SQL INSERT
   ↓
9. PostgreSQL saves data
   ↓
10. Response flows back to Frontend
   ↓
11. Frontend shows success toast
   ↓
12. Frontend refreshes product list
```

## Data Flow Diagram

```
┌──────────┐
│  Client  │
│ Browser  │
└────┬─────┘
     │ HTTP Request
     ▼
┌────────────────────┐
│  Next.js Frontend  │
│   (Port 3000)      │
└────┬───────────────┘
     │ API Call (Axios)
     ▼
┌────────────────────┐
│  NestJS Backend    │
│   (Port 3001)      │
│                    │
│  ┌──────────────┐  │
│  │ Controller   │  │
│  └──────┬───────┘  │
│         │          │
│  ┌──────▼───────┐  │
│  │   Service    │  │
│  └──────┬───────┘  │
│         │          │
│  ┌──────▼───────┐  │
│  │ Repository   │  │
│  └──────┬───────┘  │
└─────────┼──────────┘
          │ SQL Query
          ▼
┌────────────────────┐
│   PostgreSQL DB    │
│   (Port 5432)      │
└────────────────────┘
```

## Database Schema Relationships

```
┌──────────────────┐
│   categories     │
│                  │
│  PK id           │
│     name         │
│     description  │
└────────┬─────────┘
         │ 1
         │
         │ has many
         │
         │ N
┌────────▼─────────┐
│    products      │
│                  │
│  PK id           │
│     name         │
│     price        │
│     stock        │
│  FK categoryId   │◄───┐
└────────┬─────────┘     │
         │ 1             │
         │               │
         │ referenced by │
         │               │
         │ N             │
┌────────▼─────────┐     │
│   order_items    │     │
│                  │     │
│  PK id           │     │
│  FK orderId      │─────┼────┐
│  FK productId    │─────┘    │
│     quantity     │          │
│     price        │          │
└──────────────────┘          │
                              │ N
                              │
                              │ belongs to
                              │
                              │ 1
                        ┌─────▼────────┐
                        │    orders    │
                        │              │
                        │  PK id       │
                        │  customerName│
                        │  totalAmount │
                        │  status      │
                        └──────────────┘
```

## Module Structure

```
Backend Modules:
├── AppModule (Root)
    ├── ConfigModule (Global)
    ├── TypeOrmModule (Database)
    ├── CategoriesModule
    │   ├── CategoriesController
    │   ├── CategoriesService
    │   └── Category Entity
    ├── ProductsModule
    │   ├── ProductsController
    │   ├── ProductsService
    │   └── Product Entity
    └── OrdersModule
        ├── OrdersController
        ├── OrdersService
        ├── Order Entity
        └── OrderItem Entity
```

## Technology Stack

```
┌─────────────────────────────────────────┐
│           Frontend Stack                │
├─────────────────────────────────────────┤
│  • Next.js 14 (React Framework)         │
│  • TypeScript (Type Safety)             │
│  • Tailwind CSS (Styling)               │
│  • Axios (HTTP Client)                  │
│  • React Icons (Icons)                  │
│  • React Toastify (Notifications)       │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│            Backend Stack                │
├─────────────────────────────────────────┤
│  • Nest.js (Node.js Framework)          │
│  • TypeScript (Type Safety)             │
│  • TypeORM (ORM)                        │
│  • Class Validator (Validation)         │
│  • PostgreSQL Driver (pg)               │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│           Database Stack                │
├─────────────────────────────────────────┤
│  • PostgreSQL 14+ (RDBMS)               │
│  • TypeORM Migrations                   │
└─────────────────────────────────────────┘
```

## Deployment Architecture (Proposed)

```
┌────────────────────────────────────────────────┐
│                  Internet                      │
└───────────────────┬────────────────────────────┘
                    │
        ┌───────────┴───────────┐
        │                       │
┌───────▼──────┐      ┌─────────▼────────┐
│   Vercel     │      │   Railway/       │
│  (Frontend)  │      │   Render         │
│              │      │   (Backend)      │
│  Next.js     │      │   Nest.js        │
│  Static +    │──────┤   API            │
│  SSR         │ API  │   Server         │
└──────────────┘      └─────────┬────────┘
                                │
                      ┌─────────▼────────┐
                      │  AWS RDS /       │
                      │  Supabase        │
                      │  (PostgreSQL)    │
                      └──────────────────┘
```

## Security Layers

```
Request Flow with Security:

Browser
  │
  ├─ HTTPS/TLS
  ↓
Frontend (Next.js)
  │
  ├─ CORS Policy
  ├─ API Key (Future)
  ↓
Backend (Nest.js)
  │
  ├─ Rate Limiting
  ├─ Input Validation (DTOs)
  ├─ Authentication (Future)
  ├─ Authorization (Future)
  ├─ SQL Injection Protection (TypeORM)
  ↓
Database (PostgreSQL)
  │
  ├─ Encrypted Connection
  ├─ User Permissions
  ↓
Data Storage
```

## API Endpoints Overview

```
Categories API:
├── GET    /categories          → Get all categories
├── GET    /categories/:id      → Get one category
├── POST   /categories          → Create category
├── PATCH  /categories/:id      → Update category
└── DELETE /categories/:id      → Delete category

Products API:
├── GET    /products            → Get all products
├── GET    /products?categoryId → Filter by category
├── GET    /products/:id        → Get one product
├── POST   /products            → Create product
├── PATCH  /products/:id        → Update product
└── DELETE /products/:id        → Delete product

Orders API:
├── GET    /orders              → Get all orders
├── GET    /orders/:id          → Get one order
├── POST   /orders              → Create order
├── PATCH  /orders/:id/status   → Update order status
└── DELETE /orders/:id          → Delete order
```

---

## Scalability Considerations

### Horizontal Scaling
```
         Load Balancer
              │
    ┌─────────┼─────────┐
    │         │         │
Backend 1  Backend 2  Backend 3
    │         │         │
    └─────────┼─────────┘
              │
          Database
       (with replicas)
```

### Caching Layer (Future)
```
Frontend → Redis Cache → Backend → Database
              ↑
              │
         Cache frequently
         accessed data
```

### Microservices Evolution (Future)
```
Current Monolith:
  ┌──────────────────┐
  │   NestJS App     │
  │  All Services    │
  └──────────────────┘

Future Microservices:
  ┌──────────┐  ┌──────────┐  ┌──────────┐
  │ Product  │  │  Order   │  │  User    │
  │ Service  │  │ Service  │  │ Service  │
  └──────────┘  └──────────┘  └──────────┘
```

---

**This architecture is designed to be simple, maintainable, and scalable!** 🚀