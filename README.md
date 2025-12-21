# PostgreSQL Learning Progress 📚

## **All Slide Links**

🔗 Practice Repo: https://github.com/Apollo-Level2-Web-Dev/PostgreSQL-b5-module19-practice-tasks


## **Topics Covered Today**

### **🛠️ Table Modification**

#### **INSERT with Column without Email**
```sql
-- Insert without email
INSERT INTO students2 (first_name, last_name, age, grade, course, dob, blood_group, country)
VALUES ('Forid', 'Sheikh', 18, 'F', 'Computer Science', '2004-02-15', 'O+', 'UK');
```

---

### **⚡ NULL Operations**

#### **NULL Comparisons**
```sql
-- NULL comparisons return NULL (not true/false)
SELECT NULL = NULL;    -- Returns: NULL
SELECT NULL != NULL;   -- Returns: NULL
SELECT NULL <> NULL;   -- Returns: NULL
```

#### **NULL Checking**
```sql
-- Find rows with NULL email
SELECT * FROM students2 WHERE email IS NULL;

-- Find rows with non-NULL email
SELECT * FROM students2 WHERE email IS NOT NULL;
```

#### **COALESCE Function**
```sql
-- Returns first non-NULL value
SELECT COALESCE(2, NULL, NULL, 3);      -- Returns: 2
SELECT COALESCE(NULL, NULL, 2, 3);      -- Returns: 2

-- Practical use: Provide default values
SELECT first_name, age, COALESCE(email, 'Not Provided') AS email
FROM students2;
```

---

### **📄 Data Retrieval with LIMIT & OFFSET**

#### **LIMIT - Restrict Results**
```sql
-- Get only first 5 rows
SELECT first_name, age, email FROM students2 LIMIT 5;
```

#### **OFFSET - Skip Rows**
```sql
-- Skip first 25 rows
SELECT first_name, age, email FROM students2 OFFSET 25;
```

#### **Pagination Pattern**
```sql
-- Page 3 (0-indexed), 5 rows per page
SELECT id, first_name, age, email 
FROM students2 
OFFSET 5*2 LIMIT 5;  -- Skip 10, take 5
```

---

### **✏️ UPDATE Operations**

#### **Basic UPDATE Syntax**
```sql
-- NEVER run without WHERE clause!
UPDATE table_name SET column = value WHERE condition;

-- Update null emails with default
UPDATE students2 SET email = 'default@gmail.com' WHERE email IS NULL;

-- Update specific row
UPDATE students2 SET first_name = 'Sojib' WHERE id = 1;
```

---

### **🗑️ DELETE Operations**

#### **Basic DELETE Syntax**
```sql
-- ALWAYS use WHERE clause!
DELETE FROM table_name WHERE condition;

-- Delete specific row
DELETE FROM students2 WHERE id = 29;

-- Delete based on condition
DELETE FROM students2 WHERE grade = 'C';
```

---

### **📊 GROUP BY Operations**

#### **Basic GROUP BY**
```sql
-- Group by country
SELECT country FROM students2 GROUP BY country;

-- ERROR: Must include grouped columns or aggregates
SELECT * FROM students2 GROUP BY country;  -- ERROR!
```

#### **GROUP BY with Aggregate Functions**
```sql
-- Count students and average age per country
SELECT country, COUNT(*), AVG(age) FROM students2 GROUP BY country;

-- Count students per grade
SELECT grade, COUNT(*) FROM students2 GROUP BY grade;
```

---

### **🎯 Filtering Groups with HAVING**

#### **WHERE vs HAVING**
- **WHERE**: Filters rows BEFORE grouping
- **HAVING**: Filters groups AFTER grouping

#### **HAVING Examples**
```sql
-- Courses with more than 3 students
SELECT course, COUNT(*) 
FROM students2 
GROUP BY course 
HAVING COUNT(*) > 3;

-- Countries where average age > 21
SELECT country, AVG(age) 
FROM students2 
GROUP BY country 
HAVING AVG(age) > 21;
```

---

### **🔗 JOIN Operations**

#### **Table Setup for JOIN Examples**
```sql
-- Users table
CREATE TABLE users(
  id SERIAL PRIMARY KEY,
  user_name VARCHAR(50) NOT NULL
);

-- Posts table
CREATE TABLE posts(
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  user_id INTEGER REFERENCES users(id)
);

-- Sample data
INSERT INTO users (user_name) VALUES ('Akash'), ('Batash'), ('Sagor'), ('Nodi');
INSERT INTO posts (title, user_id) VALUES 
  ('My First Blog Post', 1),
  ('Learning PostgreSQL', 1),
  ('JavaScript Tips', 2),
  ('React vs Vue', 2),
  ('Travel Adventures', 4),
  ('Photography Guide', 4),
  ('Advanced SQL Queries', 1),
  ('Web Development Trends', 2);
```

#### **JOIN Types**

##### **1. INNER JOIN** (Default)
```sql
-- Only matching rows from both tables
SELECT * FROM posts 
INNER JOIN users ON posts.user_id = users.id;

-- With aliases for same column names
SELECT p.id AS post_id, title, user_name 
FROM posts AS p
INNER JOIN users AS u ON p.user_id = u.id;

-- if both table has same column then combine by USING
SELECT p.id AS post_id, title, user_name 
FROM posts AS p
INNER JOIN users AS u using(user_id);
```

##### **2. LEFT JOIN**
```sql
-- All posts + matching users (NULL if no user)
SELECT * FROM posts 
LEFT JOIN users ON posts.user_id = users.id;
```

##### **3. RIGHT JOIN**
```sql
-- All users + matching posts (NULL if no posts)
SELECT * FROM posts 
RIGHT JOIN users ON posts.user_id = users.id;
```

##### **4. FULL JOIN**
```sql
-- All rows from both tables
SELECT * FROM posts 
FULL JOIN users ON posts.user_id = users.id;
```

---

### **⚡ Special JOIN Types**

#### **CROSS JOIN**
```sql
-- Cartesian product: every row from table1 × every row from table2
SELECT * FROM employees CROSS JOIN departments;
```

#### **NATURAL JOIN** (⚠️ Use with caution)
```sql
-- Automatically joins on columns with same name
-- If no common columns = CROSS JOIN
SELECT * FROM employees NATURAL JOIN departments;
```

**⚠️ Warning**: NATURAL JOIN is implicit and error-prone - better to use explicit JOINs!

---

### **Employee-Department Example**
```sql
-- Setup tables
CREATE TABLE employees(
  emp_id INT,
  emp_name VARCHAR(50),
  dept_id INT
);

CREATE TABLE departments(
  dept_id INT,
  dept_name VARCHAR(50)
);

-- Sample data
INSERT INTO employees (emp_id, emp_name, dept_id)  
VALUES (1, 'John Smith', 101), (2, 'Sarah Johnson', 102);

INSERT INTO departments (dept_id, dept_name) 
VALUES (101, 'Engineering'), (102, 'Marketing');
```

---

## **Key Concepts Mastered Today** 🎯

1. **Table modification** with ALTER TABLE
2. **NULL handling** and COALESCE function
3. **Data pagination** with LIMIT and OFFSET
4. **Data modification** with UPDATE and DELETE
5. **Data aggregation** with GROUP BY
6. **Group filtering** with HAVING
7. **Table relationships** with various JOIN types
8. **JOIN differences**: INNER, LEFT, RIGHT, FULL, CROSS, NATURAL


---