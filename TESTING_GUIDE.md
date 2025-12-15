# Complete API Testing Guide

## Prerequisites

1. Get a JWT token by logging in:
```bash
# Login and save the token
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "alice@example.com",
    "password": "alice123"
  }'

# Save the token
export TOKEN="your-token-here"
```

---

## 🔐 Authentication Endpoints

### 1. Register
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "bob@example.com",
    "password": "bob123",
    "name": "Bob Johnson"
  }'
```

### 2. Login
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "bob@example.com",
    "password": "bob123"
  }'
```

### 3. Get Profile
```bash
curl -X GET http://localhost:5000/api/auth/profile \
  -H "Authorization: Bearer $TOKEN"
```

---

## 📁 Project Endpoints

### 1. Create a Project
```bash
curl -X POST http://localhost:5000/api/projects \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "name": "Website Redesign",
    "description": "Redesign company website with modern UI"
  }'
```

**Save the Project ID from the response for next steps!**

### 2. Get All Projects
```bash
curl -X GET http://localhost:5000/api/projects \
  -H "Authorization: Bearer $TOKEN"
```

### 3. Get Project by ID
```bash
# Replace PROJECT_ID with actual ID
export PROJECT_ID="your-project-id-here"

curl -X GET http://localhost:5000/api/projects/$PROJECT_ID \
  -H "Authorization: Bearer $TOKEN"
```

### 4. Update Project
```bash
curl -X PUT http://localhost:5000/api/projects/$PROJECT_ID \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "name": "Updated Project Name",
    "description": "Updated description",
    "status": "IN_PROGRESS"
  }'
```

**Valid status values:** `ACTIVE`, `ARCHIVED`, `COMPLETED`

### 5. Delete Project
```bash
curl -X DELETE http://localhost:5000/api/projects/$PROJECT_ID \
  -H "Authorization: Bearer $TOKEN"
```

**Note:** Only project OWNER can delete

### 6. Add Member to Project
```bash
# First, create another user to add as member
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "charlie@example.com",
    "password": "charlie123",
    "name": "Charlie Brown"
  }'

# Save the new user's ID from response
export NEW_USER_ID="user-id-here"

# Add member to project
curl -X POST http://localhost:5000/api/projects/$PROJECT_ID/members \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "userId": "'"$NEW_USER_ID"'",
    "role": "MEMBER"
  }'
```

**Valid roles:** `OWNER`, `ADMIN`, `MEMBER`

### 7. Remove Member from Project
```bash
# Replace MEMBER_ID with the ProjectMember ID (not user ID)
export MEMBER_ID="member-id-here"

curl -X DELETE http://localhost:5000/api/projects/$PROJECT_ID/members/$MEMBER_ID \
  -H "Authorization: Bearer $TOKEN"
```

**Note:** Only OWNER/ADMIN can remove members. Cannot remove project OWNER.

---

## ✅ Task Endpoints

### 1. Create a Task
```bash
curl -X POST http://localhost:5000/api/tasks \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "title": "Design homepage mockup",
    "description": "Create high-fidelity mockup for the new homepage",
    "projectId": "'"$PROJECT_ID"'",
    "priority": "HIGH",
    "dueDate": "2025-12-31T23:59:59.000Z"
  }'
```

**Valid priority values:** `LOW`, `MEDIUM`, `HIGH`, `URGENT`

**Save the Task ID from the response!**

### 2. Create Task with Assignment
```bash
curl -X POST http://localhost:5000/api/tasks \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "title": "Implement login feature",
    "description": "Build authentication system",
    "projectId": "'"$PROJECT_ID"'",
    "priority": "URGENT",
    "assignedToId": "'"$NEW_USER_ID"'",
    "dueDate": "2025-12-20T17:00:00.000Z"
  }'
```

### 3. Get All Tasks
```bash
curl -X GET http://localhost:5000/api/tasks \
  -H "Authorization: Bearer $TOKEN"
```

### 4. Get Tasks by Project
```bash
curl -X GET "http://localhost:5000/api/tasks?projectId=$PROJECT_ID" \
  -H "Authorization: Bearer $TOKEN"
```

### 5. Filter Tasks by Status
```bash
curl -X GET "http://localhost:5000/api/tasks?status=TODO" \
  -H "Authorization: Bearer $TOKEN"
```

**Valid status values:** `TODO`, `IN_PROGRESS`, `IN_REVIEW`, `COMPLETED`, `CANCELLED`

### 6. Filter Tasks by Priority
```bash
curl -X GET "http://localhost:5000/api/tasks?priority=HIGH" \
  -H "Authorization: Bearer $TOKEN"
```

### 7. Get Tasks Assigned to Me
```bash
curl -X GET "http://localhost:5000/api/tasks?assignedToMe=true" \
  -H "Authorization: Bearer $TOKEN"
```

### 8. Combine Multiple Filters
```bash
curl -X GET "http://localhost:5000/api/tasks?projectId=$PROJECT_ID&status=IN_PROGRESS&priority=HIGH" \
  -H "Authorization: Bearer $TOKEN"
```

### 9. Get Task by ID
```bash
export TASK_ID="your-task-id-here"

curl -X GET http://localhost:5000/api/tasks/$TASK_ID \
  -H "Authorization: Bearer $TOKEN"
```

### 10. Update Task
```bash
curl -X PUT http://localhost:5000/api/tasks/$TASK_ID \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "title": "Updated task title",
    "status": "IN_PROGRESS",
    "priority": "URGENT",
    "description": "Updated description"
  }'
```

### 11. Assign Task to Someone
```bash
curl -X PUT http://localhost:5000/api/tasks/$TASK_ID \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "assignedToId": "'"$NEW_USER_ID"'"
  }'
```

### 12. Update Task Status Only
```bash
curl -X PUT http://localhost:5000/api/tasks/$TASK_ID \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "status": "COMPLETED"
  }'
```

### 13. Delete Task
```bash
curl -X DELETE http://localhost:5000/api/tasks/$TASK_ID \
  -H "Authorization: Bearer $TOKEN"
```

**Note:** Only project OWNER/ADMIN can delete tasks

---

## 📊 Complete Workflow Example

```bash
#!/bin/bash

# Step 1: Register and login
echo "=== 1. Register User ==="
REGISTER=$(curl -s -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "workflow@example.com",
    "password": "workflow123",
    "name": "Workflow User"
  }')

TOKEN=$(echo $REGISTER | grep -o '"token":"[^"]*' | cut -d'"' -f4)
USER_ID=$(echo $REGISTER | grep -o '"id":"[^"]*' | cut -d'"' -f4)

echo "Token: ${TOKEN:0:30}..."
echo "User ID: $USER_ID"
echo ""

# Step 2: Create a project
echo "=== 2. Create Project ==="
PROJECT=$(curl -s -X POST http://localhost:5000/api/projects \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "name": "Mobile App Development",
    "description": "Build iOS and Android apps"
  }')

PROJECT_ID=$(echo $PROJECT | grep -o '"id":"[^"]*' | head -1 | cut -d'"' -f4)
echo "Project ID: $PROJECT_ID"
echo ""

# Step 3: Create tasks
echo "=== 3. Create Tasks ==="
TASK1=$(curl -s -X POST http://localhost:5000/api/tasks \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "title": "Design app wireframes",
    "description": "Create wireframes for all screens",
    "projectId": "'"$PROJECT_ID"'",
    "priority": "HIGH"
  }')

TASK1_ID=$(echo $TASK1 | grep -o '"id":"[^"]*' | head -1 | cut -d'"' -f4)
echo "Task 1 ID: $TASK1_ID"

TASK2=$(curl -s -X POST http://localhost:5000/api/tasks \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "title": "Setup development environment",
    "description": "Install React Native and dependencies",
    "projectId": "'"$PROJECT_ID"'",
    "priority": "URGENT",
    "status": "IN_PROGRESS"
  }')

TASK2_ID=$(echo $TASK2 | grep -o '"id":"[^"]*' | head -1 | cut -d'"' -f4)
echo "Task 2 ID: $TASK2_ID"
echo ""

# Step 4: Get all tasks for the project
echo "=== 4. Get All Project Tasks ==="
curl -s -X GET "http://localhost:5000/api/tasks?projectId=$PROJECT_ID" \
  -H "Authorization: Bearer $TOKEN" | python3 -m json.tool
echo ""

# Step 5: Update task status
echo "=== 5. Complete Task 1 ==="
curl -s -X PUT http://localhost:5000/api/tasks/$TASK1_ID \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "status": "COMPLETED"
  }' | python3 -m json.tool
echo ""

# Step 6: Get project details with all tasks
echo "=== 6. Get Project Details ==="
curl -s -X GET http://localhost:5000/api/projects/$PROJECT_ID \
  -H "Authorization: Bearer $TOKEN" | python3 -m json.tool

echo ""
echo "=== Workflow Complete! ==="
```

---

## 🎯 Quick Reference

### All Endpoints

| Method | Endpoint | Authentication | Description |
|--------|----------|----------------|-------------|
| POST | `/api/auth/register` | No | Register new user |
| POST | `/api/auth/login` | No | Login user |
| GET | `/api/auth/profile` | Yes | Get user profile |
| POST | `/api/projects` | Yes | Create project |
| GET | `/api/projects` | Yes | Get all projects |
| GET | `/api/projects/:id` | Yes | Get project by ID |
| PUT | `/api/projects/:id` | Yes | Update project |
| DELETE | `/api/projects/:id` | Yes | Delete project |
| POST | `/api/projects/:id/members` | Yes | Add member |
| DELETE | `/api/projects/:id/members/:memberId` | Yes | Remove member |
| POST | `/api/tasks` | Yes | Create task |
| GET | `/api/tasks` | Yes | Get all tasks |
| GET | `/api/tasks/:id` | Yes | Get task by ID |
| PUT | `/api/tasks/:id` | Yes | Update task |
| DELETE | `/api/tasks/:id` | Yes | Delete task |

### Query Parameters for Tasks

| Parameter | Values | Example |
|-----------|--------|---------|
| `projectId` | MongoDB ObjectId | `?projectId=123abc...` |
| `status` | TODO, IN_PROGRESS, IN_REVIEW, COMPLETED, CANCELLED | `?status=TODO` |
| `priority` | LOW, MEDIUM, HIGH, URGENT | `?priority=HIGH` |
| `assignedToMe` | true, false | `?assignedToMe=true` |

### Response Format

**Success:**
```json
{
  "success": true,
  "message": "Operation successful",
  "data": { ... }
}
```

**Error:**
```json
{
  "success": false,
  "message": "Error message here"
}
```

---

## 💡 Tips

1. **Save IDs:** Always save the IDs returned in responses (user, project, task)
2. **Token Expiry:** Tokens expire after 7 days (configurable)
3. **Permissions:**
   - Project OWNER can do everything
   - Project ADMIN can manage members and tasks
   - Project MEMBER can create and update tasks
4. **Validation:** All requests are validated - check error messages for details
5. **Pretty Print:** Add `| python3 -m json.tool` to curl commands for formatted JSON
