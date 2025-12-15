# API Testing Examples

## Authentication

### Register a New User

```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123",
    "name": "John Doe"
  }'
```

**Response:**
```json
{
  "success": true,
  "message": "User registered successfully",
  "data": {
    "user": {
      "id": "...",
      "email": "john@example.com",
      "name": "John Doe",
      "role": "USER",
      "createdAt": "..."
    },
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
  }
}
```

### Login

```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```

### Get Profile

```bash
curl -X GET http://localhost:5000/api/auth/profile \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

## Projects

### Create a Project

```bash
curl -X POST http://localhost:5000/api/projects \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "name": "Website Redesign",
    "description": "Redesign company website with modern UI"
  }'
```

### Get All Projects

```bash
curl -X GET http://localhost:5000/api/projects \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### Get Project by ID

```bash
curl -X GET http://localhost:5000/api/projects/PROJECT_ID \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### Update Project

```bash
curl -X PUT http://localhost:5000/api/projects/PROJECT_ID \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "name": "Updated Project Name",
    "status": "COMPLETED"
  }'
```

### Delete Project

```bash
curl -X DELETE http://localhost:5000/api/projects/PROJECT_ID \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### Add Member to Project

```bash
curl -X POST http://localhost:5000/api/projects/PROJECT_ID/members \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "userId": "USER_ID",
    "role": "MEMBER"
  }'
```

### Remove Member from Project

```bash
curl -X DELETE http://localhost:5000/api/projects/PROJECT_ID/members/MEMBER_ID \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

## Tasks

### Create a Task

```bash
curl -X POST http://localhost:5000/api/tasks \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "title": "Design homepage mockup",
    "description": "Create high-fidelity mockup for the new homepage",
    "projectId": "PROJECT_ID",
    "priority": "HIGH",
    "dueDate": "2025-12-31T23:59:59.000Z",
    "assignedToId": "USER_ID"
  }'
```

### Get All Tasks

```bash
# All tasks
curl -X GET http://localhost:5000/api/tasks \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"

# Filter by project
curl -X GET "http://localhost:5000/api/tasks?projectId=PROJECT_ID" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"

# Filter by status
curl -X GET "http://localhost:5000/api/tasks?status=IN_PROGRESS" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"

# Filter by priority
curl -X GET "http://localhost:5000/api/tasks?priority=HIGH" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"

# Get tasks assigned to me
curl -X GET "http://localhost:5000/api/tasks?assignedToMe=true" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"

# Combine filters
curl -X GET "http://localhost:5000/api/tasks?projectId=PROJECT_ID&status=TODO&priority=HIGH" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### Get Task by ID

```bash
curl -X GET http://localhost:5000/api/tasks/TASK_ID \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### Update Task

```bash
curl -X PUT http://localhost:5000/api/tasks/TASK_ID \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "title": "Updated task title",
    "status": "IN_PROGRESS",
    "priority": "URGENT"
  }'
```

### Delete Task

```bash
curl -X DELETE http://localhost:5000/api/tasks/TASK_ID \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

## Complete Workflow Example

```bash
# 1. Register a user
REGISTER_RESPONSE=$(curl -s -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "demo@example.com",
    "password": "demo123",
    "name": "Demo User"
  }')

# Extract token (using jq if available)
TOKEN=$(echo $REGISTER_RESPONSE | jq -r '.data.token')
echo "Token: $TOKEN"

# 2. Create a project
PROJECT_RESPONSE=$(curl -s -X POST http://localhost:5000/api/projects \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "name": "Demo Project",
    "description": "A demo project for testing"
  }')

PROJECT_ID=$(echo $PROJECT_RESPONSE | jq -r '.data.id')
echo "Project ID: $PROJECT_ID"

# 3. Create a task
TASK_RESPONSE=$(curl -s -X POST http://localhost:5000/api/tasks \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d "{
    \"title\": \"First Task\",
    \"description\": \"This is a demo task\",
    \"projectId\": \"$PROJECT_ID\",
    \"priority\": \"MEDIUM\"
  }")

echo "Task created: $TASK_RESPONSE"

# 4. Get all tasks
curl -X GET http://localhost:5000/api/tasks \
  -H "Authorization: Bearer $TOKEN"
```

## Status Codes

- `200` - Success
- `201` - Created
- `400` - Bad Request (validation error)
- `401` - Unauthorized (missing or invalid token)
- `403` - Forbidden (insufficient permissions)
- `404` - Not Found
- `500` - Internal Server Error

## Enums

### User Roles
- `USER`
- `ADMIN`

### Project Status
- `ACTIVE`
- `ARCHIVED`
- `COMPLETED`

### Project Member Roles
- `OWNER`
- `ADMIN`
- `MEMBER`

### Task Status
- `TODO`
- `IN_PROGRESS`
- `IN_REVIEW`
- `COMPLETED`
- `CANCELLED`

### Task Priority
- `LOW`
- `MEDIUM`
- `HIGH`
- `URGENT`
