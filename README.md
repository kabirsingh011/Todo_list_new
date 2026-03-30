# Todo List CRUD API - Spring Boot

A production-ready RESTful CRUD API for managing todos built with Spring Boot 3.1.5, Spring Data JPA, and H2 Database.

## 🚀 Quick Start

### Prerequisites
- Java 17+
- Maven 3.6+

### Run the Application

Option 1: script (recommended)
```bash
# Navigate to project directory
cd Todo_list_new

# Run with script (build + run)
chmod +x ./run-local.sh
./run-local.sh
```

Option 2: Maven commands
```bash
# Navigate to project directory
cd Todo_list_new

# Build the project
mvn clean package

# Run the application
mvn spring-boot:run
```

The API will be available at `http://localhost:8080`

## 📋 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/todos` | Get all todos |
| GET | `/api/todos/{id}` | Get specific todo |
| POST | `/api/todos` | Create new todo |
| PUT | `/api/todos/{id}` | Update todo |
| DELETE | `/api/todos/{id}` | Delete todo |

## 📦 Request/Response Schema

### Todo Schema
```json
{
  "id": 1,
  "title": "string (required)",
  "description": "string (optional)",
  "status": "boolean (default: false)"
}
```

### Example: Create Todo
```bash
curl -X POST http://localhost:8080/api/todos \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Learn Spring Boot",
    "description": "Complete tutorial and build projects",
    "status": false
  }'
```

## 🏗️ Project Structure

```
src/main/java/com/todoapp/
├── TodoListApplication.java           # Main entry point
├── controller/TodoController.java      # REST endpoints
├── service/TodoService.java            # Business logic
├── repository/TodoRepository.java      # Data access
├── entity/Todo.java                    # Entity class
├── dto/TodoDTO.java                    # Data transfer object
└── exception/GlobalExceptionHandler.java
```

## 🗄️ Database

- **Type:** H2 (Embedded)
- **Console:** `http://localhost:8080/h2-console`
- **Credentials:** User: `sa`, Password: (empty)

## 📝 Full Documentation

See [API_DOCUMENTATION.md](API_DOCUMENTATION.md) for:
- Detailed API endpoints
- Request/response examples
- Testing with cURL and Postman
- Validation rules
- Error handling
- Configuration options

## 🐳 Docker Deployment

### Build and run with Docker:

```bash
# Build image
docker build -t todo-api .

# Run container
docker run -p 8080:8080 todo-api
```

### Or use Docker Compose:

```bash
docker-compose up
```

### Useful helper script for local use

```bash
chmod +x ./run-local.sh ./test-local.sh
./run-local.sh
```

## 🌐 Quick frontend demo

Open `frontend.html` in your browser when API is running on `http://localhost:8080`.

```bash
# example on macOS/Linux
open frontend.html
# or
python3 -m http.server 8081
# then open http://localhost:8081/frontend.html
```

## 🧪 Testing

Run the provided test script:

```bash
chmod +x test-api.sh
./test-api.sh
```

## ✨ Features

- ✅ Full CRUD operations
- ✅ Input validation with error messages
- ✅ Global exception handling
- ✅ CORS enabled
- ✅ H2 database included
- ✅ Lombok for clean code
- ✅ Request/Response DTOs
- ✅ Proper HTTP status codes
- ✅ Docker support

## 📦 Technology Stack

- **Spring Boot:** 3.1.5
- **Java:** 17
- **Database:** H2
- **Build Tool:** Maven
- **ORM:** JPA/Hibernate
- **Validation:** Jakarta Validation

## 🔧 Dependencies

All dependencies are defined in `pom.xml`:
- spring-boot-starter-web
- spring-boot-starter-data-jpa
- h2
- lombok
- spring-boot-starter-validation

## 💡 Future Enhancements

- [ ] JWT Authentication
- [ ] Pagination & Sorting
- [ ] Search functionality
- [ ] Category support
- [ ] Due dates
- [ ] Priority levels
- [ ] Unit & Integration tests
- [ ] Swagger/OpenAPI documentation

## 📄 License

Open source for educational purposes.