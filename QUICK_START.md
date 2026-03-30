# Quick Start Guide (5 minutes to running API)

## ⚡ Super Quick Start

### Option 1: Run Locally (Recommended for beginners)

#### Step 1: Prerequisites Check
```bash
# Check Java version (should be 17 or higher)
java -version

# Check Maven
mvn -version
```

#### Step 2: Build
```bash
cd Todo_list_new
mvn clean package
```

#### Step 3: Run
```bash
mvn spring-boot:run
```

✅ **API is now running at** `http://localhost:8080`

---

### Option 2: Run with Docker

```bash
# Build image
docker build -t todo-api .

# Run container
docker run -p 8080:8080 todo-api
```

✅ **API is now running at** `http://localhost:8080`

---

### Option 3: Run with Docker Compose (Easiest)

```bash
docker-compose up
```

✅ **API is now running at** `http://localhost:8080`

---

## 🧪 Test the API (Copy & Paste)

### Create a Todo
```bash
curl -X POST http://localhost:8080/api/todos \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Buy groceries",
    "description": "Milk, eggs, bread",
    "status": false
  }'
```

### Get All Todos
```bash
curl http://localhost:8080/api/todos
```

### Get Todo by ID
```bash
curl http://localhost:8080/api/todos/1
```

### Update Todo
```bash
curl -X PUT http://localhost:8080/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Buy groceries",
    "description": "Milk, eggs, bread, butter",
    "status": true
  }'
```

### Delete Todo
```bash
curl -X DELETE http://localhost:8080/api/todos/1
```

---

## 🗄️ Access Database Console

The H2 database console is available at:
```
http://localhost:8080/h2-console
```

**Login with:**
- Driver: `org.h2.Driver`
- JDBC URL: `jdbc:h2:mem:tododb`
- Username: `sa`
- Password: (empty)

---

## 📱 Use Postman (GUI Alternative to cURL)

1. Download Postman from https://www.postman.com
2. Import collection: `postman-collection.json`
3. Start making requests

---

## 📊 API Schema

```json
{
  "id": 1,
  "title": "string (required)",
  "description": "string (optional)",
  "status": "boolean (true/false)"
}
```

---

## 🛠️ All Available Endpoints

| Action | Method | URL |
|---------|--------|-----|
| Get All | GET | `http://localhost:8080/api/todos` |
| Get One | GET | `http://localhost:8080/api/todos/1` |
| Create | POST | `http://localhost:8080/api/todos` |
| Update | PUT | `http://localhost:8080/api/todos/1` |
| Delete | DELETE | `http://localhost:8080/api/todos/1` |

---

## ❌ Troubleshooting

### Port 8080 already in use?
```bash
# Use different port
mvn spring-boot:run -Dspring-boot.run.arguments="--server.port=9090"
```

### Build fails?
```bash
mvn clean install -DskipTests
```

### Java version wrong?
```bash
# Need Java 17+
# Download from: https://adoptium.net/
```

---

## 📚 Learn More

- **Full API Docs:** Read [API_DOCUMENTATION.md](API_DOCUMENTATION.md)
- **Configuration:** Read [CONFIGURATION_GUIDE.md](CONFIGURATION_GUIDE.md)
- **Developer Guide:** Read [DEVELOPER_GUIDE.md](DEVELOPER_GUIDE.md)
- **Project Structure:** Read [README.md](README.md)

---

## ✨ That's it!

You now have a working Todo API! 🎉

**Next Steps:**
1. Create todos with POST request
2. View todos with GET request
3. Modify with PUT request
4. Delete with DELETE request
5. Explore the code in `src/main/java/com/todoapp/`

Happy coding! 🚀
