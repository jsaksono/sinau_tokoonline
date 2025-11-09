# 💡 Tips & Best Practices

## Development Tips

### 1. Environment Variables
```bash
# Backend (.env)
DB_HOST=localhost
DB_PORT=5432
DB_USERNAME=postgres
DB_PASSWORD=your_secure_password
DB_DATABASE=online_shop
PORT=3001

# Frontend (.env.local)
NEXT_PUBLIC_API_URL=http://localhost:3001
```

**⚠️ Important:**
- Jangan commit file `.env` ke git
- Gunakan password yang kuat untuk production
- Gunakan environment variables berbeda untuk development/staging/production

### 2. Database Management

**Development:**
```typescript
// database.config.ts
synchronize: true  // Auto-create/update tables
logging: true      // Show SQL queries
```

**Production:**
```typescript
synchronize: false  // NEVER auto-sync in production!
logging: false      // Disable logging for performance
```

**Migrations untuk Production:**
```bash
# Generate migration
npm run typeorm migration:generate -- -n AddNewColumn

# Run migration
npm run typeorm migration:run

# Revert migration
npm run typeorm migration:revert
```

### 3. Error Handling Best Practices

**Backend:**
```typescript
// Good ✅
try {
  const product = await this.findOne(id);
  // ... do something
} catch (error) {
  throw new NotFoundException(`Product with ID ${id} not found`);
}

// Bad ❌
const product = await this.findOne(id);
// No error handling
```

**Frontend:**
```typescript
// Good ✅
try {
  const response = await productsApi.create(formData);
  toast.success('Product created successfully');
  fetchProducts();
} catch (error) {
  toast.error('Failed to create product');
  console.error(error);
}

// Bad ❌
const response = await productsApi.create(formData);
// No error handling
```

### 4. Code Organization

**Backend:**
```
modules/
  products/
    products.module.ts      # Module definition
    products.controller.ts  # HTTP endpoints
    products.service.ts     # Business logic
    dto/
      create-product.dto.ts # Input validation
      update-product.dto.ts
```

**Frontend:**
```
app/
  products/
    page.tsx               # Main page
    [id]/
      page.tsx            # Detail page
components/
  ProductCard.tsx         # Reusable component
  ProductForm.tsx
lib/
  api.ts                  # API client
types/
  index.ts                # TypeScript types
```

## Security Best Practices

### 1. Input Validation

**Always validate user input:**
```typescript
// Backend DTO
export class CreateProductDto {
  @IsString()
  @IsNotEmpty()
  @MaxLength(100)
  name: string;

  @IsNumber()
  @Min(0)
  @Max(999999.99)
  price: number;
}
```

### 2. SQL Injection Prevention

**TypeORM protects you automatically:**
```typescript
// Safe ✅ - TypeORM uses parameterized queries
await this.repository.find({ where: { name: userInput } });

// Dangerous ❌ - Never use raw queries with user input
await this.repository.query(`SELECT * FROM products WHERE name = '${userInput}'`);
```

### 3. Authentication (Future Enhancement)

```typescript
// Add JWT authentication
@UseGuards(JwtAuthGuard)
@Controller('products')
export class ProductsController {
  // Only authenticated users can access
}
```

## Performance Optimization

### 1. Database Queries

**Use relations wisely:**
```typescript
// Good ✅ - Load only what you need
findAll() {
  return this.repository.find({
    relations: ['category'],  // Only load category
    select: ['id', 'name', 'price', 'stock']  // Only select needed fields
  });
}

// Bad ❌ - Loads everything
findAll() {
  return this.repository.find({
    relations: ['category', 'orderItems', 'orderItems.order']
  });
}
```

### 2. Frontend Performance

**Use React best practices:**
```typescript
// Good ✅ - Memoize expensive calculations
const totalRevenue = useMemo(() => 
  orders.reduce((sum, order) => sum + order.totalAmount, 0),
  [orders]
);

// Good ✅ - Prevent unnecessary re-renders
const ProductCard = memo(({ product }) => {
  // component code
});

// Bad ❌ - Calculate on every render
const totalRevenue = orders.reduce((sum, order) => sum + order.totalAmount, 0);
```

### 3. Image Optimization

```typescript
// Use Next.js Image component
import Image from 'next/image';

<Image 
  src={product.imageUrl}
  alt={product.name}
  width={100}
  height={100}
  loading="lazy"  // Lazy load images
/>
```

## Testing Tips

### Backend Testing

```typescript
// products.service.spec.ts
describe('ProductsService', () => {
  it('should create a product', async () => {
    const createDto = {
      name: 'Test Product',
      price: 99.99,
      stock: 10,
      categoryId: 1
    };
    
    const result = await service.create(createDto);
    expect(result).toBeDefined();
    expect(result.name).toBe('Test Product');
  });
});
```

### Frontend Testing

```typescript
// Use React Testing Library
import { render, screen } from '@testing-library/react';

test('renders product name', () => {
  render(<ProductCard product={mockProduct} />);
  expect(screen.getByText('Test Product')).toBeInTheDocument();
});
```

## Deployment Checklist

### Backend
- [ ] Set `synchronize: false` in database config
- [ ] Use environment variables for all configs
- [ ] Enable rate limiting
- [ ] Add helmet for security headers
- [ ] Set up logging (Winston, Pino)
- [ ] Enable compression
- [ ] Set up health check endpoint
- [ ] Use PM2 or similar process manager

### Frontend
- [ ] Run `npm run build`
- [ ] Set production API URL
- [ ] Enable image optimization
- [ ] Add analytics (optional)
- [ ] Set up error tracking (Sentry)
- [ ] Configure CDN for static assets
- [ ] Enable caching headers

### Database
- [ ] Regular backups
- [ ] Use connection pooling
- [ ] Set up read replicas (if needed)
- [ ] Monitor query performance
- [ ] Use indexes for frequently queried fields

## Code Quality

### 1. Use TypeScript Strictly

```typescript
// Good ✅
interface Product {
  id: number;
  name: string;
  price: number;
}

const product: Product = {
  id: 1,
  name: 'Laptop',
  price: 999.99
};

// Bad ❌
const product: any = {
  id: 1,
  name: 'Laptop',
  price: 999.99
};
```

### 2. Keep Functions Small

```typescript
// Good ✅ - Single responsibility
async createOrder(dto: CreateOrderDto) {
  await this.validateProducts(dto.items);
  const total = this.calculateTotal(dto.items);
  const order = await this.saveOrder(dto, total);
  await this.updateStock(dto.items);
  return order;
}

// Bad ❌ - Too many responsibilities
async createOrder(dto: CreateOrderDto) {
  // 100+ lines of code doing everything
}
```

### 3. Use Meaningful Names

```typescript
// Good ✅
const fetchProducts = async () => { /* ... */ };
const isProductAvailable = (stock: number) => stock > 0;
const totalOrderAmount = calculateTotal(items);

// Bad ❌
const fp = async () => { /* ... */ };
const check = (s: number) => s > 0;
const x = calc(items);
```

## Git Best Practices

### 1. Commit Messages

```bash
# Good ✅
git commit -m "feat: add product search functionality"
git commit -m "fix: resolve order total calculation bug"
git commit -m "docs: update API documentation"

# Bad ❌
git commit -m "update"
git commit -m "fix bug"
git commit -m "changes"
```

### 2. Branching Strategy

```bash
main        # Production
  └── develop    # Development
       ├── feature/product-search
       ├── feature/user-auth
       └── bugfix/order-total
```

## Common Pitfalls to Avoid

### 1. Not Handling Async Properly

```typescript
// Bad ❌
useEffect(() => {
  fetchProducts();  // No await, error not handled
}, []);

// Good ✅
useEffect(() => {
  const loadProducts = async () => {
    try {
      await fetchProducts();
    } catch (error) {
      console.error(error);
    }
  };
  loadProducts();
}, []);
```

### 2. Memory Leaks

```typescript
// Bad ❌
useEffect(() => {
  const interval = setInterval(() => {
    fetchStats();
  }, 5000);
  // No cleanup!
}, []);

// Good ✅
useEffect(() => {
  const interval = setInterval(() => {
    fetchStats();
  }, 5000);
  return () => clearInterval(interval);  // Cleanup
}, []);
```

### 3. Forgetting to Update State

```typescript
// Bad ❌
const handleDelete = async (id: number) => {
  await productsApi.delete(id);
  // Products list not updated!
};

// Good ✅
const handleDelete = async (id: number) => {
  await productsApi.delete(id);
  fetchProducts();  // Refresh list
};
```

## Monitoring & Logging

### Production Logging

```typescript
// Backend
import { Logger } from '@nestjs/common';

@Injectable()
export class ProductsService {
  private logger = new Logger('ProductsService');

  async create(dto: CreateProductDto) {
    this.logger.log(`Creating product: ${dto.name}`);
    try {
      const product = await this.repository.save(dto);
      this.logger.log(`Product created: ${product.id}`);
      return product;
    } catch (error) {
      this.logger.error(`Failed to create product: ${error.message}`);
      throw error;
    }
  }
}
```

### Error Tracking

Use services like:
- Sentry (Recommended)
- LogRocket
- DataDog
- New Relic

## Resources

### Documentation
- [Nest.js Docs](https://docs.nestjs.com/)
- [Next.js Docs](https://nextjs.org/docs)
- [TypeORM Docs](https://typeorm.io/)
- [PostgreSQL Docs](https://www.postgresql.org/docs/)

### Tools
- [Postman](https://www.postman.com/) - API testing
- [pgAdmin](https://www.pgadmin.org/) - Database management
- [VS Code](https://code.visualstudio.com/) - Code editor
- [Git](https://git-scm.com/) - Version control

### Learning
- [TypeScript Handbook](https://www.typescriptlang.org/docs/)
- [React Docs](https://react.dev/)
- [Tailwind CSS](https://tailwindcss.com/docs)

---

**Remember:** Good code is not just working code, it's maintainable, testable, and scalable code! 🚀