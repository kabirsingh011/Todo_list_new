# Developer Quick Reference

## File Organization

```
Todo_list_new/
├── pom.xml                              # Maven configuration
├── Dockerfile                           # Docker configuration
├── docker-compose.yml                   # Docker Compose
├── README.md                            # Project overview
├── API_DOCUMENTATION.md                 # Detailed API docs
├── CONFIGURATION_GUIDE.md              # Setup configurations
├── test-api.sh                         # API test script
│
├── src/main/java/com/todoapp/
│   ├── TodoListApplication.java         # Main application entry
│   ├── controller/
│   │   └── TodoController.java          # REST endpoints
│   ├── service/
│   │   └── TodoService.java             # Business logic
│   ├── repository/
│   │   └── TodoRepository.java          # Database access
│   ├── entity/
│   │   └── Todo.java                    # JPA Entity
│   ├── dto/
│   │   └── TodoDTO.java                 # Data Transfer Object
│   └── exception/
│       └── GlobalExceptionHandler.java  # Exception handling
│
├── src/main/resources/
│   ├── application.properties           # H2 config (default)
│   └── application-mysql.properties     # MySQL config
│
└── src/test/java/com/todoapp/
    └── controller/
        └── TodoControllerTest.java      # Integration tests
```

## Common Tasks

### Build Project
```bash
mvn clean package
```

### Run Application
```bash
# Default (H2)
mvn spring-boot:run

# With MySQL
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=mysql"
```

### Test API
```bash
chmod +x test-api.sh
./test-api.sh
```

### Run Unit Tests
```bash
mvn test
```

### Build Docker Image
```bash
docker build -t todo-api .
```

### Run with Docker
```bash
docker run -p 8080:8080 todo-api
```

## API Endpoints Quick Reference

| Operation | Method | URL | Status |
|-----------|--------|-----|--------|
| List all | GET | `/api/todos` | 200 |
| Get one | GET | `/api/todos/{id}` | 200 |
| Create | POST | `/api/todos` | 201 |
| Update | PUT | `/api/todos/{id}` | 200 |
| Delete | DELETE | `/api/todos/{id}` | 204 |

## Development Workflow

1. **Make changes** to Java files
2. **Rebuild** `mvn clean build`
3. **Run** `mvn spring-boot:run`
4. **Test** with cURL or Postman
5. **Check logs** for errors

## Debugging

### Enable SQL Logging
Edit `src/main/resources/application.properties`:
```properties
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
```

### Check Database
- H2 Console: `http://localhost:8080/h2-console`
- Query: `SELECT * FROM TODOS;`

### View Logs
```bash
mvn spring-boot:run | grep -i error
```

## Entity Fields

| Field | Type | Constraints |
|-------|------|-------------|
| id | Integer | Auto-generated |
| title | String | Required, not blank |
| description | String | Optional |
| status | Boolean | Default: false |

## Common Errors & Solutions

### Port already in use
```bash
# Kill process on port 8080
lsof -ti:8080 | xargs kill -9

# Or use different port
mvn spring-boot:run -Dspring-boot.run.arguments="--server.port=9090"
```

### Maven build fails
```bash
# Clear cache
mvn clean
mvn install
```

### Database connection error
```bash
# Check if MySQL/PostgreSQL is running
# Update application.properties with correct credentials
```

### Test failures
```bash
# Skip tests during build
mvn clean package -DskipTests

# Run only specific test
mvn test -Dtest=TodoControllerTest
```

## Adding New Features

### Add new endpoint:
1. Create method in `TodoService`
2. Add endpoint in `TodoController`
3. Test with cURL: `curl http://localhost:8080/api/todos`

### Add database field:
1. Add field to `Todo.java` entity
2. Add field to `TodoDTO.java` dto
3. Update `TodoService` converter methods
4. Database will auto-migrate (with `ddl-auto=update`)

### Add validation:
Use Jakarta Validation annotations in `TodoDTO`:
```java
@NotBlank(message = "...")
@Min(value = 1)
@Max(value = 100)
private String fieldName;
```

## Useful Commands

```bash
# Full clean build
mvn clean install

# Build without tests
mvn clean package -DskipTests

# Run specific test
mvn test -Dtest=TodoControllerTest#testCreateTodo

# Check dependency tree
mvn dependency:tree

# Format code
mvn spotless:apply

# Generate documentation
mvn javadoc:javadoc

# Deploy to production
docker build -t todo-api:prod .
docker run -d -p 8080:8080 todo-api:prod
```

## Resources

- Spring Boot Docs: https://spring.io/projects/spring-boot
- Spring Data JPA: https://spring.io/projects/spring-data-jpa
- H2 Database: https://www.h2database.com
- Maven: https://maven.apache.org

## Support

For issues or questions:
1. Check API_DOCUMENTATION.md
2. Review CONFIGURATION_GUIDE.md
3. Check application logs
4. Review test-api.sh examples
