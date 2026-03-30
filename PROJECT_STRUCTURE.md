# Project Structure & Files Guide

## 📁 Complete Project Structure

```
Todo_list_new/
│
├── 📄 README.md                      # Project overview & features
├── 📄 QUICK_START.md                 # 5-minute quick start guide
├── 📄 API_DOCUMENTATION.md           # Detailed API endpoint documentation
├── 📄 CONFIGURATION_GUIDE.md         # Setup & configuration for different databases
├── 📄 DATABASE_SCHEMA.md             # Database schema & SQL queries
├── 📄 DEVELOPER_GUIDE.md             # Developer quick reference
│
├── 📄 pom.xml                        # Maven dependencies & build configuration
├── 📄 Dockerfile                     # Docker image configuration
├── 📄 docker-compose.yml             # Docker Compose for multi-container setup
│
├── 📄 .gitignore                     # Git ignore rules
├── 📄 .gitattributes                 # Git line ending rules
│
├── 📄 postman-collection.json        # Postman API collection for testing
├── 📄 test-api.sh                    # Shell script with API test examples
│
├── 📁 src/
│   ├── 📁 main/
│   │   ├── 📁 java/com/todoapp/
│   │   │   ├── 📄 TodoListApplication.java          # Main Spring Boot app entry point
│   │   │   │
│   │   │   ├── 📁 controller/
│   │   │   │   └── 📄 TodoController.java           # REST API endpoints
│   │   │   │                                         # - GET /api/todos
│   │   │   │                                         # - GET /api/todos/{id}
│   │   │   │                                         # - POST /api/todos
│   │   │   │                                         # - PUT /api/todos/{id}
│   │   │   │                                         # - DELETE /api/todos/{id}
│   │   │   │
│   │   │   ├── 📁 service/
│   │   │   │   └── 📄 TodoService.java              # Business logic layer
│   │   │   │                                         # - getAllTodos()
│   │   │   │                                         # - getTodoById()
│   │   │   │                                         # - createTodo()
│   │   │   │                                         # - updateTodo()
│   │   │   │                                         # - deleteTodo()
│   │   │   │
│   │   │   ├── 📁 repository/
│   │   │   │   └── 📄 TodoRepository.java           # Database access layer
│   │   │   │                                         # JpaRepository for CRUD
│   │   │   │
│   │   │   ├── 📁 entity/
│   │   │   │   └── 📄 Todo.java                     # JPA entity class
│   │   │   │                                         # @Entity annotation
│   │   │   │                                         # Fields: id, title, description, status
│   │   │   │
│   │   │   ├── 📁 dto/
│   │   │   │   └── 📄 TodoDTO.java                  # Data Transfer Object
│   │   │   │                                         # Used for request/response
│   │   │   │                                         # Includes validation annotations
│   │   │   │
│   │   │   └── 📁 exception/
│   │   │       └── 📄 GlobalExceptionHandler.java   # Global exception handling
│   │   │                                             # @RestControllerAdvice
│   │   │                                             # Handles validation & runtime errors
│   │   │
│   │   └── 📁 resources/
│   │       ├── 📄 application.properties             # Default config (H2 database)
│   │       └── 📄 application-mysql.properties       # MySQL config profile
│   │
│   └── 📁 test/
│       └── 📁 java/com/todoapp/
│           └── 📁 controller/
│               └── 📄 TodoControllerTest.java        # Integration tests
│
└── 📄  .git/                         # Git repository
```

---

## 📖 Documentation Files Explained

### **QUICK_START.md** (Start here!)
- ⚡ 5-minute setup guide
- 3 ways to run the API
- Copy-paste curl commands to test
- Troubleshooting quick tips

### **README.md** (Overview)
- Project description
- Tech stack
- Quick links to all documentation
- Setup instructions

### **API_DOCUMENTATION.md** (Complete API Reference)
- All endpoint details with examples
- Request/Response schemas
- Error handling examples
- Database console access
- Validation rules
- Future enhancements

### **CONFIGURATION_GUIDE.md** (Setup Options)
- H2 database (default) configuration
- MySQL alternative setup
- PostgreSQL alternative setup
- Environment variables
- Docker deployment
- Production configuration
- Troubleshooting guide

### **DATABASE_SCHEMA.md** (Data Structure)
- Database schema definition
- SQL CREATE TABLE statements
- Column definitions table
- Sample data
- Performance optimization tips
- SQL query examples
- Future schema extensions

### **DEVELOPER_GUIDE.md** (For Developers)
- File organization summary
- Common development tasks
- API endpoints quick reference
- Development workflow
- Debugging tips
- Common errors & solutions
- Useful commands

---

## 🔧 Configuration Files Explained

### **pom.xml**
Maven project configuration:
- Project metadata (groupId, artifactId, version)
- Spring Boot version (3.1.5)
- Dependencies (Spring Web, Data JPA, H2, Lombok)
- Build plugins
- Java version (17)

### **application.properties**
Default Spring Boot configuration:
- Server port: 8080
- H2 database connection
- JPA/Hibernate settings
- H2 console enabled (http://localhost:8080/h2-console)

### **application-mysql.properties**
Alternative MySQL configuration:
- MySQL connection URL
- MySQL driver
- Username & password
- Hibernate MySQL dialect

---

## 🐳 Containerization Files

### **Dockerfile**
Builds Docker image with:
- Maven build stage (compiles Java)
- Runtime stage (Java 17 Alpine)
- Exposes port 8080
- Runs application

### **docker-compose.yml**
Multi-container orchestration:
- Todo API service
- Optional MySQL service (commented)
- Volume management
- Port mapping

---

## 🧪 Testing Files

### **test-api.sh**
Bash script with CRUD examples:
- Create todos (POST)
- Get all todos (GET)
- Get specific todo (GET)
- Update todo (PUT)
- Delete todo (DELETE)
- Error testing

Run: `bash test-api.sh`

### **postman-collection.json**
Postman collection with:
- 6 pre-configured requests
- All CRUD operations
- Error testing cases
- Import into Postman app

---

## ☕ Java Source Code Structure

### **TodoListApplication.java** (Entry Point)
```java
@SpringBootApplication
public class TodoListApplication {
    public static void main(String[] args) {
        SpringApplication.run(TodoListApplication.class, args);
    }
}
```

### **Todo.java** (Entity)
```java
@Entity
@Table(name = "todos")
public class Todo {
    id, title, description, status
}
```

### **TodoDTO.java** (Data Transfer)
```java
public class TodoDTO {
    id, title, description, status (with @NotBlank validation)
}
```

### **TodoRepository.java** (Database)
```java
@Repository
public interface TodoRepository extends JpaRepository<Todo, Integer>
```

### **TodoService.java** (Business Logic)
```java
@Service
public class TodoService {
    getAllTodos(), getTodoById(), createTodo(), updateTodo(), deleteTodo()
}
```

### **TodoController.java** (REST API)
```java
@RestController
@RequestMapping("/api/todos")
@GetMapping, @PostMapping, @PutMapping, @DeleteMapping
```

### **GlobalExceptionHandler.java** (Error Handling)
```java
@RestControllerAdvice
- RuntimeException handler
- Validation exception handler
- Generic exception handler
```

---

## 🚀 How to Use Each File

### **To Get Started**
1. Read: `QUICK_START.md` (faster!)
2. Or read: `README.md`

### **To Run the API**
1. Run: `mvn spring-boot:run`
2. Or: `docker-compose up`
3. Or: `docker run -p 8080:8080 todo-api`

### **To Test the API**
1. Use: `test-api.sh` (shell)
2. Or: Import `postman-collection.json` into Postman
3. Or: Use curl commands from `API_DOCUMENTATION.md`

### **To Understand the Code**
1. Read: `src/main/java/com/todoapp/` (all .java files)
2. Reference: `DATABASE_SCHEMA.md` (data structure)
3. Reference: `API_DOCUMENTATION.md` (endpoint behavior)

### **To Deploy**
1. Use: `Dockerfile` (single container)
2. Or: `docker-compose.yml` (full stack)
3. Reference: `CONFIGURATION_GUIDE.md` (production settings)

### **To Configure Differently**
1. Read: `CONFIGURATION_GUIDE.md`
2. Edit: `src/main/resources/application.properties`
3. Or: `src/main/resources/application-mysql.properties`

### **To Debug Issues**
1. Check: `DEVELOPER_GUIDE.md` (common errors)
2. Or: `CONFIGURATION_GUIDE.md` (troubleshooting)
3. Check: Application logs

---

## 🔄 Data Flow

```
HTTP Request
    ↓
TodoController (REST API layer)
    ↓
TodoService (Business logic)
    ↓
TodoRepository (Database query)
    ↓
H2/MySQL Database
    ↓
Response JSON
```

---

## 📊 Technology Stack

| Component | Technology | Version |
|-----------|-----------|---------|
| Framework | Spring Boot | 3.1.5 |
| Language | Java | 17 |
| Build | Maven | 3.6+ |
| Database | H2 / MySQL / PostgreSQL | Latest |
| ORM | JPA / Hibernate | 6.x |
| Containerization | Docker | Latest |
| Testing | JUnit 5 / Mockito | Latest |

---

## ✨ File Purpose Summary

| File | Purpose | Edit? |
|------|---------|-------|
| README.md | Overview | 📖 Read |
| pom.xml | Dependencies | ✏️ Add Dependencies |
| TodoListApplication.java | Entry point | 🔒 Don't Edit |
| TodoController.java | REST endpoints | ✏️ Add endpoints |
| TodoService.java | Business logic | ✏️ Add logic |
| TodoRepository.java | DB queries | ✏️ Add queries |
| Todo.java | Entity | ✏️ Add fields |
| TodoDTO.java | Data transfer | ✏️ Add validation |
| Dockerfile | Docker image | ✏️ Customize |
| application.properties | Configuration | ✏️ Configure |

---

## 🎯 Next Steps

1. **Quick Start**: Read `QUICK_START.md`
2. **Run API**: `mvn spring-boot:run`
3. **Test**: Use `test-api.sh` or Postman
4. **Learn**: Read `API_DOCUMENTATION.md`
5. **Develop**: Modify Java files in `src/`
6. **Deploy**: Use Docker and `docker-compose.yml`

---

## 📞 File Reference Guide

Need to...
- **Get started fast?** → `QUICK_START.md`
- **Understand APIs?** → `API_DOCUMENTATION.md`
- **Set up database?** → `DATABASE_GUIDE.md`
- **Configure app?** → `CONFIGURATION_GUIDE.md`
- **Understand code?** → `DEVELOPER_GUIDE.md`
- **Add endpoints?** → `src/.../TodoController.java`
- **Change business logic?** → `src/.../TodoService.java`
- **Deploy?** → `Dockerfile` or `docker-compose.yml`

Happy coding! 🚀
