#!/bin/bash

BASE_URL="http://localhost:5000"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}=====================================${NC}"
echo -e "${BLUE}  Testing Authentication APIs${NC}"
echo -e "${BLUE}=====================================${NC}"
echo ""

# Test 1: Register a new user
echo -e "${GREEN}Test 1: Register New User${NC}"
echo "POST /api/auth/register"
echo ""

REGISTER_RESPONSE=$(curl -s -X POST "${BASE_URL}/api/auth/register" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "alice@example.com",
    "password": "alice123",
    "name": "Alice Smith"
  }')

echo "$REGISTER_RESPONSE" | python3 -m json.tool
echo ""

# Extract token from register response
TOKEN=$(echo "$REGISTER_RESPONSE" | python3 -c "import sys, json; print(json.load(sys.stdin)['data']['token'])" 2>/dev/null)

if [ -z "$TOKEN" ]; then
  echo -e "${RED}❌ Registration failed or token not found${NC}"
  exit 1
fi

echo -e "${GREEN}✅ User registered successfully!${NC}"
echo "Token: ${TOKEN:0:50}..."
echo ""
echo "---"
echo ""

# Test 2: Login with the registered user
echo -e "${GREEN}Test 2: Login${NC}"
echo "POST /api/auth/login"
echo ""

LOGIN_RESPONSE=$(curl -s -X POST "${BASE_URL}/api/auth/login" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "alice@example.com",
    "password": "alice123"
  }')

echo "$LOGIN_RESPONSE" | python3 -m json.tool
echo ""

# Extract token from login response
LOGIN_TOKEN=$(echo "$LOGIN_RESPONSE" | python3 -c "import sys, json; print(json.load(sys.stdin)['data']['token'])" 2>/dev/null)

if [ -z "$LOGIN_TOKEN" ]; then
  echo -e "${RED}❌ Login failed${NC}"
  exit 1
fi

echo -e "${GREEN}✅ Login successful!${NC}"
echo ""
echo "---"
echo ""

# Test 3: Get Profile with JWT token
echo -e "${GREEN}Test 3: Get Profile (Protected Route)${NC}"
echo "GET /api/auth/profile"
echo "Authorization: Bearer [token]"
echo ""

PROFILE_RESPONSE=$(curl -s -X GET "${BASE_URL}/api/auth/profile" \
  -H "Authorization: Bearer ${LOGIN_TOKEN}")

echo "$PROFILE_RESPONSE" | python3 -m json.tool
echo ""

if echo "$PROFILE_RESPONSE" | grep -q '"success":true'; then
  echo -e "${GREEN}✅ Profile retrieved successfully!${NC}"
else
  echo -e "${RED}❌ Failed to get profile${NC}"
fi

echo ""
echo "---"
echo ""

# Test 4: Test with invalid password
echo -e "${GREEN}Test 4: Login with Invalid Password${NC}"
echo "POST /api/auth/login (wrong password)"
echo ""

INVALID_LOGIN=$(curl -s -X POST "${BASE_URL}/api/auth/login" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "alice@example.com",
    "password": "wrongpassword"
  }')

echo "$INVALID_LOGIN" | python3 -m json.tool
echo ""

if echo "$INVALID_LOGIN" | grep -q '"success":false'; then
  echo -e "${GREEN}✅ Correctly rejected invalid password!${NC}"
else
  echo -e "${RED}❌ Should have rejected invalid password${NC}"
fi

echo ""
echo "---"
echo ""

# Test 5: Test accessing protected route without token
echo -e "${GREEN}Test 5: Access Protected Route Without Token${NC}"
echo "GET /api/auth/profile (no token)"
echo ""

NO_TOKEN=$(curl -s -X GET "${BASE_URL}/api/auth/profile")

echo "$NO_TOKEN" | python3 -m json.tool
echo ""

if echo "$NO_TOKEN" | grep -q '"success":false'; then
  echo -e "${GREEN}✅ Correctly rejected request without token!${NC}"
else
  echo -e "${RED}❌ Should have rejected request without token${NC}"
fi

echo ""
echo "---"
echo ""

# Test 6: Register duplicate email
echo -e "${GREEN}Test 6: Register Duplicate Email${NC}"
echo "POST /api/auth/register (duplicate email)"
echo ""

DUPLICATE=$(curl -s -X POST "${BASE_URL}/api/auth/register" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "alice@example.com",
    "password": "newpassword",
    "name": "Alice Clone"
  }')

echo "$DUPLICATE" | python3 -m json.tool
echo ""

if echo "$DUPLICATE" | grep -q 'already exists'; then
  echo -e "${GREEN}✅ Correctly rejected duplicate email!${NC}"
else
  echo -e "${RED}❌ Should have rejected duplicate email${NC}"
fi

echo ""
echo -e "${BLUE}=====================================${NC}"
echo -e "${BLUE}  All Authentication Tests Complete!${NC}"
echo -e "${BLUE}=====================================${NC}"
echo ""
echo "Your JWT Token for further testing:"
echo "$LOGIN_TOKEN"
echo ""
echo "Save this token to test projects and tasks:"
echo "export TOKEN=\"$LOGIN_TOKEN\""
