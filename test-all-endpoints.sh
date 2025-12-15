#!/bin/bash

echo "========================================="
echo "  Testing All API Endpoints"
echo "========================================="
echo ""

# Get token
echo "Step 1: Getting authentication token..."
curl -s -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"alice@example.com","password":"alice123"}' > /tmp/login_resp.json

TOKEN=$(python3 -c "import json; print(json.load(open('/tmp/login_resp.json'))['data']['token'])")
USER_ID=$(python3 -c "import json; print(json.load(open('/tmp/login_resp.json'))['data']['user']['id'])")

echo "✅ Token obtained"
echo "User ID: $USER_ID"
echo ""

# ==================== PROJECT ENDPOINTS ====================
echo "========================================="
echo "  PROJECT ENDPOINTS"
echo "========================================="
echo ""

# Create Project
echo "Test 1: Create a Project"
echo "POST /api/projects"
echo ""
curl -s -X POST http://localhost:5000/api/projects \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"name":"Mobile App Development","description":"Build iOS and Android apps"}' \
  | python3 -m json.tool > /tmp/create_project.json

cat /tmp/create_project.json
PROJECT_ID=$(python3 -c "import json; print(json.load(open('/tmp/create_project.json'))['data']['id'])")
echo ""
echo "✅ Project created with ID: $PROJECT_ID"
echo ""
echo "---"
echo ""

# Get All Projects
echo "Test 2: Get All Projects"
echo "GET /api/projects"
echo ""
curl -s -X GET http://localhost:5000/api/projects \
  -H "Authorization: Bearer $TOKEN" \
  | python3 -m json.tool
echo ""
echo "---"
echo ""

# Get Project by ID
echo "Test 3: Get Project by ID"
echo "GET /api/projects/$PROJECT_ID"
echo ""
curl -s -X GET "http://localhost:5000/api/projects/$PROJECT_ID" \
  -H "Authorization: Bearer $TOKEN" \
  | python3 -m json.tool
echo ""
echo "---"
echo ""

# Update Project
echo "Test 4: Update Project"
echo "PUT /api/projects/$PROJECT_ID"
echo ""
curl -s -X PUT "http://localhost:5000/api/projects/$PROJECT_ID" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"name":"Updated Mobile App","status":"ACTIVE"}' \
  | python3 -m json.tool
echo ""
echo "---"
echo ""

# ==================== TASK ENDPOINTS ====================
echo "========================================="
echo "  TASK ENDPOINTS"
echo "========================================="
echo ""

# Create Task 1
echo "Test 5: Create Task 1"
echo "POST /api/tasks"
echo ""
curl -s -X POST http://localhost:5000/api/tasks \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d "{\"title\":\"Design app wireframes\",\"description\":\"Create wireframes for all screens\",\"projectId\":\"$PROJECT_ID\",\"priority\":\"HIGH\"}" \
  | python3 -m json.tool > /tmp/task1.json

cat /tmp/task1.json
TASK1_ID=$(python3 -c "import json; print(json.load(open('/tmp/task1.json'))['data']['id'])")
echo ""
echo "✅ Task 1 created with ID: $TASK1_ID"
echo ""
echo "---"
echo ""

# Create Task 2
echo "Test 6: Create Task 2 (with assignment)"
echo "POST /api/tasks"
echo ""
curl -s -X POST http://localhost:5000/api/tasks \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d "{\"title\":\"Setup dev environment\",\"description\":\"Install dependencies\",\"projectId\":\"$PROJECT_ID\",\"priority\":\"URGENT\",\"assignedToId\":\"$USER_ID\",\"dueDate\":\"2025-12-31T23:59:59.000Z\"}" \
  | python3 -m json.tool > /tmp/task2.json

cat /tmp/task2.json
TASK2_ID=$(python3 -c "import json; print(json.load(open('/tmp/task2.json'))['data']['id'])")
echo ""
echo "✅ Task 2 created with ID: $TASK2_ID"
echo ""
echo "---"
echo ""

# Get All Tasks
echo "Test 7: Get All Tasks"
echo "GET /api/tasks"
echo ""
curl -s -X GET http://localhost:5000/api/tasks \
  -H "Authorization: Bearer $TOKEN" \
  | python3 -m json.tool
echo ""
echo "---"
echo ""

# Filter Tasks by Project
echo "Test 8: Get Tasks for Specific Project"
echo "GET /api/tasks?projectId=$PROJECT_ID"
echo ""
curl -s -X GET "http://localhost:5000/api/tasks?projectId=$PROJECT_ID" \
  -H "Authorization: Bearer $TOKEN" \
  | python3 -m json.tool
echo ""
echo "---"
echo ""

# Filter by Priority
echo "Test 9: Filter Tasks by Priority (HIGH)"
echo "GET /api/tasks?priority=HIGH"
echo ""
curl -s -X GET "http://localhost:5000/api/tasks?priority=HIGH" \
  -H "Authorization: Bearer $TOKEN" \
  | python3 -m json.tool
echo ""
echo "---"
echo ""

# Get Tasks Assigned to Me
echo "Test 10: Get My Assigned Tasks"
echo "GET /api/tasks?assignedToMe=true"
echo ""
curl -s -X GET "http://localhost:5000/api/tasks?assignedToMe=true" \
  -H "Authorization: Bearer $TOKEN" \
  | python3 -m json.tool
echo ""
echo "---"
echo ""

# Update Task
echo "Test 11: Update Task Status"
echo "PUT /api/tasks/$TASK1_ID"
echo ""
curl -s -X PUT "http://localhost:5000/api/tasks/$TASK1_ID" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"status":"IN_PROGRESS","priority":"URGENT"}' \
  | python3 -m json.tool
echo ""
echo "---"
echo ""

# Get Task by ID
echo "Test 12: Get Task by ID"
echo "GET /api/tasks/$TASK1_ID"
echo ""
curl -s -X GET "http://localhost:5000/api/tasks/$TASK1_ID" \
  -H "Authorization: Bearer $TOKEN" \
  | python3 -m json.tool
echo ""
echo "---"
echo ""

# Complete a task
echo "Test 13: Mark Task as Completed"
echo "PUT /api/tasks/$TASK2_ID"
echo ""
curl -s -X PUT "http://localhost:5000/api/tasks/$TASK2_ID" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"status":"COMPLETED"}' \
  | python3 -m json.tool
echo ""
echo "---"
echo ""

# Filter by Status
echo "Test 14: Filter Tasks by Status (COMPLETED)"
echo "GET /api/tasks?status=COMPLETED"
echo ""
curl -s -X GET "http://localhost:5000/api/tasks?status=COMPLETED" \
  -H "Authorization: Bearer $TOKEN" \
  | python3 -m json.tool
echo ""
echo "---"
echo ""

echo "========================================="
echo "  All Tests Complete!"
echo "========================================="
echo ""
echo "📝 Summary:"
echo "  - Project ID: $PROJECT_ID"
echo "  - Task 1 ID: $TASK1_ID (Status: IN_PROGRESS)"
echo "  - Task 2 ID: $TASK2_ID (Status: COMPLETED)"
echo ""
echo "🔗 Your Token:"
echo "$TOKEN"
