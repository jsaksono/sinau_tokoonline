# API Documentation

Base URL: `http://localhost:3001`

## Categories API

### Get All Categories
```http
GET /categories
```

**Response:**
```json
[
  {
    "id": 1,
    "name": "Electronics",
    "description": "Electronic devices and gadgets",
    "createdAt": "2024-01-01T00:00:00.000Z",
    "updatedAt": "2024-01-01T00:00:00.000Z",
    "products": []
  }
]
```

### Get Category by ID
```http
GET /categories/:id
```

**Response:**
```json
{
  "id": 1,
  "name": "Electronics",
  "description": "Electronic devices and gadgets",
  "createdAt": "2024-01-01T00:00:00.000Z",
  "updatedAt": "2024-01-01T00:00:00.000Z",
  "products": [
    {
      "id": 1,
      "name": "Laptop",
      "price": 999.99,
      "stock": 10
    }
  ]
}
```

### Create Category
```http
POST /categories
Content-Type: application/json
```

**Request Body:**
```json
{
  "name": "Electronics",
  "description": "Electronic devices and gadgets"
}
```

**Response:**
```json
{
  "id": 1,
  "name": "Electronics",
  "description": "Electronic devices and gadgets",
  "createdAt": "2024-01-01T00:00:00.000Z",
  "updatedAt": "2024-01-01T00:00:00.000Z"
}
```

### Update Category
```http
PATCH /categories/:id
Content-Type: application/json
```

**Request Body:**
```json
{
  "name": "Updated Electronics",
  "description": "Updated description"
}
```

**Response:**
```json
{
  "id": 1,
  "name": "Updated Electronics",
  "description": "Updated description",
  "createdAt": "2024-01-01T00:00:00.000Z",
  "updatedAt": "2024-01-01T12:00:00.000Z"
}
```

### Delete Category
```http
DELETE /categories/:id
```

**Response:** 200 OK

---

## Products API

### Get All Products
```http
GET /products
```

**Optional Query Parameters:**
- `categoryId`: Filter by category ID

**Examples:**
- Get all products: `GET /products`
- Get products by category: `GET /products?categoryId=1`

**Response:**
```json
[
  {
    "id": 1,
    "name": "Laptop HP 14s",
    "description": "Laptop with Intel i5 processor",
    "price": 699.99,
    "stock": 15,
    "imageUrl": "https://example.com/laptop.jpg",
    "categoryId": 1,
    "category": {
      "id": 1,
      "name": "Electronics"
    },
    "createdAt": "2024-01-01T00:00:00.000Z",
    "updatedAt": "2024-01-01T00:00:00.000Z"
  }
]
```

### Get Product by ID
```http
GET /products/:id
```

**Response:**
```json
{
  "id": 1,
  "name": "Laptop HP 14s",
  "description": "Laptop with Intel i5 processor",
  "price": 699.99,
  "stock": 15,
  "imageUrl": "https://example.com/laptop.jpg",
  "categoryId": 1,
  "category": {
    "id": 1,
    "name": "Electronics",
    "description": "Electronic devices"
  },
  "createdAt": "2024-01-01T00:00:00.000Z",
  "updatedAt": "2024-01-01T00:00:00.000Z"
}
```

### Create Product
```http
POST /products
Content-Type: application/json
```

**Request Body:**
```json
{
  "name": "Laptop HP 14s",
  "description": "Laptop with Intel i5 processor, 8GB RAM, 512GB SSD",
  "price": 699.99,
  "stock": 15,
  "imageUrl": "https://example.com/laptop.jpg",
  "categoryId": 1
}
```

**Validation Rules:**
- `name`: Required, string
- `description`: Required, string
- `price`: Required, number, minimum 0
- `stock`: Required, number, minimum 0
- `imageUrl`: Optional, string
- `categoryId`: Required, number (must exist)

**Response:**
```json
{
  "id": 1,
  "name": "Laptop HP 14s",
  "description": "Laptop with Intel i5 processor, 8GB RAM, 512GB SSD",
  "price": 699.99,
  "stock": 15,
  "imageUrl": "https://example.com/laptop.jpg",
  "categoryId": 1,
  "createdAt": "2024-01-01T00:00:00.000Z",
  "updatedAt": "2024-01-01T00:00:00.000Z"
}
```

### Update Product
```http
PATCH /products/:id
Content-Type: application/json
```

**Request Body (all fields optional):**
```json
{
  "name": "Updated Laptop",
  "price": 799.99,
  "stock": 20
}
```

**Response:**
```json
{
  "id": 1,
  "name": "Updated Laptop",
  "description": "Laptop with Intel i5 processor, 8GB RAM, 512GB SSD",
  "price": 799.99,
  "stock": 20,
  "imageUrl": "https://example.com/laptop.jpg",
  "categoryId": 1,
  "createdAt": "2024-01-01T00:00:00.000Z",
  "updatedAt": "2024-01-01T12:00:00.000Z"
}
```

### Delete Product
```http
DELETE /products/:id
```

**Response:** 200 OK

---

## Orders API

### Get All Orders
```http
GET /orders
```

**Response:**
```json
[
  {
    "id": 1,
    "customerName": "John Doe",
    "customerEmail": "john@example.com",
    "customerPhone": "+1234567890",
    "shippingAddress": "123 Main St, City, Country",
    "totalAmount": 759.97,
    "status": "processing",
    "items": [
      {
        "id": 1,
        "productId": 1,
        "quantity": 1,
        "price": 699.99,
        "product": {
          "id": 1,
          "name": "Laptop HP 14s"
        }
      },
      {
        "id": 2,
        "productId": 2,
        "quantity": 2,
        "price": 25.99,
        "product": {
          "id": 2,
          "name": "Wireless Mouse"
        }
      }
    ],
    "createdAt": "2024-01-01T00:00:00.000Z",
    "updatedAt": "2024-01-01T00:00:00.000Z"
  }
]
```

### Get Order by ID
```http
GET /orders/:id
```

**Response:**
```json
{
  "id": 1,
  "customerName": "John Doe",
  "customerEmail": "john@example.com",
  "customerPhone": "+1234567890",
  "shippingAddress": "123 Main St, City, Country",
  "totalAmount": 759.97,
  "status": "processing",
  "items": [
    {
      "id": 1,
      "productId": 1,
      "quantity": 1,
      "price": 699.99,
      "product": {
        "id": 1,
        "name": "Laptop HP 14s",
        "imageUrl": "https://example.com/laptop.jpg"
      }
    }
  ],
  "createdAt": "2024-01-01T00:00:00.000Z",
  "updatedAt": "2024-01-01T00:00:00.000Z"
}
```

### Create Order
```http
POST /orders
Content-Type: application/json
```

**Request Body:**
```json
{
  "customerName": "John Doe",
  "customerEmail": "john@example.com",
  "customerPhone": "+1234567890",
  "shippingAddress": "123 Main St, City, Country",
  "items": [
    {
      "productId": 1,
      "quantity": 1
    },
    {
      "productId": 2,
      "quantity": 2
    }
  ]
}
```

**Validation Rules:**
- `customerName`: Required, string
- `customerEmail`: Required, valid email
- `customerPhone`: Required, string
- `shippingAddress`: Required, string
- `items`: Required, array with minimum 1 item
  - `productId`: Required, number (must exist)
  - `quantity`: Required, number, minimum 1

**Process:**
1. Validates all products exist
2. Checks stock availability
3. Calculates total amount
4. Creates order with items
5. Updates product stock

**Response:**
```json
{
  "id": 1,
  "customerName": "John Doe",
  "customerEmail": "john@example.com",
  "customerPhone": "+1234567890",
  "shippingAddress": "123 Main St, City, Country",
  "totalAmount": 759.97,
  "status": "pending",
  "items": [
    {
      "id": 1,
      "productId": 1,
      "quantity": 1,
      "price": 699.99
    }
  ],
  "createdAt": "2024-01-01T00:00:00.000Z",
  "updatedAt": "2024-01-01T00:00:00.000Z"
}
```

**Error Responses:**
```json
// Product not found
{
  "statusCode": 404,
  "message": "Product with ID 999 not found"
}

// Insufficient stock
{
  "statusCode": 400,
  "message": "Insufficient stock for product Laptop HP 14s"
}
```

### Update Order Status
```http
PATCH /orders/:id/status
Content-Type: application/json
```

**Request Body:**
```json
{
  "status": "shipped"
}
```

**Valid Status Values:**
- `pending`
- `processing`
- `shipped`
- `delivered`
- `cancelled`

**Response:**
```json
{
  "id": 1,
  "customerName": "John Doe",
  "customerEmail": "john@example.com",
  "customerPhone": "+1234567890",
  "shippingAddress": "123 Main St, City, Country",
  "totalAmount": 759.97,
  "status": "shipped",
  "items": [...],
  "createdAt": "2024-01-01T00:00:00.000Z",
  "updatedAt": "2024-01-01T12:00:00.000Z"
}
```

### Delete Order
```http
DELETE /orders/:id
```

**Note:** Deleting an order will restore the product stock if the order was not already cancelled.

**Response:** 200 OK

---

## Error Responses

### 400 Bad Request
```json
{
  "statusCode": 400,
  "message": [
    "name should not be empty",
    "price must be a positive number"
  ],
  "error": "Bad Request"
}
```

### 404 Not Found
```json
{
  "statusCode": 404,
  "message": "Product with ID 999 not found",
  "error": "Not Found"
}
```

### 500 Internal Server Error
```json
{
  "statusCode": 500,
  "message": "Internal server error"
}
```

---

## Testing with cURL

### Create Category
```bash
curl -X POST http://localhost:3001/categories \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Electronics",
    "description": "Electronic devices"
  }'
```

### Create Product
```bash
curl -X POST http://localhost:3001/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Laptop",
    "description": "Gaming laptop",
    "price": 999.99,
    "stock": 10,
    "categoryId": 1
  }'
```

### Create Order
```bash
curl -X POST http://localhost:3001/orders \
  -H "Content-Type: application/json" \
  -d '{
    "customerName": "John Doe",
    "customerEmail": "john@example.com",
    "customerPhone": "+1234567890",
    "shippingAddress": "123 Main St",
    "items": [
      {
        "productId": 1,
        "quantity": 2
      }
    ]
  }'
```

### Update Order Status
```bash
curl -X PATCH http://localhost:3001/orders/1/status \
  -H "Content-Type: application/json" \
  -d '{
    "status": "shipped"
  }'
```

## Postman Collection

Import this JSON into Postman for easy testing:

```json
{
  "info": {
    "name": "Online Shop API",
    "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json"
  },
  "item": [
    {
      "name": "Categories",
      "item": [
        {
          "name": "Get All Categories",
          "request": {
            "method": "GET",
            "url": "{{base_url}}/categories"
          }
        },
        {
          "name": "Create Category",
          "request": {
            "method": "POST",
            "url": "{{base_url}}/categories",
            "body": {
              "mode": "raw",
              "raw": "{\"name\": \"Electronics\", \"description\": \"Electronic devices\"}"
            }
          }
        }
      ]
    }
  ],
  "variable": [
    {
      "key": "base_url",
      "value": "http://localhost:3001"
    }
  ]
}
```