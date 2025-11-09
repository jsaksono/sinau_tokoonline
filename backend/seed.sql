-- Seed Categories
INSERT INTO categories (name, description, "createdAt", "updatedAt") VALUES
('Electronics', 'Electronic devices and gadgets', NOW(), NOW()),
('Clothing', 'Fashion and apparel', NOW(), NOW()),
('Books', 'Books and literature', NOW(), NOW()),
('Home & Garden', 'Home improvement and gardening', NOW(), NOW()),
('Sports', 'Sports equipment and gear', NOW(), NOW());

-- Seed Products (after categories are created)
-- Assuming category IDs are 1-5

-- Electronics
INSERT INTO products (name, description, price, stock, "imageUrl", "categoryId", "createdAt", "updatedAt") VALUES
('Laptop HP 14s', 'Laptop with Intel i5 processor, 8GB RAM, 512GB SSD', 699.99, 15, 'https://placehold.co/400x400/3b82f6/white?text=Laptop', 1, NOW(), NOW()),
('Wireless Mouse', 'Ergonomic wireless mouse with 2.4GHz connection', 25.99, 50, 'https://placehold.co/400x400/3b82f6/white?text=Mouse', 1, NOW(), NOW()),
('Bluetooth Speaker', 'Portable bluetooth speaker with 10 hours battery', 49.99, 30, 'https://placehold.co/400x400/3b82f6/white?text=Speaker', 1, NOW(), NOW());

-- Clothing
INSERT INTO products (name, description, price, stock, "imageUrl", "categoryId", "createdAt", "updatedAt") VALUES
('T-Shirt Basic', 'Cotton basic t-shirt available in multiple colors', 19.99, 100, 'https://placehold.co/400x400/8b5cf6/white?text=TShirt', 2, NOW(), NOW()),
('Jeans Regular Fit', 'Classic regular fit jeans for everyday wear', 59.99, 40, 'https://placehold.co/400x400/8b5cf6/white?text=Jeans', 2, NOW(), NOW()),
('Hoodie', 'Comfortable hoodie with front pocket', 45.99, 35, 'https://placehold.co/400x400/8b5cf6/white?text=Hoodie', 2, NOW(), NOW());

-- Books
INSERT INTO products (name, description, price, stock, "imageUrl", "categoryId", "createdAt", "updatedAt") VALUES
('Clean Code', 'A Handbook of Agile Software Craftsmanship', 35.99, 25, 'https://placehold.co/400x400/10b981/white?text=Book', 3, NOW(), NOW()),
('The Pragmatic Programmer', 'Your Journey to Mastery', 42.99, 20, 'https://placehold.co/400x400/10b981/white?text=Book', 3, NOW(), NOW());

-- Home & Garden
INSERT INTO products (name, description, price, stock, "imageUrl", "categoryId", "createdAt", "updatedAt") VALUES
('LED Desk Lamp', 'Adjustable LED desk lamp with touch control', 29.99, 45, 'https://placehold.co/400x400/f59e0b/white?text=Lamp', 4, NOW(), NOW()),
('Plant Pot Set', 'Set of 3 ceramic plant pots', 24.99, 60, 'https://placehold.co/400x400/f59e0b/white?text=Pot', 4, NOW(), NOW());

-- Sports
INSERT INTO products (name, description, price, stock, "imageUrl", "categoryId", "createdAt", "updatedAt") VALUES
('Yoga Mat', 'Non-slip yoga mat with carrying strap', 34.99, 40, 'https://placehold.co/400x400/ef4444/white?text=Yoga', 5, NOW(), NOW()),
('Dumbbell Set', '2kg dumbbell set for home workout', 39.99, 25, 'https://placehold.co/400x400/ef4444/white?text=Dumbbell', 5, NOW(), NOW());

-- Seed Sample Order
INSERT INTO orders ("customerName", "customerEmail", "customerPhone", "shippingAddress", "totalAmount", status, "createdAt", "updatedAt") VALUES
('John Doe', 'john@example.com', '+1234567890', '123 Main St, City, Country', 759.97, 'processing', NOW(), NOW());

-- Seed Order Items (assuming order ID is 1)
INSERT INTO order_items ("orderId", "productId", quantity, price) VALUES
(1, 1, 1, 699.99),
(1, 2, 2, 25.99),
(1, 4, 1, 19.99);