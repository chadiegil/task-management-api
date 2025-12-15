# Task Management API - Project Summary

## ✅ What Was Built

A complete, production-ready **Task/Project Management API** with:

### Core Features
- ✅ **JWT Authentication** - Secure token-based authentication
- ✅ **User Management** - Registration, login, profile
- ✅ **Project Management** - Full CRUD with team collaboration
- ✅ **Task Management** - Complete task lifecycle with assignments
- ✅ **Role-Based Access Control** - Project owners, admins, and members
- ✅ **Data Validation** - Input validation with express-validator
- ✅ **Error Handling** - Centralized error handling
- ✅ **Logging** - HTTP request logging with Morgan
- ✅ **Security** - Helmet, CORS, password hashing
- ✅ **Docker Support** - Complete containerization

## 🛠️ Technology Stack

| Category | Technology |
|----------|-----------|
| Runtime | Node.js 20 |
| Language | TypeScript |
| Framework | Express.js |
| Database | MongoDB 7.0 |
| ORM | Prisma 5.22 |
| Authentication | JWT (jsonwebtoken) |
| Password Hashing | bcryptjs |
| Validation | express-validator |
| Security | Helmet, CORS |
| Logging | Morgan |
| Containerization | Docker & Docker Compose |

## 📁 Project Structure

```
mern-practice/
├── src/
│   ├── config/           # Configuration files
│   │   ├── database.ts   # Prisma client & connection
│   │   └── env.ts        # Environment variables
│   ├── controllers/      # Business logic
│   │   ├── auth.controller.ts
│   │   ├── project.controller.ts
│   │   └── task.controller.ts
│   ├── middleware/       # Express middleware
│   │   ├── auth.middleware.ts       # JWT authentication
│   │   ├── error.middleware.ts      # Error handling
│   │   ├── logger.middleware.ts     # Request logging
│   │   └── validation.middleware.ts # Input validation
│   ├── routes/          # API routes
│   │   ├── auth.routes.ts
│   │   ├── project.routes.ts
│   │   └── task.routes.ts
│   ├── utils/           # Utility functions
│   │   ├── jwt.ts       # JWT helpers
│   │   └── password.ts  # Password hashing
│   ├── validators/      # Request validators
│   │   ├── auth.validator.ts
│   │   ├── project.validator.ts
│   │   └── task.validator.ts
│   ├── app.ts          # Express app setup
│   └── server.ts       # Server entry point
├── prisma/
│   └── schema.prisma   # Database schema
├── Dockerfile          # Multi-stage Docker build
├── docker-compose.yml  # Development setup
├── docker-compose.prod.yml # Production setup
├── tsconfig.json       # TypeScript config
├── package.json        # Dependencies
├── .env.example        # Environment template
├── setup.sh           # Quick setup script
├── API_EXAMPLES.md    # API usage examples
└── README.md          # Documentation
```

## 🗄️ Database Models

### User
- Email, password (hashed), name, role
- Relations: projects, tasks, projectMembers

### Project
- Name, description, status
- Relations: creator, members, tasks

### ProjectMember
- User-Project association with roles (OWNER/ADMIN/MEMBER)

### Task
- Title, description, status, priority, due date
- Relations: project, creator, assignedTo

## 🔐 Security Features

1. **Password Security**
   - Bcrypt hashing with 10 salt rounds
   - Never stored in plain text

2. **JWT Authentication**
   - Signed tokens with configurable expiration
   - Bearer token authentication
   - Token verification middleware

3. **Authorization**
   - Role-based access control
   - Project-level permissions (Owner/Admin/Member)
   - Route-level protection

4. **Input Validation**
   - Email format validation
   - Password strength requirements
   - ObjectId format validation
   - Enum value validation

5. **Security Headers**
   - Helmet middleware for security headers
   - CORS configuration
   - Request size limits

## 🚀 Quick Start

### Using Docker (Recommended)

```bash
# 1. Run setup script
./setup.sh

# 2. Check status
docker compose ps

# 3. View logs
docker compose logs -f app
```

### Manual Setup

```bash
# 1. Install dependencies
npm install

# 2. Setup environment
cp .env.example .env

# 3. Start MongoDB
docker compose up mongo -d

# 4. Generate Prisma Client
npm run prisma:generate

# 5. Push schema to database
npm run prisma:push

# 6. Start development server
npm run dev
```

## 🔗 API Endpoints

### Authentication (`/api/auth`)
- `POST /register` - Register new user
- `POST /login` - Login user
- `GET /profile` - Get user profile (protected)

### Projects (`/api/projects`)
- `POST /` - Create project
- `GET /` - List all projects
- `GET /:id` - Get project details
- `PUT /:id` - Update project
- `DELETE /:id` - Delete project
- `POST /:id/members` - Add member
- `DELETE /:id/members/:memberId` - Remove member

### Tasks (`/api/tasks`)
- `POST /` - Create task
- `GET /` - List tasks (with filters)
- `GET /:id` - Get task details
- `PUT /:id` - Update task
- `DELETE /:id` - Delete task

**Query Parameters for Tasks:**
- `projectId` - Filter by project
- `status` - Filter by status
- `priority` - Filter by priority
- `assignedToMe=true` - Show only assigned tasks

## 🧪 Testing the API

See [API_EXAMPLES.md](API_EXAMPLES.md) for detailed examples.

**Quick Test:**
```bash
# Health check
curl http://localhost:5000/health

# Register a user
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"test123","name":"Test User"}'
```

## 🐳 Docker Commands

```bash
# Start services
docker compose up -d

# Stop services
docker compose down

# View logs
docker compose logs -f app

# Rebuild after code changes
docker compose up --build -d

# Clean restart (removes volumes)
docker compose down -v
docker compose up --build -d

# Production deployment
docker compose -f docker-compose.prod.yml up -d
```

## 🔧 Development Commands

```bash
# Development server with hot-reload
npm run dev

# Build TypeScript to JavaScript
npm run build

# Start production server
npm start

# Generate Prisma Client
npm run prisma:generate

# Push schema changes to database
npm run prisma:push

# Open Prisma Studio (database GUI)
npm run prisma:studio
```

## 📊 Database Management

### Prisma Studio
```bash
npm run prisma:studio
```
Opens a visual database browser at `http://localhost:5555`

### Schema Changes
1. Edit `prisma/schema.prisma`
2. Run `npm run prisma:generate`
3. Run `npm run prisma:push`

## 🛡️ Error Handling

The API uses centralized error handling with proper HTTP status codes:

- `200` - Success
- `201` - Created
- `400` - Bad Request (validation errors)
- `401` - Unauthorized (missing/invalid token)
- `403` - Forbidden (insufficient permissions)
- `404` - Not Found
- `500` - Internal Server Error

Error responses follow this format:
```json
{
  "success": false,
  "message": "Error message here"
}
```

## 🔍 Troubleshooting

### Issue: OpenSSL errors with Prisma
**Fixed:** Dockerfile now installs OpenSSL for Alpine Linux

### Issue: TypeScript compilation errors
**Fixed:** All unused parameters prefixed with `_`

### Issue: MongoDB connection fails
**Solution:** Ensure MongoDB container is healthy before app starts (health check configured)

### Issue: Port already in use
**Solution:**
```bash
# Stop existing containers
docker compose down

# Or change PORT in .env
```

## 📝 Environment Variables

Required variables (see `.env.example`):
- `NODE_ENV` - Environment (development/production)
- `PORT` - Server port (default: 5000)
- `DATABASE_URL` - MongoDB connection string
- `JWT_SECRET` - Secret key for JWT signing
- `JWT_EXPIRE` - Token expiration time
- `CORS_ORIGIN` - Allowed CORS origin

## 🎯 Next Steps

Potential enhancements:
- [ ] Add email verification
- [ ] Implement password reset
- [ ] Add file upload for attachments
- [ ] Implement real-time updates (WebSockets)
- [ ] Add task comments and activity log
- [ ] Implement notifications
- [ ] Add unit and integration tests
- [ ] Set up CI/CD pipeline
- [ ] Add API rate limiting
- [ ] Implement data pagination

## 📄 License

MIT

## 🙌 Contributing

Contributions welcome! Please ensure:
- Code follows existing patterns
- All TypeScript types are properly defined
- Error handling is implemented
- Security best practices are followed
