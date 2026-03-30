# Configuration Guide

## Default Configuration (H2 Database)

The application comes with H2 database pre-configured. No additional setup required!

Start the app:
```bash
mvn spring-boot:run
```

Access H2 Console: `http://localhost:8080/h2-console`

---

## Alternative: MySQL Database

### Prerequisites
- MySQL Server 5.7+
- MySQL running on localhost:3306

### Setup MySQL

1. **Create database and user:**
```sql
CREATE DATABASE tododb;
CREATE USER 'todouser'@'localhost' IDENTIFIED BY 'password123';
GRANT ALL PRIVILEGES ON tododb.* TO 'todouser'@'localhost';
FLUSH PRIVILEGES;
```

2. **Add MySQL dependency to pom.xml:**
```xml
<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-j</artifactId>
    <scope>runtime</scope>
</dependency>
```

3. **Run with MySQL profile:**
```bash
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=mysql"
```

---

## Alternative: PostgreSQL Database

### Prerequisites
- PostgreSQL 10+

### Setup PostgreSQL

1. **Create database:**
```sql
CREATE DATABASE tododb;
CREATE USER todouser WITH PASSWORD 'password123';
GRANT ALL PRIVILEGES ON DATABASE tododb TO todouser;
```

2. **Create application-postgres.properties:**
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/tododb
spring.datasource.username=todouser
spring.datasource.password=password123
spring.jpa.database-platform=org.hibernate.dialect.PostgreSQLDialect
spring.jpa.hibernate.ddl-auto=update
```

3. **Add PostgreSQL dependency to pom.xml:**
```xml
<dependency>
    <groupId>org.postgresql</groupId>
    <artifactId>postgresql</artifactId>
    <scope>runtime</scope>
</dependency>
```

4. **Run with PostgreSQL profile:**
```bash
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=postgres"
```

---

## Environment Variables

Override configuration using environment variables:

```bash
export SPRING_DATASOURCE_URL=jdbc:mysql://localhost:3306/tododb
export SPRING_DATASOURCE_USERNAME=todouser
export SPRING_DATASOURCE_PASSWORD=password123
export SERVER_PORT=9090

mvn spring-boot:run
```

---

## Docker Deployment

### Build Docker Image
```bash
mvn clean package
docker build -t todo-api:latest .
```

### Run with H2
```bash
docker run -p 8080:8080 todo-api:latest
```

### Run with MySQL using Docker Compose
```bash
docker-compose up
```

---

## Port Configuration

Default port is `8080`. To change:

**In application.properties:**
```properties
server.port=9090
```

**Or via command line:**
```bash
mvn spring-boot:run -Dspring-boot.run.arguments="--server.port=9090"
```

**Or via environment variable:**
```bash
export SERVER_PORT=9090
mvn spring-boot:run
```

---

## Logging Configuration

Create `src/main/resources/logback.xml`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<configuration>
    <appender name="CONSOLE" class="ch.qos.logback.core.ConsoleAppender">
        <encoder>
            <pattern>%d{HH:mm:ss.SSS} [%thread] %-5level %logger{36} - %msg%n</pattern>
        </encoder>
    </appender>

    <root level="INFO">
        <appender-ref ref="CONSOLE" />
    </root>

    <logger name="com.todoapp" level="DEBUG"/>
</configuration>
```

---

## Development Mode

Enable detailed SQL logging:

**In application.properties:**
```properties
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
logging.level.org.hibernate.SQL=DEBUG
logging.level.org.hibernate.type.descriptor.sql.BasicBinder=TRACE
```

---

## Production Configuration

Create `src/main/resources/application-prod.properties`:

```properties
# Change to MySQL or PostgreSQL
spring.datasource.url=jdbc:mysql://prod-db-server:3306/tododb
spring.datasource.username=${DB_USERNAME}
spring.datasource.password=${DB_PASSWORD}

# Disable console
spring.h2.console.enabled=false

# Hibernate settings
spring.jpa.hibernate.ddl-auto=validate
spring.jpa.show-sql=false

# Connection pooling
spring.datasource.hikari.maximum-pool-size=20
spring.datasource.hikari.minimum-idle=5

# Logging
logging.level.root=WARN
logging.level.com.todoapp=INFO
```

Run:
```bash
export SPRING_PROFILES_ACTIVE=prod
mvn spring-boot:run
```

---

## Troubleshooting

### Application fails to start
- Check Java version: `java -version` (should be 17+)
- Check Maven: `mvn -version`
- Check port availability: `lsof -i :8080`

### Database connection error
- Verify database server is running
- Check connection string in application properties
- Verify credentials are correct

### Build fails
```bash
mvn clean
mvn install
```

### Clear cache
```bash
rm -rf ~/.m2/repository
mvn clean install
```

---

## Quick Start Commands

```bash
# Clone and setup
cd Todo_list_new
mvn clean install

# Run with H2 (default)
mvn spring-boot:run

# Run with MySQL
mvn spring-boot:run -Dspring-boot.run.arguments="--spring.profiles.active=mysql"

# Run on different port
mvn spring-boot:run -Dspring-boot.run.arguments="--server.port=9090"

# Run Docker container
docker-compose up

# Run tests
mvn test

# Create WAR for deployment
mvn clean package -DskipTests
```
