\sql
Switching to SQL mode... Commands end with ;
 MySQL  SQL > \connect root@localhost:3306
Creating a session to 'root@localhost:3306'
Fetching global names for auto-completion... Press ^C to stop.
Your MySQL connection id is 49
Server version: 8.0.44 MySQL Community Server - GPL
No default schema selected; type \use <schema> to set one.
 MySQL  localhost:3306 ssl  SQL > use constraints1;
Default schema set to `constraints1`.
Fetching global names, object names from `constraints1` for auto-completion... Press ^C to stop.
 MySQL  localhost:3306 ssl  constraints1  SQL > create table students(id int AUTO_INCREMENT UNIQUE, name varchar(20) NOT NULL, email varchar(30) UNIQUE, marks int CHECK(marks between 0 and 100), status varchar(20) DEFAULT 'active');
Query OK, 0 rows affected (0.0635 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > desc students;
+--------+-------------+------+-----+---------+----------------+
| Field  | Type        | Null | Key | Default | Extra          |
+--------+-------------+------+-----+---------+----------------+
| id     | int         | NO   | PRI | NULL    | auto_increment |
| name   | varchar(20) | NO   |     | NULL    |                |
| email  | varchar(30) | YES  | UNI | NULL    |                |
| marks  | int         | YES  |     | NULL    |                |
| status | varchar(20) | YES  |     | active  |                |
+--------+-------------+------+-----+---------+----------------+
5 rows in set (0.0053 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > create table employees(emp_no AUTO_INCREMENT UNIQUE, namr varchar(20) NOT NULL, email varchar(30) UNIQUE, salary int CHECK(salary>=1000 AND salary <= 50000), department varchar(20) DEFAULT 'IT');
ERROR: 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'AUTO_INCREMENT UNIQUE, namr varchar(20) NOT NULL, email varchar(30) UNIQUE, sala' at line 1
 MySQL  localhost:3306 ssl  constraints1  SQL > create table employees(emp_no AUTO_INCREMENT UNIQUE, name varchar(20) NOT NULL, email varchar(30) UNIQUE, salary int CHECK(salary>=1000 AND salary <= 50000), department varchar(20) DEFAULT 'IT');
ERROR: 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'AUTO_INCREMENT UNIQUE, name varchar(20) NOT NULL, email varchar(30) UNIQUE, sala' at line 1
 MySQL  localhost:3306 ssl  constraints1  SQL > create table employees(emp_no AUTO_INCREMENT PRIMARY KEY, name varchar(20) NOT NULL, email varchar(30) UNIQUE, salary int CHECK(salary>=1000 AND salary <= 50000), department varchar(20) DEFAULT 'IT');
ERROR: 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'AUTO_INCREMENT PRIMARY KEY, name varchar(20) NOT NULL, email varchar(30) UNIQUE,' at line 1
 MySQL  localhost:3306 ssl  constraints1  SQL > create table employees(emp_no int AUTO_INCREMENT PRIMARY KEY, name varchar(20) NOT NULL, email varchar(30) UNIQUE, salary int CHECK(salary>=1000 AND salary <= 50000), department varchar(20) DEFAULT 'IT');
Query OK, 0 rows affected (0.0773 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > desc employees;
+------------+-------------+------+-----+---------+----------------+
| Field      | Type        | Null | Key | Default | Extra          |
+------------+-------------+------+-----+---------+----------------+
| emp_no     | int         | NO   | PRI | NULL    | auto_increment |
| name       | varchar(20) | NO   |     | NULL    |                |
| email      | varchar(30) | YES  | UNI | NULL    |                |
| salary     | int         | YES  |     | NULL    |                |
| department | varchar(20) | YES  |     | IT      |                |
+------------+-------------+------+-----+---------+----------------+
5 rows in set (0.0031 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > insert into students(name,email,marks) values ('Rani', 'rani@gmail.com', 100);
Query OK, 1 row affected (0.0208 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > select* from students;
+----+------+----------------+-------+--------+
| id | name | email          | marks | status |
+----+------+----------------+-------+--------+
|  1 | Rani | rani@gmail.com |   100 | active |
+----+------+----------------+-------+--------+
1 row in set (0.0007 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > insert into students(name,email,marks) values ('Raj', 'raj@gmail.com', 95);
Query OK, 1 row affected (0.0038 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > select*from students;
+----+------+----------------+-------+--------+
| id | name | email          | marks | status |
+----+------+----------------+-------+--------+
|  1 | Rani | rani@gmail.com |   100 | active |
|  2 | Raj  | raj@gmail.com  |    95 | active |
+----+------+----------------+-------+--------+
2 rows in set (0.0007 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > insert into employees(name,email,saalry) values ('john', 'john@gmail.com', 30000), ('mary','mary@gmail.com',25000),('alex','alex@gmail.com',9000);
ERROR: 1054 (42S22): Unknown column 'saalry' in 'field list'
 MySQL  localhost:3306 ssl  constraints1  SQL > insert into employees(name,email,salary) values ('john', 'john@gmail.com', 30000), ('mary','mary@gmail.com',25000),('alex','alex@gmail.com',9000);
Query OK, 3 rows affected (0.0064 sec)

Records: 3  Duplicates: 0  Warnings: 0
 MySQL  localhost:3306 ssl  constraints1  SQL > select*from employees;
+--------+------+----------------+--------+------------+
| emp_no | name | email          | salary | department |
+--------+------+----------------+--------+------------+
|      1 | john | john@gmail.com |  30000 | IT         |
|      2 | mary | mary@gmail.com |  25000 | IT         |
|      3 | alex | alex@gmail.com |   9000 | IT         |
+--------+------+----------------+--------+------------+
3 rows in set (0.0005 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > insert into products(product_name,price) values('ball',150);
ERROR: 1146 (42S02): Table 'constraints1.products' doesn't exist
 MySQL  localhost:3306 ssl  constraints1  SQL > create table products(product_id int AUTO_INCREMENT UNIQUE, product_name varchar(30) NOT NULL UNIQUE, price int CHECK(price>0), stock int DEFAULT 10);
Query OK, 0 rows affected (0.0595 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > insert into products(product_name,price) values('ball',150);
Query OK, 1 row affected (0.0076 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > select*from products;
+------------+--------------+-------+-------+
| product_id | product_name | price | stock |
+------------+--------------+-------+-------+
|          1 | ball         |   150 |    10 |
+------------+--------------+-------+-------+
1 row in set (0.0006 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > select* from students where (marks between 0 and 100);
+----+------+----------------+-------+--------+
| id | name | email          | marks | status |
+----+------+----------------+-------+--------+
|  1 | Rani | rani@gmail.com |   100 | active |
|  2 | Raj  | raj@gmail.com  |    95 | active |
+----+------+----------------+-------+--------+
2 rows in set (0.0007 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > update students set marks=marks+5 where (marks<90);
Query OK, 0 rows affected (0.0013 sec)

Rows matched: 0  Changed: 0  Warnings: 0
 MySQL  localhost:3306 ssl  constraints1  SQL > select*from students;
+----+------+----------------+-------+--------+
| id | name | email          | marks | status |
+----+------+----------------+-------+--------+
|  1 | Rani | rani@gmail.com |   100 | active |
|  2 | Raj  | raj@gmail.com  |    95 | active |
+----+------+----------------+-------+--------+
2 rows in set (0.0006 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > create table users(user_id int AUTO_INCREMENT UNIQUE, username varchar(30) NOT NULL UNIQUE, email varchar(30) UNIQUE CHECK(email like "%@gmail.com"), signup_status varchar(20) DEFAULT 'pending', age int CHECK(age between 18 AND 60));
Query OK, 0 rows affected (0.0560 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > desc users;
+---------------+-------------+------+-----+---------+----------------+
| Field         | Type        | Null | Key | Default | Extra          |
+---------------+-------------+------+-----+---------+----------------+
| user_id       | int         | NO   | PRI | NULL    | auto_increment |
| username      | varchar(30) | NO   | UNI | NULL    |                |
| email         | varchar(30) | YES  | UNI | NULL    |                |
| signup_status | varchar(20) | YES  |     | pending |                |
| age           | int         | YES  |     | NULL    |                |
+---------------+-------------+------+-----+---------+----------------+
5 rows in set (0.0026 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > insert into users(username,email,age) values ('user2', user@gmail.com',30);
                                             '>
                                             '> ^C
 MySQL  localhost:3306 ssl  constraints1  SQL > insert into users(username, email, age) values ('user2','user@gmail.com',30);
Query OK, 1 row affected (0.0072 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > select*from users;
+---------+----------+----------------+---------------+-----+
| user_id | username | email          | signup_status | age |
+---------+----------+----------------+---------------+-----+
|       1 | user2    | user@gmail.com | pending       |  30 |
+---------+----------+----------------+---------------+-----+
1 row in set (0.0005 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > insert into users(username, email, age) values ('user3','user3@gmail.com',40);
Query OK, 1 row affected (0.0052 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > insert into users(username, email, age) values ('user4','user4@gmail.com',50);
Query OK, 1 row affected (0.0048 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > select*from users;
+---------+----------+-----------------+---------------+-----+
| user_id | username | email           | signup_status | age |
+---------+----------+-----------------+---------------+-----+
|       1 | user2    | user@gmail.com  | pending       |  30 |
|       2 | user3    | user3@gmail.com | pending       |  40 |
|       3 | user4    | user4@gmail.com | pending       |  50 |
+---------+----------+-----------------+---------------+-----+
3 rows in set (0.0007 sec)
 MySQL  localhost:3306 ssl  constraints1  SQL > insert into students(username,email,marks) values (null,'test@gmail.com',90),('sam','sam@gmail.com',105),('lina','lina','lina@gmail.com',80);
ERROR: 1054 (42S22): Unknown column 'username' in 'field list'
 MySQL  localhost:3306 ssl  constraints1  SQL > insert into students(name,email,marks) values (null,'test@gmail.com',90),('sam','sam@gmail.com',105),('lina','lina','lina@gmail.com',80);
ERROR: 1136 (21S01): Column count doesn't match value count at row 3
 MySQL  localhost:3306 ssl  constraints1  SQL >
1.Students Insert – Explain Why Record Fails
Explanation:
The record with marks = 110 fails because the marks column has a CHECK constraint that restricts values between 0 and 100. Any value outside this range violates the constraint, 
 so the database rejects the insertion to maintain data integrity.
2.Employees Insert – Explain Constraint Violations
Explanation:
The second employee record fails because the email column has a UNIQUE constraint, and duplicate email values are not allowed. The third employee record fails because the salary
 value is below the minimum allowed by the CHECK constraint. The database enforces these constraints to prevent invalid or inconsistent data.
3. ️Insert with DEFAULT & AUTO_INCREMENT – Explain
Explanation:
When values are not provided for columns with AUTO_INCREMENT and DEFAULT constraints, the database automatically assigns values. AUTO_INCREMENT generates the next sequential number, 
 and DEFAULT assigns the predefined value. This reduces manual input and ensures consistency.
4.CHECK Constraint Query – Explain
Explanation:
The SELECT query filters only those records that satisfy the CHECK constraint condition and have an active status. This ensures that only valid and currently active student records
 are retrieved.
5.UPDATE with Constraints – Explain Why It May Fail
Explanation:
The update operation may fail because increasing marks by 5 can cause the value to exceed the maximum limit defined by the CHECK constraint (marks ≤ 100). When an update violates a 
 constraint, the database rejects the operation to preserve data integrity.
6. Users Table – Constraint Violations (Explain Why)
Explanation:
The record with age 17 fails because it violates the CHECK constraint that enforces the allowed age range. The record with a non-Gmail email address fails because it does not match 
 the email format enforced by the CHECK constraint.
Only the valid record is inserted because it satisfies all constraints.
️7. Multiple Inserts with Constraints – Explain Why
Explanation:
When inserting multiple rows in a single statement, if any one row violates a constraint such as NOT NULL or CHECK, the entire insert operation fails. This ensures transactional 
 consistency and prevents partial insertion of invalid data.
































