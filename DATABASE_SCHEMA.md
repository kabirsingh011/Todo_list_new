# Database Schema

## Entity Relationship Diagram

```
┌─────────────────────┐
│       TODOS         │
├─────────────────────┤
│ id (PK)             │
│ title               │
│ description         │
│ status              │
├─────────────────────┤
│ Constraints:        │
│ - title NOT NULL    │
│ - status NOT NULL   │
│   DEFAULT FALSE     │
└─────────────────────┘
```

## Database Schema Definition

### CREATE TABLE Statement

```sql
CREATE TABLE todos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status BOOLEAN NOT NULL DEFAULT FALSE
);
```

### PostgreSQL

```sql
CREATE TABLE todos (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status BOOLEAN NOT NULL DEFAULT FALSE
);
```

### MySQL

```sql
CREATE TABLE todos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status BOOLEAN NOT NULL DEFAULT FALSE,
    CHARSET=utf8mb4,
    COLLATE=utf8mb4_unicode_ci
);
```

## Column Definitions

| Column | Type | Null | Key | Default | Description |
|--------|------|------|-----|---------|-------------|
| id | INTEGER | NO | PRI | AUTO_INCREMENT | Unique identifier |
| title | VARCHAR(255) | NO | | | Todo title - required |
| description | TEXT | YES | | NULL | Detailed description - optional |
| status | BOOLEAN | NO | | FALSE | Completion status (true/false) |

## Indexes

```sql
CREATE INDEX idx_status ON todos(status);
CREATE INDEX idx_title ON todos(title);
```

## Sample Data

```sql
INSERT INTO todos (title, description, status) VALUES
('Learn Spring Boot', 'Complete Spring Boot tutorials and examples', false),
('Build REST API', 'Create a complete CRUD REST API', false),
('Deploy to Docker', 'Containerize application with Docker', false),
('Add unit tests', 'Write comprehensive test suite', false),
('Database optimization', 'Optimize queries and add indexes', false);
```

## Data Types

### H2 Database
- **INTEGER**: Auto-incremented primary key
- **VARCHAR(255)**: Short text strings (up to 255 characters)
- **TEXT**: Long text for descriptions
- **BOOLEAN**: True/false values

### MySQL
- **INT**: Auto-incremented primary key
- **VARCHAR(255)**: Short text strings
- **TEXT**: Long text
- **BOOLEAN / TINYINT(1)**: Boolean values

### PostgreSQL
- **SERIAL**: Auto-incremented primary key
- **VARCHAR(255)**: Short text strings
- **TEXT**: Long text
- **BOOLEAN**: Boolean values

## Constraints

### NOT NULL Constraints
- `title`: Cannot be empty/NULL
- `status`: Cannot be empty/NULL (defaults to false)

### DEFAULT Constraints
- `status`: Defaults to `false` when not provided during creation

### Primary Key
- `id`: Uniquely identifies each todo record
- Auto-incremented with each new record

## Growth Estimates

At normal usage:
- 1,000 todos ≈ 100 KB
- 10,000 todos ≈ 1 MB
- 100,000 todos ≈ 10 MB
- 1,000,000 todos ≈ 100 MB

## Backup & Recovery

### H2 Database
Located in memory (no disk backup by default)

### Export data
```bash
# Export to CSV
SELECT * FROM TODOS INTO OUTFILE 'todos_backup.csv' FIELDS TERMINATED BY ',';
```

### Import data
```bash
# Import from CSV
INSERT INTO TODOS 
SELECT * FROM CSVREAD('todos_backup.csv');
```

## Database Migrations

Use Liquibase or Flyway for version control:

### Current Schema Version: 1.0

## Performance Considerations

### Optimization Tips

1. **Index on status** for filtering completed/pending todos
```sql
CREATE INDEX idx_status ON todos(status);
```

2. **Index on title** for search operations
```sql
CREATE INDEX idx_title ON todos(title);
```

3. **Full-text search on description** (MySQL/PostgreSQL)
```sql
CREATE FULLTEXT INDEX idx_description 
ON todos(description);
```

## Archival Strategy

For historical data:

```sql
-- Archive completed todos older than 1 year
CREATE TABLE todos_archive AS
SELECT * FROM todos 
WHERE status = true 
AND created_at < DATE_SUB(NOW(), INTERVAL 1 YEAR);
```

## Future Schema Extensions

Planned additions for v2.0:

```sql
ALTER TABLE todos ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE todos ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE todos ADD COLUMN due_date DATE;
ALTER TABLE todos ADD COLUMN priority INT DEFAULT 1;
ALTER TABLE todos ADD COLUMN category_id INT;
ALTER TABLE todos ADD FOREIGN KEY (category_id) REFERENCES categories(id);
```

## Normalization

Current schema is in **2NF** (Second Normal Form):
- ✅ No partial dependencies
- ✅ All non-key attributes depend on primary key
- ✅ Atomic values (no repeating groups)

## Transaction Support

All CRUD operations support transactions for data integrity.

## Referential Integrity (Future)

When extending with categories and tags:

```sql
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE todo_tags (
    todo_id INT,
    tag_id INT,
    PRIMARY KEY (todo_id, tag_id),
    FOREIGN KEY (todo_id) REFERENCES todos(id),
    FOREIGN KEY (tag_id) REFERENCES tags(id)
);
```

## Quick Reference SQL Queries

### Get all todos
```sql
SELECT * FROM TODOS;
```

### Get pending todos
```sql
SELECT * FROM TODOS WHERE status = false;
```

### Get completed todos
```sql
SELECT * FROM TODOS WHERE status = true;
```

### Count by status
```sql
SELECT status, COUNT(*) as count FROM TODOS GROUP BY status;
```

### Search by title
```sql
SELECT * FROM TODOS WHERE LOWER(title) LIKE '%search%';
```

### Update status
```sql
UPDATE TODOS SET status = true WHERE id = 1;
```

### Delete todo
```sql
DELETE FROM TODOS WHERE id = 1;
```
