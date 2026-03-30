#!/bin/bash

# Todo List API - Sample cURL Requests
# Base URL: http://localhost:8080

# Color output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== Todo List CRUD API - Sample Requests ===${NC}\n"

# 1. Create a Todo
echo -e "${GREEN}1. Creating a new todo...${NC}"
RESPONSE=$(curl -s -X POST http://localhost:8080/api/todos \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Learn Spring Boot",
    "description": "Complete the Spring Boot tutorial and build projects",
    "status": false
  }')
echo $RESPONSE | jq .
TODO_ID=$(echo $RESPONSE | jq -r '.id')
echo "Created todo with ID: $TODO_ID\n"

# 2. Create another Todo
echo -e "${GREEN}2. Creating another todo...${NC}"
curl -s -X POST http://localhost:8080/api/todos \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Buy groceries",
    "description": "Milk, bread, eggs, butter",
    "status": false
  }' | jq .
echo ""

# 3. Get all todos
echo -e "${GREEN}3. Getting all todos...${NC}"
curl -s -X GET http://localhost:8080/api/todos | jq .
echo ""

# 4. Get specific todo by ID
echo -e "${GREEN}4. Getting todo by ID ($TODO_ID)...${NC}"
curl -s -X GET http://localhost:8080/api/todos/$TODO_ID | jq .
echo ""

# 5. Update a todo
echo -e "${GREEN}5. Updating todo (ID: $TODO_ID)...${NC}"
curl -s -X PUT http://localhost:8080/api/todos/$TODO_ID \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Master Spring Boot",
    "description": "Complete advanced Spring Boot courses and build enterprise applications",
    "status": true
  }' | jq .
echo ""

# 6. Delete a todo
echo -e "${GREEN}6. Deleting a todo...${NC}"
curl -s -X DELETE http://localhost:8080/api/todos/2 -w "\\nStatus: %{http_code}\\n"
echo ""

# 7. Error handling - Get non-existent todo
echo -e "${GREEN}7. Testing error handling (non-existent todo)...${NC}"
curl -s -X GET http://localhost:8080/api/todos/9999 | jq .
echo ""

# 8. Error handling - Create todo with invalid data
echo -e "${GREEN}8. Testing validation error (blank title)...${NC}"
curl -s -X POST http://localhost:8080/api/todos \
  -H "Content-Type: application/json" \
  -d '{
    "title": "",
    "description": "This should fail",
    "status": false
  }' | jq .
echo ""

echo -e "${BLUE}=== All tests completed ===${NC}"
