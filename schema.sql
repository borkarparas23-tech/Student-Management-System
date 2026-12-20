-- Optional setup script with sample data for StudentRecordSystem.
-- Note: The application automatically creates the database and students table on startup.

CREATE DATABASE IF NOT EXISTS student_db;
USE student_db;

CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    course VARCHAR(50) NOT NULL,
    `year` INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5 sample student records
INSERT INTO students (name, email, phone, course, `year`) VALUES
    ('Aarav Sharma', 'aarav.sharma@example.com', '9876543210', 'Computer Science', 2),
    ('Priya Nair', 'priya.nair@example.com', '9876501234', 'Information Technology', 3),
    ('Rohan Verma', 'rohan.verma@example.com', '9123456780', 'Data Science', 1),
    ('Sneha Iyer', 'sneha.iyer@example.com', '9988776655', 'Computer Science', 4),
    ('Kabir Mehta', 'kabir.mehta@example.com', '9012345678', 'Electronics', 2);
