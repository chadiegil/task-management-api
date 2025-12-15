# Task/Project Management API

A secure and scalable RESTful API for task and project management built with Node.js, TypeScript, Express.js, Prisma ORM, and MongoDB.

## Features

- **Authentication & Authorization**: JWT-based authentication with role-based access control
- **User Management**: User registration, login, and profile management
- **Project Management**: Create, update, delete projects with member management
- **Task Management**: Full CRUD operations for tasks with assignment and priority features
- **Security**: Helmet, CORS, input validation, and password hashing
- **Logging**: Request logging with Morgan
- **Docker Support**: Complete Docker and Docker Compose setup for easy deployment

## Tech Stack

- **Runtime**: Node.js
- **Language**: TypeScript
- **Framework**: Express.js
- **Database**: MongoDB
- **ORM**: Prisma
- **Authentication**: JWT (jsonwebtoken)
- **Password Hashing**: bcryptjs
- **Validation**: express-validator
- **Security**: Helmet, CORS
- **Logging**: Morgan
- **Containerization**: Docker & Docker Compose

## Project Structure

```
mern-practice/
├── src/
│   ├── config/
│   │   ├── database.ts       # Prisma client configuration
│   │   └── env.ts            # Environment variables configuration
│   ├── controllers/
│   │   ├── auth.controller.ts    # Authentication controllers
│   │   ├── project.controller.ts # Project controllers
│   │   └── task.controller.ts    # Task controllers
│   ├── middleware/
│   │   ├── auth.middleware.ts       # Authentication & authorization
│   │   ├── error.middleware.ts     # Error handling
│   │   ├── logger.middleware.ts    # Request logging
│   │   └── validation.middleware.ts # Input validation
│   ├── routes/
│   │   ├── auth.routes.ts    # Authentication routes
│   │   ├── project.routes.ts # Project routes
│   │   └── task.routes.ts    # Task routes
│   ├── utils/
│   │   ├── jwt.ts           # JWT utilities
│   │   └── password.ts      # Password hashing utilities
│   ├── validators/
│   │   ├── auth.validator.ts    # Authentication validators
│   │   ├── project.validator.ts # Project validators
│   │   └── task.validator.ts    # Task validators
│   ├── app.ts               # Express app configuration
│   └── server.ts            # Server entry point
├── prisma/
│   └── schema.prisma        # Prisma schema
├── Dockerfile
├── docker-compose.yml
├── docker-compose.prod.yml
├── tsconfig.json
├── package.json
└── .env.example
```

## Getting Started

### Prerequisites

- Node.js (v18 or higher)
- Docker and Docker Compose (optional)
- MongoDB (if not using Docker)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd mern-practice
```

2. Install dependencies:
```bash
npm install
```

3. Set up environment variables:
```bash
cp .env.example .env
```

Edit `.env` and update the values:
```env
NODE_ENV=development
PORT=5000
DATABASE_URL="mongodb://localhost:27017/taskmanagement"
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
JWT_EXPIRE=7d
CORS_ORIGIN=http://localhost:3000
```

4. Generate Prisma Client:
```bash
npm run prisma:generate
```

5. Push the schema to the database:
```bash
npm run prisma:push
```

6. Start the development server:
```bash
npm run dev
```

The API will be available at `http://localhost:5000`

## Docker Deployment

### Development

```bash
docker-compose up
```

This will start both MongoDB and the application in development mode with hot-reload enabled.

### Production

```bash
docker-compose -f docker-compose.prod.yml up -d
```

## API Endpoints

### Authentication

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/auth/register` | Register a new user | No |
| POST | `/api/auth/login` | Login user | No |
| GET | `/api/auth/profile` | Get user profile | Yes |

### Projects

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/projects` | Create a new project | Yes |
| GET | `/api/projects` | Get all projects | Yes |
| GET | `/api/projects/:id` | Get project by ID | Yes |
| PUT | `/api/projects/:id` | Update project | Yes (Owner/Admin) |
| DELETE | `/api/projects/:id` | Delete project | Yes (Owner) |
| POST | `/api/projects/:id/members` | Add member to project | Yes (Owner/Admin) |
| DELETE | `/api/projects/:id/members/:memberId` | Remove member | Yes (Owner/Admin) |

### Tasks

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/tasks` | Create a new task | Yes |
| GET | `/api/tasks` | Get all tasks (with filters) | Yes |
| GET | `/api/tasks/:id` | Get task by ID | Yes |
| PUT | `/api/tasks/:id` | Update task | Yes |
| DELETE | `/api/tasks/:id` | Delete task | Yes (Owner/Admin) |

### Query Parameters for Tasks

- `projectId`: Filter by project ID
- `status`: Filter by status (TODO, IN_PROGRESS, IN_REVIEW, COMPLETED, CANCELLED)
- `priority`: Filter by priority (LOW, MEDIUM, HIGH, URGENT)
- `assignedToMe`: Filter tasks assigned to current user (true/false)

## Request Examples

### Register

```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "password123",
    "name": "John Doe"
  }'
```

### Login

```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "password123"
  }'
```

### Create Project

```bash
curl -X POST http://localhost:5000/api/projects \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "name": "My Project",
    "description": "Project description"
  }'
```

### Create Task

```bash
curl -X POST http://localhost:5000/api/tasks \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "title": "Implement feature",
    "description": "Task description",
    "projectId": "PROJECT_ID",
    "priority": "HIGH",
    "dueDate": "2025-12-31T23:59:59.000Z"
  }'
```

## Database Schema

### User
- id (ObjectId)
- email (unique)
- password (hashed)
- name
- role (USER, ADMIN)
- timestamps

### Project
- id (ObjectId)
- name
- description
- status (ACTIVE, ARCHIVED, COMPLETED)
- createdBy (User reference)
- timestamps

### ProjectMember
- id (ObjectId)
- project (Project reference)
- user (User reference)
- role (OWNER, ADMIN, MEMBER)
- joinedAt

### Task
- id (ObjectId)
- title
- description
- status (TODO, IN_PROGRESS, IN_REVIEW, COMPLETED, CANCELLED)
- priority (LOW, MEDIUM, HIGH, URGENT)
- dueDate
- project (Project reference)
- createdBy (User reference)
- assignedTo (User reference)
- timestamps

## Security Features

- **Password Hashing**: Bcrypt with salt rounds
- **JWT Authentication**: Secure token-based authentication
- **Input Validation**: Express-validator for request validation
- **Helmet**: Security headers
- **CORS**: Configurable cross-origin resource sharing
- **Error Handling**: Centralized error handling with proper status codes

## Scripts

- `npm run dev`: Start development server with hot-reload
- `npm run build`: Build TypeScript to JavaScript
- `npm start`: Start production server
- `npm run prisma:generate`: Generate Prisma Client
- `npm run prisma:push`: Push schema to database
- `npm run prisma:studio`: Open Prisma Studio

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| NODE_ENV | Environment mode | development |
| PORT | Server port | 5000 |
| DATABASE_URL | MongoDB connection string | mongodb://mongo:27017/taskmanagement |
| JWT_SECRET | JWT signing secret | - |
| JWT_EXPIRE | JWT expiration time | 7d |
| CORS_ORIGIN | Allowed CORS origin | http://localhost:3000 |

## License

MIT

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
