# StudentRecordSystem

A console-based Student Record Management System built with **Java 17**, **Maven**, **plain JDBC**, and **MySQL 8**. Designed to open and run directly in **IntelliJ IDEA** or from the command line with Maven.

## Features

- **Automatic database initialization** on startup (`CREATE DATABASE IF NOT EXISTS` and `CREATE TABLE IF NOT EXISTS`)
- **Add student** with field validation and duplicate email detection
- **Update student** by ID (modify any single field: name, email, phone, course, or year)
- **Delete student** by ID with `y/n` confirmation
- **Search student** by ID, name (partial match), or course (partial match)
- **View all students** in a formatted console table

## Project Structure

```text
.
├── pom.xml
├── schema.sql
├── README.md
└── src
    └── main
        ├── java
        │   └── com
        │       └── studentapp
        │           ├── Main.java
        │           ├── dao
        │           │   ├── DuplicateEmailException.java
        │           │   ├── StudentDAO.java
        │           │   └── StudentDAOImpl.java
        │           ├── model
        │           │   └── Student.java
        │           └── util
        │               ├── DBConnection.java
        │               └── InputValidator.java
        └── resources
            └── config.properties
```

## Setup & Run

### 1. Configure MySQL credentials

Edit `src/main/resources/config.properties` and set your MySQL username and password:

```properties
db.host=localhost
db.port=3306
db.name=student_db
db.user=root
db.password=your_password_here
```

### 2. Run in IntelliJ IDEA

1. Open the project folder (`pom.xml`) in IntelliJ IDEA as a Maven project.
2. Wait for Maven to resolve `mysql-connector-j`.
3. Open `src/main/java/com/studentapp/Main.java` and click **Run `Main.main()`**.

On first run, `DBConnection.initializeDatabase()` automatically creates the `student_db` database and `students` table if they do not already exist.

### 3. Or run with Maven

```bash
mvn compile exec:java
```

### Optional: Load sample data

If you want 5 pre-populated sample students, run `schema.sql` in MySQL:

```bash
mysql -u root -p < schema.sql
```
