# Todo List CRUD API - Spring Boot

A complete RESTful CRUD API for managing todos built with Spring Boot 3.1.5, Spring Data JPA, and H2 Database.

## Features

- ✅ Create, Read, Update, Delete (CRUD) operations
- ✅ Input validation with error messages
- ✅ Global exception handling
- ✅ RESTful API design
- ✅ H2 embedded database
- ✅ CORS enabled for frontend integration
- ✅ Lombok for reduced boilerplate
- ✅ Request/Response DTOs

## Project Structure

```
src/main/java/com/todoapp/
├── TodoListApplication.java      # Main Spring Boot application
├── controller/
│   └── TodoController.java        # REST API endpoints
├── service/
│   └── TodoService.java           # Business logic
├── repository/
│   └── TodoRepository.java        # Database access layer
├── entity/
│   └── Todo.java                  # Entity class
├── dto/
│   └── TodoDTO.java               # Data Transfer Object
└── exception/
    └── GlobalExceptionHandler.java # Exception handling

src/main/resources/
└── application.properties         # Application configuration
```

## Database Schema

```sql
CREATE TABLE todos (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status BOOLEAN NOT NULL DEFAULT FALSE
);
```

## API Endpoints

### 1. Get All Todos
```
GET /api/todos
```
**Response:**
```json
[
  {
    "id": 1,
    "title": "Learn Spring Boot",
    "description": "Complete Spring Boot tutorial",
    "status": false
  }
]
```

### 2. Get Todo by ID
```
GET /api/todos/{id}
```
**Response:**
```json
{
  "id": 1,
  "title": "Learn Spring Boot",
  "description": "Complete Spring Boot tutorial",
  "status": false
}
```

### 3. Create Todo
```
POST /api/todos
Content-Type: application/json

{
  "title": "Learn Spring Boot",
  "description": "Complete Spring Boot tutorial",
  "status": false
}
```
**Response:** (201 Created)
```json
{
  "id": 1,
  "title": "Learn Spring Boot",
  "description": "Complete Spring Boot tutorial",
  "status": false
}
```

### 4. Update Todo
```
PUT /api/todos/{id}
Content-Type: application/json

{
  "title": "Advanced Spring Boot",
  "description": "Complete advanced Spring Boot course",
  "status": true
}
```
**Response:** (200 OK)
```json
{
  "id": 1,
  "title": "Advanced Spring Boot",
  "description": "Complete advanced Spring Boot course",
  "status": true
}
```

### 5. Delete Todo
```
DELETE /api/todos/{id}
```
**Response:** (204 No Content)

## Installation & Setup

### Prerequisites
- Java 17 or higher
- Maven 3.6+

### Build & Run (convenience script)

1. **Clone or navigate to the project directory:**
```bash
cd Todo_list_new
```

2. **Make script executable and run it:**
```bash
chmod +x ./run-local.sh
./run-local.sh
```

3. **Alternative manual Maven workflow:**
```bash
mvn clean package
mvn spring-boot:run
```

4. **The API will be available at:**
```
http://localhost:8080
```

## Testing APIs

### Using cURL

**Create a Todo:**
```bash
curl -X POST http://localhost:8080/api/todos \
  -H "Content-Type: application/json" \
  -d '{"title":"Buy groceries","description":"Milk, bread, eggs","status":false}'
```

**Get All Todos:**
```bash
curl http://localhost:8080/api/todos
```

**Get Todo by ID:**
```bash
curl http://localhost:8080/api/todos/1
```

**Update Todo:**
```bash
curl -X PUT http://localhost:8080/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{"title":"Buy groceries","description":"Milk, bread, eggs, butter","status":true}'
```

**Delete Todo:**
```bash
curl -X DELETE http://localhost:8080/api/todos/1
```

### Using Postman

1. Import the endpoints listed above into Postman
2. Set the request method (GET, POST, PUT, DELETE)
3. Set URL to `http://localhost:8080/api/todos`
4. For POST/PUT requests, set `Content-Type: application/json` header
5. Send the request

## Database Console

Access H2 Console for database inspection:
```
http://localhost:8080/h2-console
```

**Login credentials:**
- Driver Class: `org.h2.Driver`
- JDBC URL: `jdbc:h2:mem:tododb`
- User Name: `sa`
- Password: (leave blank)

## Validation

- **Title:** Required, cannot be blank
- **Description:** Optional
- **Status:** Optional, defaults to `false`

### Error Response Example

```json
{
  "timestamp": "2024-03-30T10:30:00",
  "status": 400,
  "message": "Validation failed",
  "errors": {
    "title": "Title cannot be blank"
  }
}
```

## Dependencies

- **Spring Boot Starter Web:** REST API support
- **Spring Boot Starter Data JPA:** ORM and database operations
- **H2 Database:** Embedded database
- **Lombok:** Boilerplate code reduction
- **Spring Boot Starter Validation:** Input validation

## Configuration

Edit `src/main/resources/application.properties` to customize:

```properties
# Change server port
server.port=8080

# Change database URL
spring.datasource.url=jdbc:h2:mem:tododb

# Enable SQL display
spring.jpa.show-sql=true
```

## Future Enhancements

- Add authentication & authorization (JWT)
- Implement pagination & sorting
- Add search functionality
- Implement soft delete
- Add audit fields (created_at, updated_at)
- Add unit and integration tests

## Optional User Interface Demo

A simple browser-based demo is now included in `frontend.html`:
- create todo
- list todos
- toggle status
- delete todo

Start the API, then open `frontend.html` in browser or run:

```bash
python3 -m http.server 8081
# browse http://localhost:8081/frontend.html
```
- Add API documentation with Swagger/SpringDoc OpenAPI

## License

This project is open source and available for educational purposes.
