Enter password: ****
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 71
Server version: 9.7.1 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> create database OTT_Streaming_DB;
Query OK, 1 row affected (0.179 sec)

mysql> use OTT_Streaming_DB;
Database changed
mysql>
mysql> -- 1. USERS TABLE
Query OK, 0 rows affected (0.008 sec)

mysql> CREATE TABLE Users (
    ->     user_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     full_name VARCHAR(100) NOT NULL,
    ->     email VARCHAR(150) NOT NULL UNIQUE,
    ->     password VARCHAR(255) NOT NULL,
    ->     phone VARCHAR(15) UNIQUE,
    ->     created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    ->     status VARCHAR(20) DEFAULT 'ACTIVE'
    -> );
Query OK, 0 rows affected (0.824 sec)

mysql>
mysql> -- 2. SUBSCRIPTION_PLANS TABLE
Query OK, 0 rows affected (0.003 sec)

mysql> CREATE TABLE Subscription_Plans (
    ->     plan_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     plan_name VARCHAR(50) NOT NULL UNIQUE,
    ->     price DECIMAL(8,2) NOT NULL,
    ->     duration_days INT NOT NULL,
    ->     video_quality VARCHAR(20) NOT NULL
    -> );
Query OK, 0 rows affected (0.386 sec)

mysql>
mysql> -- 3. CONTENT TABLE
Query OK, 0 rows affected (0.004 sec)

mysql> CREATE TABLE Content (
    ->     content_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     title VARCHAR(200) NOT NULL,
    ->     description TEXT,
    ->     release_year INT,
    ->     content_type VARCHAR(20) NOT NULL,
    ->     age_rating VARCHAR(10),
    ->     language VARCHAR(50),
    ->     duration_minutes INT,
    ->     created_at DATETIME DEFAULT CURRENT_TIMESTAMP
    -> );
Query OK, 0 rows affected (0.205 sec)

mysql>
mysql> -- 4. GENRES TABLE
Query OK, 0 rows affected (0.003 sec)

mysql> CREATE TABLE Genres (
    ->     genre_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     genre_name VARCHAR(50) NOT NULL UNIQUE
    -> );
Query OK, 0 rows affected (0.425 sec)

mysql>
mysql> -- 5. USER_SUBSCRIPTIONS TABLE
Query OK, 0 rows affected (0.004 sec)

mysql> CREATE TABLE User_Subscriptions (
    ->     subscription_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     user_id INT NOT NULL,
    ->     plan_id INT NOT NULL,
    ->     start_date DATE NOT NULL,
    ->     end_date DATE NOT NULL,
    ->     status VARCHAR(20) DEFAULT 'ACTIVE',
    ->
    ->     FOREIGN KEY (user_id) REFERENCES Users(user_id),
    ->     FOREIGN KEY (plan_id) REFERENCES Subscription_Plans(plan_id)
    -> );
Query OK, 0 rows affected (0.597 sec)

mysql>
mysql> -- 6. CONTENT_GENRE TABLE
Query OK, 0 rows affected (0.004 sec)

mysql> CREATE TABLE Content_Genre (
    ->     content_id INT NOT NULL,
    ->     genre_id INT NOT NULL,
    ->
    ->     PRIMARY KEY (content_id, genre_id),
    ->
    ->     FOREIGN KEY (content_id) REFERENCES Content(content_id),
    ->     FOREIGN KEY (genre_id) REFERENCES Genres(genre_id)
    -> );
Query OK, 0 rows affected (0.478 sec)

mysql>
mysql> -- 7. WATCH_HISTORY TABLE
Query OK, 0 rows affected (0.003 sec)

mysql> CREATE TABLE Watch_History (
    ->     history_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     user_id INT NOT NULL,
    ->     content_id INT NOT NULL,
    ->     watch_time INT,
    ->     watched_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    ->
    ->     FOREIGN KEY (user_id) REFERENCES Users(user_id),
    ->     FOREIGN KEY (content_id) REFERENCES Content(content_id)
    -> );
Query OK, 0 rows affected (0.712 sec)

mysql>
mysql> -- 8. PAYMENTS TABLE
Query OK, 0 rows affected (0.004 sec)

mysql> CREATE TABLE Payments (
    ->     payment_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     user_id INT NOT NULL,
    ->     subscription_id INT NOT NULL,
    ->     amount DECIMAL(8,2) NOT NULL,
    ->     payment_method VARCHAR(50) NOT NULL,
    ->     payment_status VARCHAR(20) DEFAULT 'SUCCESS',
    ->     payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    ->
    ->     FOREIGN KEY (user_id) REFERENCES Users(user_id),
    ->     FOREIGN KEY (subscription_id)
    ->         REFERENCES User_Subscriptions(subscription_id)
    -> );
Query OK, 0 rows affected (0.380 sec)

mysql> show tables;
+----------------------------+
| Tables_in_ott_streaming_db |
+----------------------------+
| content                    |
| content_genre              |
| genres                     |
| payments                   |
| subscription_plans         |
| user_subscriptions         |
| users                      |
| watch_history              |
+----------------------------+
8 rows in set (0.173 sec)

mysql> DESCRIBE Users;
+------------+--------------+------+-----+-------------------+-------------------+
| Field      | Type         | Null | Key | Default           | Extra             |
+------------+--------------+------+-----+-------------------+-------------------+
| user_id    | int          | NO   | PRI | NULL              | auto_increment    |
| full_name  | varchar(100) | NO   |     | NULL              |                   |
| email      | varchar(150) | NO   | UNI | NULL              |                   |
| password   | varchar(255) | NO   |     | NULL              |                   |
| phone      | varchar(15)  | YES  | UNI | NULL              |                   |
| created_at | datetime     | YES  |     | CURRENT_TIMESTAMP | DEFAULT_GENERATED |
| status     | varchar(20)  | YES  |     | ACTIVE            |                   |
+------------+--------------+------+-----+-------------------+-------------------+
7 rows in set (0.120 sec)

mysql> DESCRIBE Subscription_Plans;
+---------------+--------------+------+-----+---------+----------------+
| Field         | Type         | Null | Key | Default | Extra          |
+---------------+--------------+------+-----+---------+----------------+
| plan_id       | int          | NO   | PRI | NULL    | auto_increment |
| plan_name     | varchar(50)  | NO   | UNI | NULL    |                |
| price         | decimal(8,2) | NO   |     | NULL    |                |
| duration_days | int          | NO   |     | NULL    |                |
| video_quality | varchar(20)  | NO   |     | NULL    |                |
+---------------+--------------+------+-----+---------+----------------+
5 rows in set (0.021 sec)

mysql> DESCRIBE Content;
+------------------+--------------+------+-----+-------------------+-------------------+
| Field            | Type         | Null | Key | Default           | Extra             |
+------------------+--------------+------+-----+-------------------+-------------------+
| content_id       | int          | NO   | PRI | NULL              | auto_increment    |
| title            | varchar(200) | NO   |     | NULL              |                   |
| description      | text         | YES  |     | NULL              |                   |
| release_year     | int          | YES  |     | NULL              |                   |
| content_type     | varchar(20)  | NO   |     | NULL              |                   |
| age_rating       | varchar(10)  | YES  |     | NULL              |                   |
| language         | varchar(50)  | YES  |     | NULL              |                   |
| duration_minutes | int          | YES  |     | NULL              |                   |
| created_at       | datetime     | YES  |     | CURRENT_TIMESTAMP | DEFAULT_GENERATED |
+------------------+--------------+------+-----+-------------------+-------------------+
9 rows in set (0.025 sec)

mysql> DESCRIBE Genres;
+------------+-------------+------+-----+---------+----------------+
| Field      | Type        | Null | Key | Default | Extra          |
+------------+-------------+------+-----+---------+----------------+
| genre_id   | int         | NO   | PRI | NULL    | auto_increment |
| genre_name | varchar(50) | NO   | UNI | NULL    |                |
+------------+-------------+------+-----+---------+----------------+
2 rows in set (0.020 sec)

mysql> DESCRIBE User_Subscriptions;
+-----------------+-------------+------+-----+---------+----------------+
| Field           | Type        | Null | Key | Default | Extra          |
+-----------------+-------------+------+-----+---------+----------------+
| subscription_id | int         | NO   | PRI | NULL    | auto_increment |
| user_id         | int         | NO   | MUL | NULL    |                |
| plan_id         | int         | NO   | MUL | NULL    |                |
| start_date      | date        | NO   |     | NULL    |                |
| end_date        | date        | NO   |     | NULL    |                |
| status          | varchar(20) | YES  |     | ACTIVE  |                |
+-----------------+-------------+------+-----+---------+----------------+
6 rows in set (0.021 sec)

mysql> DESCRIBE Content_Genre;
+------------+------+------+-----+---------+-------+
| Field      | Type | Null | Key | Default | Extra |
+------------+------+------+-----+---------+-------+
| content_id | int  | NO   | PRI | NULL    |       |
| genre_id   | int  | NO   | PRI | NULL    |       |
+------------+------+------+-----+---------+-------+
2 rows in set (0.021 sec)

mysql> DESCRIBE Watch_History;
+------------+----------+------+-----+-------------------+-------------------+
| Field      | Type     | Null | Key | Default           | Extra             |
+------------+----------+------+-----+-------------------+-------------------+
| history_id | int      | NO   | PRI | NULL              | auto_increment    |
| user_id    | int      | NO   | MUL | NULL              |                   |
| content_id | int      | NO   | MUL | NULL              |                   |
| watch_time | int      | YES  |     | NULL              |                   |
| watched_at | datetime | YES  |     | CURRENT_TIMESTAMP | DEFAULT_GENERATED |
+------------+----------+------+-----+-------------------+-------------------+
5 rows in set (0.025 sec)

mysql> DESCRIBE Payments;
+-----------------+--------------+------+-----+-------------------+-------------------+
| Field           | Type         | Null | Key | Default           | Extra             |
+-----------------+--------------+------+-----+-------------------+-------------------+
| payment_id      | int          | NO   | PRI | NULL              | auto_increment    |
| user_id         | int          | NO   | MUL | NULL              |                   |
| subscription_id | int          | NO   | MUL | NULL              |                   |
| amount          | decimal(8,2) | NO   |     | NULL              |                   |
| payment_method  | varchar(50)  | NO   |     | NULL              |                   |
| payment_status  | varchar(20)  | YES  |     | SUCCESS           |                   |
| payment_date    | datetime     | YES  |     | CURRENT_TIMESTAMP | DEFAULT_GENERATED |
+-----------------+--------------+------+-----+-------------------+-------------------+
7 rows in set (0.025 sec)

mysql>
mysql> USE OTT_Streaming_DB;
Database changed
mysql>
mysql> -- 1. USERS
Query OK, 0 rows affected (0.003 sec)

mysql> INSERT INTO Users (full_name, email, password, phone, status)
    -> VALUES
    -> ('Rahul Sharma', 'rahul@gmail.com', 'rahul123', '9876543210', 'ACTIVE'),
    -> ('Priya Patel', 'priya@gmail.com', 'priya123', '9876543211', 'ACTIVE'),
    -> ('Amit Verma', 'amit@gmail.com', 'amit123', '9876543212', 'ACTIVE'),
    -> ('Sneha Desai', 'sneha@gmail.com', 'sneha123', '9876543213', 'ACTIVE'),
    -> ('Karan Mehta', 'karan@gmail.com', 'karan123', '9876543214', 'INACTIVE');
Query OK, 5 rows affected (0.067 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql>
mysql>
mysql> -- 2. SUBSCRIPTION PLANS
Query OK, 0 rows affected (0.004 sec)

mysql> INSERT INTO Subscription_Plans
    -> (plan_name, price, duration_days, video_quality)
    -> VALUES
    -> ('Mobile', 149.00, 30, 'SD'),
    -> ('Basic', 299.00, 30, 'HD'),
    -> ('Standard', 499.00, 30, 'Full HD'),
    -> ('Premium', 799.00, 30, '4K');
Query OK, 4 rows affected (0.041 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql>
mysql>
mysql> -- 3. CONTENT
Query OK, 0 rows affected (0.003 sec)

mysql> INSERT INTO Content
    -> (title, description, release_year, content_type,
    ->  age_rating, language, duration_minutes)
    -> VALUES
    -> ('The Last Kingdom', 'Historical action drama', 2022, 'Series', '18+', 'English', 60),
    -> ('Interstellar', 'Science fiction space adventure', 2014, 'Movie', '13+', 'English', 169),
    -> ('Dangal', 'Sports drama based on wrestling', 2016, 'Movie', '13+', 'Hindi', 161),
    -> ('Stranger Things', 'Supernatural mystery series', 2022, 'Series', '16+', 'English', 55),
    -> ('Inception', 'Dream-based science fiction thriller', 2010, 'Movie', '13+', 'English', 148),
    -> ('Drishyam', 'Mystery crime thriller', 2015, 'Movie', '13+', 'Hindi', 163),
    -> ('Money Heist', 'Crime and heist drama', 2021, 'Series', '18+', 'Spanish', 50),
    -> ('The Family Man', 'Indian action thriller series', 2023, 'Series', '16+', 'Hindi', 45);
Query OK, 8 rows affected (0.049 sec)
Records: 8  Duplicates: 0  Warnings: 0

mysql>
mysql>
mysql> -- 4. GENRES
Query OK, 0 rows affected (0.003 sec)

mysql> INSERT INTO Genres (genre_name)
    -> VALUES
    -> ('Action'),
    -> ('Drama'),
    -> ('Comedy'),
    -> ('Thriller'),
    -> ('Sci-Fi'),
    -> ('Crime');
Query OK, 6 rows affected (0.031 sec)
Records: 6  Duplicates: 0  Warnings: 0

mysql>
mysql>
mysql> -- 5. CONTENT_GENRE
Query OK, 0 rows affected (0.002 sec)

mysql> INSERT INTO Content_Genre (content_id, genre_id)
    -> VALUES
    -> (1, 1), (1, 2),
    -> (2, 5), (2, 1),
    -> (3, 2), (3, 1),
    -> (4, 5), (4, 4),
    -> (5, 5), (5, 4),
    -> (6, 4), (6, 6),
    -> (7, 6), (7, 4),
    -> (8, 1), (8, 6);
Query OK, 16 rows affected (0.031 sec)
Records: 16  Duplicates: 0  Warnings: 0

mysql>
mysql>
mysql> -- 6. USER_SUBSCRIPTIONS
Query OK, 0 rows affected (0.002 sec)

mysql> INSERT INTO User_Subscriptions
    -> (user_id, plan_id, start_date, end_date, status)
    -> VALUES
    -> (1, 4, '2026-11-01', '2026-12-01', 'EXPIRED'),
    -> (1, 3, '2026-12-02', '2027-01-01', 'ACTIVE'),
    -> (2, 2, '2026-12-01', '2026-12-31', 'ACTIVE'),
    -> (3, 4, '2026-12-03', '2027-01-02', 'ACTIVE'),
    -> (4, 1, '2026-11-01', '2026-12-01', 'EXPIRED');
Query OK, 5 rows affected (0.044 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql>
mysql>
mysql> -- 7. WATCH_HISTORY
Query OK, 0 rows affected (0.004 sec)

mysql> INSERT INTO Watch_History
    -> (user_id, content_id, watch_time)
    -> VALUES
    -> (1, 2, 150),
    -> (1, 5, 120),
    -> (1, 3, 100),
    -> (2, 4, 55),
    -> (2, 7, 45),
    -> (3, 2, 169),
    -> (3, 1, 60),
    -> (4, 6, 163),
    -> (4, 8, 45),
    -> (5, 3, 90),
    -> (1, 2, 169);
Query OK, 11 rows affected (0.037 sec)
Records: 11  Duplicates: 0  Warnings: 0

mysql>
mysql>
mysql> -- 8. PAYMENTS
Query OK, 0 rows affected (0.003 sec)

mysql> INSERT INTO Payments
    -> (user_id, subscription_id, amount, payment_method, payment_status)
    -> VALUES
    -> (1, 1, 799.00, 'UPI', 'SUCCESS'),
    -> (1, 2, 499.00, 'Card', 'SUCCESS'),
    -> (2, 3, 299.00, 'UPI', 'SUCCESS'),
    -> (3, 4, 799.00, 'Net Banking', 'SUCCESS'),
    -> (4, 5, 149.00, 'Card', 'SUCCESS');
Query OK, 5 rows affected (0.049 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM Users;
+---------+--------------+-----------------+----------+------------+---------------------+----------+
| user_id | full_name    | email           | password | phone      | created_at          | status   |
+---------+--------------+-----------------+----------+------------+---------------------+----------+
|       1 | Rahul Sharma | rahul@gmail.com | rahul123 | 9876543210 | 2026-12-08 12:17:29 | ACTIVE   |
|       2 | Priya Patel  | priya@gmail.com | priya123 | 9876543211 | 2026-12-08 12:17:29 | ACTIVE   |
|       3 | Amit Verma   | amit@gmail.com  | amit123  | 9876543212 | 2026-12-08 12:17:29 | ACTIVE   |
|       4 | Sneha Desai  | sneha@gmail.com | sneha123 | 9876543213 | 2026-12-08 12:17:29 | ACTIVE   |
|       5 | Karan Mehta  | karan@gmail.com | karan123 | 9876543214 | 2026-12-08 12:17:29 | INACTIVE |
+---------+--------------+-----------------+----------+------------+---------------------+----------+
5 rows in set (0.005 sec)

mysql> SELECT * FROM Subscription_Plans;
+---------+-----------+--------+---------------+---------------+
| plan_id | plan_name | price  | duration_days | video_quality |
+---------+-----------+--------+---------------+---------------+
|       1 | Mobile    | 149.00 |            30 | SD            |
|       2 | Basic     | 299.00 |            30 | HD            |
|       3 | Standard  | 499.00 |            30 | Full HD       |
|       4 | Premium   | 799.00 |            30 | 4K            |
+---------+-----------+--------+---------------+---------------+
4 rows in set (0.004 sec)

mysql> SELECT * FROM Content;
+------------+------------------+--------------------------------------+--------------+--------------+------------+----------+------------------+---------------------+
| content_id | title            | description                          | release_year | content_type | age_rating | language | duration_minutes | created_at          |
+------------+------------------+--------------------------------------+--------------+--------------+------------+----------+------------------+---------------------+
|          1 | The Last Kingdom | Historical action drama              |         2022 | Series       | 18+        | English  |               60 | 2026-12-08 12:17:29 |
|          2 | Interstellar     | Science fiction space adventure      |         2014 | Movie        | 13+        | English  |              169 | 2026-12-08 12:17:29 |
|          3 | Dangal           | Sports drama based on wrestling      |         2016 | Movie        | 13+        | Hindi    |              161 | 2026-12-08 12:17:29 |
|          4 | Stranger Things  | Supernatural mystery series          |         2022 | Series       | 16+        | English  |               55 | 2026-12-08 12:17:29 |
|          5 | Inception        | Dream-based science fiction thriller |         2010 | Movie        | 13+        | English  |              148 | 2026-12-08 12:17:29 |
|          6 | Drishyam         | Mystery crime thriller               |         2015 | Movie        | 13+        | Hindi    |              163 | 2026-12-08 12:17:29 |
|          7 | Money Heist      | Crime and heist drama                |         2021 | Series       | 18+        | Spanish  |               50 | 2026-12-08 12:17:29 |
|          8 | The Family Man   | Indian action thriller series        |         2023 | Series       | 16+        | Hindi    |               45 | 2026-12-08 12:17:29 |
+------------+------------------+--------------------------------------+--------------+--------------+------------+----------+------------------+---------------------+
8 rows in set (0.005 sec)

mysql> SELECT * FROM Genres;
+----------+------------+
| genre_id | genre_name |
+----------+------------+
|        1 | Action     |
|        3 | Comedy     |
|        6 | Crime      |
|        2 | Drama      |
|        5 | Sci-Fi     |
|        4 | Thriller   |
+----------+------------+
6 rows in set (0.004 sec)

mysql> SELECT * FROM User_Subscriptions;
+-----------------+---------+---------+------------+------------+---------+
| subscription_id | user_id | plan_id | start_date | end_date   | status  |
+-----------------+---------+---------+------------+------------+---------+
|               1 |       1 |       4 | 2026-11-01 | 2026-12-01 | EXPIRED |
|               2 |       1 |       3 | 2026-12-02 | 2027-01-01 | ACTIVE  |
|               3 |       2 |       2 | 2026-12-01 | 2026-12-31 | ACTIVE  |
|               4 |       3 |       4 | 2026-12-03 | 2027-01-02 | ACTIVE  |
|               5 |       4 |       1 | 2026-11-01 | 2026-12-01 | EXPIRED |
+-----------------+---------+---------+------------+------------+---------+
5 rows in set (0.008 sec)

mysql> SELECT * FROM Content_Genre;
+------------+----------+
| content_id | genre_id |
+------------+----------+
|          1 |        1 |
|          2 |        1 |
|          3 |        1 |
|          8 |        1 |
|          1 |        2 |
|          3 |        2 |
|          4 |        4 |
|          5 |        4 |
|          6 |        4 |
|          7 |        4 |
|          2 |        5 |
|          4 |        5 |
|          5 |        5 |
|          6 |        6 |
|          7 |        6 |
|          8 |        6 |
+------------+----------+
16 rows in set (0.004 sec)

mysql> SELECT * FROM Watch_History;
+------------+---------+------------+------------+---------------------+
| history_id | user_id | content_id | watch_time | watched_at          |
+------------+---------+------------+------------+---------------------+
|          1 |       1 |          2 |        150 | 2026-12-08 12:17:29 |
|          2 |       1 |          5 |        120 | 2026-12-08 12:17:29 |
|          3 |       1 |          3 |        100 | 2026-12-08 12:17:29 |
|          4 |       2 |          4 |         55 | 2026-12-08 12:17:29 |
|          5 |       2 |          7 |         45 | 2026-12-08 12:17:29 |
|          6 |       3 |          2 |        169 | 2026-12-08 12:17:29 |
|          7 |       3 |          1 |         60 | 2026-12-08 12:17:29 |
|          8 |       4 |          6 |        163 | 2026-12-08 12:17:29 |
|          9 |       4 |          8 |         45 | 2026-12-08 12:17:29 |
|         10 |       5 |          3 |         90 | 2026-12-08 12:17:29 |
|         11 |       1 |          2 |        169 | 2026-12-08 12:17:29 |
+------------+---------+------------+------------+---------------------+
11 rows in set (0.004 sec)

mysql> SELECT * FROM Payments;
+------------+---------+-----------------+--------+----------------+----------------+---------------------+
| payment_id | user_id | subscription_id | amount | payment_method | payment_status | payment_date        |
+------------+---------+-----------------+--------+----------------+----------------+---------------------+
|          1 |       1 |               1 | 799.00 | UPI            | SUCCESS        | 2026-12-08 12:17:29 |
|          2 |       1 |               2 | 499.00 | Card           | SUCCESS        | 2026-12-08 12:17:29 |
|          3 |       2 |               3 | 299.00 | UPI            | SUCCESS        | 2026-12-08 12:17:29 |
|          4 |       3 |               4 | 799.00 | Net Banking    | SUCCESS        | 2026-12-08 12:17:29 |
|          5 |       4 |               5 | 149.00 | Card           | SUCCESS        | 2026-12-08 12:17:29 |
+------------+---------+-----------------+--------+----------------+----------------+---------------------+
5 rows in set (0.008 sec)

mysql> INSERT INTO Users (full_name, email, password, phone)
    -> VALUES ('Arjun Kapoor', 'arjun@gmail.com', 'arjun123', '9876543215');
Query OK, 1 row affected (0.027 sec)

mysql> select * from Users;
+---------+--------------+-----------------+----------+------------+---------------------+----------+
| user_id | full_name    | email           | password | phone      | created_at          | status   |
+---------+--------------+-----------------+----------+------------+---------------------+----------+
|       1 | Rahul Sharma | rahul@gmail.com | rahul123 | 9876543210 | 2026-12-08 12:17:29 | ACTIVE   |
|       2 | Priya Patel  | priya@gmail.com | priya123 | 9876543211 | 2026-12-08 12:17:29 | ACTIVE   |
|       3 | Amit Verma   | amit@gmail.com  | amit123  | 9876543212 | 2026-12-08 12:17:29 | ACTIVE   |
|       4 | Sneha Desai  | sneha@gmail.com | sneha123 | 9876543213 | 2026-12-08 12:17:29 | ACTIVE   |
|       5 | Karan Mehta  | karan@gmail.com | karan123 | 9876543214 | 2026-12-08 12:17:29 | INACTIVE |
|       6 | Arjun Kapoor | arjun@gmail.com | arjun123 | 9876543215 | 2026-12-08 12:18:29 | ACTIVE   |
+---------+--------------+-----------------+----------+------------+---------------------+----------+
6 rows in set (0.007 sec)

mysql> UPDATE Users
    -> SET full_name = 'Rahul Sharma',
    ->     phone = '9999999999'
    -> WHERE user_id = 1;
Query OK, 1 row affected (0.057 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM Users WHERE user_id = 1;
+---------+--------------+-----------------+----------+------------+---------------------+--------+
| user_id | full_name    | email           | password | phone      | created_at          | status |
+---------+--------------+-----------------+----------+------------+---------------------+--------+
|       1 | Rahul Sharma | rahul@gmail.com | rahul123 | 9999999999 | 2026-12-08 12:17:29 | ACTIVE |
+---------+--------------+-----------------+----------+------------+---------------------+--------+
1 row in set (0.005 sec)

mysql> DELETE FROM Users
    -> WHERE user_id = 6;
Query OK, 1 row affected (0.040 sec)

mysql> SELECT * FROM Users;
+---------+--------------+-----------------+----------+------------+---------------------+----------+
| user_id | full_name    | email           | password | phone      | created_at          | status   |
+---------+--------------+-----------------+----------+------------+---------------------+----------+
|       1 | Rahul Sharma | rahul@gmail.com | rahul123 | 9999999999 | 2026-12-08 12:17:29 | ACTIVE   |
|       2 | Priya Patel  | priya@gmail.com | priya123 | 9876543211 | 2026-12-08 12:17:29 | ACTIVE   |
|       3 | Amit Verma   | amit@gmail.com  | amit123  | 9876543212 | 2026-12-08 12:17:29 | ACTIVE   |
|       4 | Sneha Desai  | sneha@gmail.com | sneha123 | 9876543213 | 2026-12-08 12:17:29 | ACTIVE   |
|       5 | Karan Mehta  | karan@gmail.com | karan123 | 9876543214 | 2026-12-08 12:17:29 | INACTIVE |
+---------+--------------+-----------------+----------+------------+---------------------+----------+
5 rows in set (0.006 sec)

mysql> SELECT * FROM Users
    -> WHERE status = 'ACTIVE';
+---------+--------------+-----------------+----------+------------+---------------------+--------+
| user_id | full_name    | email           | password | phone      | created_at          | status |
+---------+--------------+-----------------+----------+------------+---------------------+--------+
|       1 | Rahul Sharma | rahul@gmail.com | rahul123 | 9999999999 | 2026-12-08 12:17:29 | ACTIVE |
|       2 | Priya Patel  | priya@gmail.com | priya123 | 9876543211 | 2026-12-08 12:17:29 | ACTIVE |
|       3 | Amit Verma   | amit@gmail.com  | amit123  | 9876543212 | 2026-12-08 12:17:29 | ACTIVE |
|       4 | Sneha Desai  | sneha@gmail.com | sneha123 | 9876543213 | 2026-12-08 12:17:29 | ACTIVE |
+---------+--------------+-----------------+----------+------------+---------------------+--------+
4 rows in set (0.007 sec)

mysql> SELECT COUNT(*) AS email_count
    -> FROM Users
    -> WHERE email = 'rahul@gmail.com';
+-------------+
| email_count |
+-------------+
|           1 |
+-------------+
1 row in set (0.006 sec)

mysql> INSERT INTO Users (full_name, email, password)
    -> VALUES ('Test User', 'rahul@gmail.com', 'test123');
ERROR 1062 (23000): Duplicate entry 'rahul@gmail.com' for key 'users.email'
mysql> SELECT COUNT(*) AS total_users
    -> FROM Users;
+-------------+
| total_users |
+-------------+
|           5 |
+-------------+
1 row in set (0.009 sec)

mysql>
mysql> ALTER TABLE Content
    -> ADD rating DECIMAL(3,1) DEFAULT 0.0;
Query OK, 0 rows affected (0.250 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql>
mysql> UPDATE Content SET rating = 8.5 WHERE content_id = 1;
Query OK, 1 row affected (0.040 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE Content SET rating = 8.7 WHERE content_id = 2;
Query OK, 1 row affected (0.016 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE Content SET rating = 8.3 WHERE content_id = 3;
Query OK, 1 row affected (0.021 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE Content SET rating = 8.9 WHERE content_id = 4;
Query OK, 1 row affected (0.021 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE Content SET rating = 8.8 WHERE content_id = 5;
Query OK, 1 row affected (0.014 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE Content SET rating = 8.2 WHERE content_id = 6;
Query OK, 1 row affected (0.015 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE Content SET rating = 8.4 WHERE content_id = 7;
Query OK, 1 row affected (0.016 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE Content SET rating = 8.6 WHERE content_id = 8;
Query OK, 1 row affected (0.014 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> DELIMITER //
mysql>
mysql> CREATE PROCEDURE AddContent(
    ->     IN p_title VARCHAR(200),
    ->     IN p_description TEXT,
    ->     IN p_release_year INT,
    ->     IN p_content_type VARCHAR(20),
    ->     IN p_age_rating VARCHAR(10),
    ->     IN p_language VARCHAR(50),
    ->     IN p_duration_minutes INT,
    ->     IN p_rating DECIMAL(3,1)
    -> )
    -> BEGIN
    ->     INSERT INTO Content (
    ->         title, description, release_year,
    ->         content_type, age_rating, language,
    ->         duration_minutes, rating
    ->     )
    ->     VALUES (
    ->         p_title, p_description, p_release_year,
    ->         p_content_type, p_age_rating, p_language,
    ->         p_duration_minutes, p_rating
    ->     );
    -> END //
Query OK, 0 rows affected (0.140 sec)

mysql>
mysql> DELIMITER ;
mysql>
mysql>
mysql> CALL AddContent(
    ->     'Avatar',
    ->     'Science fiction adventure film',
    ->     2009,
    ->     'Movie',
    ->     '13+',
    ->     'English',
    ->     162,
    ->     7.9
    -> );
Query OK, 1 row affected (0.078 sec)

mysql> SELECT * FROM Content;
+------------+------------------+--------------------------------------+--------------+--------------+------------+----------+------------------+---------------------+--------+
| content_id | title            | description                          | release_year | content_type | age_rating | language | duration_minutes | created_at          | rating |
+------------+------------------+--------------------------------------+--------------+--------------+------------+----------+------------------+---------------------+--------+
|          1 | The Last Kingdom | Historical action drama              |         2022 | Series       | 18+        | English  |               60 | 2026-12-08 12:17:29 |    8.5 |
|          2 | Interstellar     | Science fiction space adventure      |         2014 | Movie        | 13+        | English  |              169 | 2026-12-08 12:17:29 |    8.7 |
|          3 | Dangal           | Sports drama based on wrestling      |         2016 | Movie        | 13+        | Hindi    |              161 | 2026-12-08 12:17:29 |    8.3 |
|          4 | Stranger Things  | Supernatural mystery series          |         2022 | Series       | 16+        | English  |               55 | 2026-12-08 12:17:29 |    8.9 |
|          5 | Inception        | Dream-based science fiction thriller |         2010 | Movie        | 13+        | English  |              148 | 2026-12-08 12:17:29 |    8.8 |
|          6 | Drishyam         | Mystery crime thriller               |         2015 | Movie        | 13+        | Hindi    |              163 | 2026-12-08 12:17:29 |    8.2 |
|          7 | Money Heist      | Crime and heist drama                |         2021 | Series       | 18+        | Spanish  |               50 | 2026-12-08 12:17:29 |    8.4 |
|          8 | The Family Man   | Indian action thriller series        |         2023 | Series       | 16+        | Hindi    |               45 | 2026-12-08 12:17:29 |    8.6 |
|          9 | Avatar           | Science fiction adventure film       |         2009 | Movie        | 13+        | English  |              162 | 2026-12-08 12:26:54 |    7.9 |
+------------+------------------+--------------------------------------+--------------+--------------+------------+----------+------------------+---------------------+--------+
9 rows in set (0.007 sec)

mysql> UPDATE Content
    -> SET rating = 8.0,
    ->     description = 'Science fiction adventure movie'
    -> WHERE title = 'Avatar';
Query OK, 1 row affected (0.288 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM Content WHERE title = 'Avatar';
+------------+--------+---------------------------------+--------------+--------------+------------+----------+------------------+---------------------+--------+
| content_id | title  | description                     | release_year | content_type | age_rating | language | duration_minutes | created_at          | rating |
+------------+--------+---------------------------------+--------------+--------------+------------+----------+------------------+---------------------+--------+
|          9 | Avatar | Science fiction adventure movie |         2009 | Movie        | 13+        | English  |              162 | 2026-12-08 12:26:54 |    8.0 |
+------------+--------+---------------------------------+--------------+--------------+------------+----------+------------------+---------------------+--------+
1 row in set (0.004 sec)

mysql> DELETE FROM Content
    -> WHERE title = 'Avatar';
Query OK, 1 row affected (0.050 sec)

mysql> SELECT content_id, title, release_year, content_type, rating
    -> FROM Content
    -> ORDER BY rating DESC;
+------------+------------------+--------------+--------------+--------+
| content_id | title            | release_year | content_type | rating |
+------------+------------------+--------------+--------------+--------+
|          4 | Stranger Things  |         2022 | Series       |    8.9 |
|          5 | Inception        |         2010 | Movie        |    8.8 |
|          2 | Interstellar     |         2014 | Movie        |    8.7 |
|          8 | The Family Man   |         2023 | Series       |    8.6 |
|          1 | The Last Kingdom |         2022 | Series       |    8.5 |
|          7 | Money Heist      |         2021 | Series       |    8.4 |
|          3 | Dangal           |         2016 | Movie        |    8.3 |
|          6 | Drishyam         |         2015 | Movie        |    8.2 |
+------------+------------------+--------------+--------------+--------+
8 rows in set (0.007 sec)

mysql> CREATE VIEW High_Rated_Content AS
    -> SELECT
    ->     content_id,
    ->     title,
    ->     release_year,
    ->     content_type,
    ->     rating
    -> FROM Content
    -> WHERE rating >= 8.5;
Query OK, 0 rows affected (0.324 sec)

mysql> SELECT * FROM High_Rated_Content;
+------------+------------------+--------------+--------------+--------+
| content_id | title            | release_year | content_type | rating |
+------------+------------------+--------------+--------------+--------+
|          1 | The Last Kingdom |         2022 | Series       |    8.5 |
|          2 | Interstellar     |         2014 | Movie        |    8.7 |
|          4 | Stranger Things  |         2022 | Series       |    8.9 |
|          5 | Inception        |         2010 | Movie        |    8.8 |
|          8 | The Family Man   |         2023 | Series       |    8.6 |
+------------+------------------+--------------+--------------+--------+
5 rows in set (0.050 sec)

mysql> SELECT *
    -> FROM Content
    -> WHERE release_year > (
    ->     SELECT AVG(release_year)
    ->     FROM Content
    -> );
+------------+------------------+-------------------------------+--------------+--------------+------------+----------+------------------+---------------------+--------+
| content_id | title            | description                   | release_year | content_type | age_rating | language | duration_minutes | created_at          | rating |
+------------+------------------+-------------------------------+--------------+--------------+------------+----------+------------------+---------------------+--------+
|          1 | The Last Kingdom | Historical action drama       |         2022 | Series       | 18+        | English  |               60 | 2026-12-08 12:17:29 |    8.5 |
|          4 | Stranger Things  | Supernatural mystery series   |         2022 | Series       | 16+        | English  |               55 | 2026-12-08 12:17:29 |    8.9 |
|          7 | Money Heist      | Crime and heist drama         |         2021 | Series       | 18+        | Spanish  |               50 | 2026-12-08 12:17:29 |    8.4 |
|          8 | The Family Man   | Indian action thriller series |         2023 | Series       | 16+        | Hindi    |               45 | 2026-12-08 12:17:29 |    8.6 |
+------------+------------------+-------------------------------+--------------+--------------+------------+----------+------------------+---------------------+--------+
4 rows in set (0.033 sec)

mysql>
mysql> DELIMITER //
mysql>
mysql> CREATE PROCEDURE AddSubscriptionPlan(
    ->     IN p_plan_name VARCHAR(50),
    ->     IN p_price DECIMAL(8,2),
    ->     IN p_duration_days INT,
    ->     IN p_video_quality VARCHAR(20)
    -> )
    -> BEGIN
    ->     INSERT INTO Subscription_Plans
    ->     (plan_name, price, duration_days, video_quality)
    ->     VALUES
    ->     (p_plan_name, p_price, p_duration_days, p_video_quality);
    -> END //
Query OK, 0 rows affected (0.055 sec)

mysql>
mysql> DELIMITER ;
mysql>
mysql> CALL AddSubscriptionPlan(
    ->     'Family',
    ->     999.00,
    ->     30,
    ->     '4K'
    -> );
Query OK, 1 row affected (0.375 sec)

mysql> SELECT * FROM Subscription_Plans;
+---------+-----------+--------+---------------+---------------+
| plan_id | plan_name | price  | duration_days | video_quality |
+---------+-----------+--------+---------------+---------------+
|       1 | Mobile    | 149.00 |            30 | SD            |
|       2 | Basic     | 299.00 |            30 | HD            |
|       3 | Standard  | 499.00 |            30 | Full HD       |
|       4 | Premium   | 799.00 |            30 | 4K            |
|       5 | Family    | 999.00 |            30 | 4K            |
+---------+-----------+--------+---------------+---------------+
5 rows in set (0.004 sec)

mysql> UPDATE Subscription_Plans
    -> SET price = 349.00,
    ->     video_quality = 'Full HD'
    -> WHERE plan_name = 'Basic';
Query OK, 1 row affected (0.307 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM Subscription_Plans
    -> WHERE plan_name = 'Basic';
+---------+-----------+--------+---------------+---------------+
| plan_id | plan_name | price  | duration_days | video_quality |
+---------+-----------+--------+---------------+---------------+
|       2 | Basic     | 349.00 |            30 | Full HD       |
+---------+-----------+--------+---------------+---------------+
1 row in set (0.007 sec)

mysql> SELECT COUNT(*) AS total_plans
    -> FROM Subscription_Plans;
+-------------+
| total_plans |
+-------------+
|           5 |
+-------------+
1 row in set (0.009 sec)

mysql> SHOW CREATE TABLE Subscription_Plans;
+--------------------+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| Table              | Create Table                                                                                                                           |
+--------------------+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| Subscription_Plans | CREATE TABLE `subscription_plans` (
  `plan_id` int NOT NULL AUTO_INCREMENT,
  `plan_name` varchar(50) NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `duration_days` int NOT NULL,
  `video_quality` varchar(20) NOT NULL,
  PRIMARY KEY (`plan_id`),
  UNIQUE KEY `plan_name` (`plan_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci |
+--------------------+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
1 row in set (0.270 sec)

mysql> INSERT INTO Subscription_Plans
    -> (plan_name, price, duration_days, video_quality)
    -> VALUES
    -> ('Premium', 599.00, 30, 'HD');
ERROR 1062 (23000): Duplicate entry 'Premium' for key 'subscription_plans.plan_name'
mysql> INSERT INTO User_Subscriptions
    -> (user_id, plan_id, start_date, end_date, status)
    -> VALUES
    -> (1, 5, '2026-12-08', '2027-01-07', 'ACTIVE');
Query OK, 1 row affected (0.273 sec)

mysql> SELECT * FROM User_Subscriptions;
+-----------------+---------+---------+------------+------------+---------+
| subscription_id | user_id | plan_id | start_date | end_date   | status  |
+-----------------+---------+---------+------------+------------+---------+
|               1 |       1 |       4 | 2026-11-01 | 2026-12-01 | EXPIRED |
|               2 |       1 |       3 | 2026-12-02 | 2027-01-01 | ACTIVE  |
|               3 |       2 |       2 | 2026-12-01 | 2026-12-31 | ACTIVE  |
|               4 |       3 |       4 | 2026-12-03 | 2027-01-02 | ACTIVE  |
|               5 |       4 |       1 | 2026-11-01 | 2026-12-01 | EXPIRED |
|               6 |       1 |       5 | 2026-12-08 | 2027-01-07 | ACTIVE  |
+-----------------+---------+---------+------------+------------+---------+
6 rows in set (0.007 sec)

mysql> SELECT
    ->     u.user_id,
    ->     u.full_name,
    ->     u.email,
    ->     sp.plan_name,
    ->     sp.price,
    ->     us.start_date,
    ->     us.end_date,
    ->     us.status
    -> FROM Users u
    -> INNER JOIN User_Subscriptions us
    ->     ON u.user_id = us.user_id
    -> INNER JOIN Subscription_Plans sp
    ->     ON us.plan_id = sp.plan_id;
+---------+--------------+-----------------+-----------+--------+------------+------------+---------+
| user_id | full_name    | email           | plan_name | price  | start_date | end_date   | status  |
+---------+--------------+-----------------+-----------+--------+------------+------------+---------+
|       1 | Rahul Sharma | rahul@gmail.com | Premium   | 799.00 | 2026-11-01 | 2026-12-01 | EXPIRED |
|       1 | Rahul Sharma | rahul@gmail.com | Standard  | 499.00 | 2026-12-02 | 2027-01-01 | ACTIVE  |
|       2 | Priya Patel  | priya@gmail.com | Basic     | 349.00 | 2026-12-01 | 2026-12-31 | ACTIVE  |
|       3 | Amit Verma   | amit@gmail.com  | Premium   | 799.00 | 2026-12-03 | 2027-01-02 | ACTIVE  |
|       4 | Sneha Desai  | sneha@gmail.com | Mobile    | 149.00 | 2026-11-01 | 2026-12-01 | EXPIRED |
|       1 | Rahul Sharma | rahul@gmail.com | Family    | 999.00 | 2026-12-08 | 2027-01-07 | ACTIVE  |
+---------+--------------+-----------------+-----------+--------+------------+------------+---------+
6 rows in set (0.008 sec)

mysql> SELECT
    ->     u.full_name,
    ->     u.email,
    ->     sp.plan_name,
    ->     us.start_date,
    ->     us.end_date
    -> FROM Users u
    -> INNER JOIN User_Subscriptions us
    ->     ON u.user_id = us.user_id
    -> INNER JOIN Subscription_Plans sp
    ->     ON us.plan_id = sp.plan_id
    -> WHERE us.status = 'ACTIVE'
    -> AND CURDATE() BETWEEN us.start_date AND us.end_date;
+--------------+-----------------+-----------+------------+------------+
| full_name    | email           | plan_name | start_date | end_date   |
+--------------+-----------------+-----------+------------+------------+
| Rahul Sharma | rahul@gmail.com | Standard  | 2026-12-02 | 2027-01-01 |
| Priya Patel  | priya@gmail.com | Basic     | 2026-12-01 | 2026-12-31 |
| Amit Verma   | amit@gmail.com  | Premium   | 2026-12-03 | 2027-01-02 |
| Rahul Sharma | rahul@gmail.com | Family    | 2026-12-08 | 2027-01-07 |
+--------------+-----------------+-----------+------------+------------+
4 rows in set (0.073 sec)

mysql> SELECT
    ->     sp.plan_name,
    ->     COUNT(us.user_id) AS total_users
    -> FROM Subscription_Plans sp
    -> LEFT JOIN User_Subscriptions us
    ->     ON sp.plan_id = us.plan_id
    -> GROUP BY sp.plan_id, sp.plan_name;
+-----------+-------------+
| plan_name | total_users |
+-----------+-------------+
| Basic     |           1 |
| Family    |           1 |
| Mobile    |           1 |
| Premium   |           2 |
| Standard  |           1 |
+-----------+-------------+
5 rows in set (0.244 sec)

mysql> SELECT
    ->     sp.plan_name,
    ->     COUNT(us.user_id) AS total_users
    -> FROM Subscription_Plans sp
    -> INNER JOIN User_Subscriptions us
    ->     ON sp.plan_id = us.plan_id
    -> GROUP BY sp.plan_id, sp.plan_name
    -> HAVING COUNT(us.user_id) > 10;
Empty set (0.010 sec)

mysql>
mysql> DELIMITER //
mysql>
mysql> CREATE FUNCTION CheckSubscriptionStatus(
    ->     p_subscription_id INT
    -> )
    -> RETURNS VARCHAR(20)
    -> DETERMINISTIC
    -> READS SQL DATA
    -> BEGIN
    ->     DECLARE v_status VARCHAR(20);
    ->     DECLARE v_start_date DATE;
    ->     DECLARE v_end_date DATE;
    ->
    ->     SELECT status, start_date, end_date
    ->     INTO v_status, v_start_date, v_end_date
    ->     FROM User_Subscriptions
    ->     WHERE subscription_id = p_subscription_id;
    ->
    ->     IF v_status = 'ACTIVE'
    ->        AND CURDATE() BETWEEN v_start_date AND v_end_date THEN
    ->         RETURN 'ACTIVE';
    ->     ELSE
    ->         RETURN 'INACTIVE';
    ->     END IF;
    -> END //
Query OK, 0 rows affected (0.352 sec)

mysql>
mysql> DELIMITER ;
mysql>
mysql> SELECT CheckSubscriptionStatus(2) AS subscription_status;
+---------------------+
| subscription_status |
+---------------------+
| ACTIVE              |
+---------------------+
1 row in set (0.018 sec)

mysql> SELECT
    ->     subscription_id,
    ->     CheckSubscriptionStatus(subscription_id) AS subscription_status
    -> FROM User_Subscriptions;
+-----------------+---------------------+
| subscription_id | subscription_status |
+-----------------+---------------------+
|               1 | INACTIVE            |
|               2 | ACTIVE              |
|               6 | ACTIVE              |
|               3 | ACTIVE              |
|               4 | ACTIVE              |
|               5 | INACTIVE            |
+-----------------+---------------------+
6 rows in set (0.010 sec)

mysql>
mysql> DELIMITER //
mysql>
mysql> CREATE PROCEDURE AddWatchHistory(
    ->     IN p_user_id INT,
    ->     IN p_content_id INT,
    ->     IN p_watch_time INT
    -> )
    -> BEGIN
    ->     INSERT INTO Watch_History
    ->     (user_id, content_id, watch_time)
    ->     VALUES
    ->     (p_user_id, p_content_id, p_watch_time);
    -> END //
Query OK, 0 rows affected (0.303 sec)

mysql>
mysql> DELIMITER ;
mysql>
mysql> CALL AddWatchHistory(2, 2, 169);
Query OK, 1 row affected (0.291 sec)

mysql> SELECT * FROM Watch_History;
+------------+---------+------------+------------+---------------------+
| history_id | user_id | content_id | watch_time | watched_at          |
+------------+---------+------------+------------+---------------------+
|          1 |       1 |          2 |        150 | 2026-12-08 12:17:29 |
|          2 |       1 |          5 |        120 | 2026-12-08 12:17:29 |
|          3 |       1 |          3 |        100 | 2026-12-08 12:17:29 |
|          4 |       2 |          4 |         55 | 2026-12-08 12:17:29 |
|          5 |       2 |          7 |         45 | 2026-12-08 12:17:29 |
|          6 |       3 |          2 |        169 | 2026-12-08 12:17:29 |
|          7 |       3 |          1 |         60 | 2026-12-08 12:17:29 |
|          8 |       4 |          6 |        163 | 2026-12-08 12:17:29 |
|          9 |       4 |          8 |         45 | 2026-12-08 12:17:29 |
|         10 |       5 |          3 |         90 | 2026-12-08 12:17:29 |
|         11 |       1 |          2 |        169 | 2026-12-08 12:17:29 |
|         12 |       2 |          2 |        169 | 2026-12-08 12:38:37 |
+------------+---------+------------+------------+---------------------+
12 rows in set (0.004 sec)

mysql> SELECT
    ->     u.user_id,
    ->     u.full_name,
    ->     c.title,
    ->     c.content_type,
    ->     wh.watch_time,
    ->     wh.watched_at
    -> FROM Users u
    -> INNER JOIN Watch_History wh
    ->     ON u.user_id = wh.user_id
    -> INNER JOIN Content c
    ->     ON wh.content_id = c.content_id
    -> WHERE u.user_id = 1
    -> ORDER BY wh.watched_at DESC;
+---------+--------------+--------------+--------------+------------+---------------------+
| user_id | full_name    | title        | content_type | watch_time | watched_at          |
+---------+--------------+--------------+--------------+------------+---------------------+
|       1 | Rahul Sharma | Interstellar | Movie        |        150 | 2026-12-08 12:17:29 |
|       1 | Rahul Sharma | Inception    | Movie        |        120 | 2026-12-08 12:17:29 |
|       1 | Rahul Sharma | Dangal       | Movie        |        100 | 2026-12-08 12:17:29 |
|       1 | Rahul Sharma | Interstellar | Movie        |        169 | 2026-12-08 12:17:29 |
+---------+--------------+--------------+--------------+------------+---------------------+
4 rows in set (0.261 sec)

mysql> SELECT
    ->     c.content_id,
    ->     c.title,
    ->     COUNT(wh.history_id) AS total_views
    -> FROM Content c
    -> LEFT JOIN Watch_History wh
    ->     ON c.content_id = wh.content_id
    -> GROUP BY c.content_id, c.title;
+------------+------------------+-------------+
| content_id | title            | total_views |
+------------+------------------+-------------+
|          1 | The Last Kingdom |           1 |
|          2 | Interstellar     |           4 |
|          3 | Dangal           |           2 |
|          4 | Stranger Things  |           1 |
|          5 | Inception        |           1 |
|          6 | Drishyam         |           1 |
|          7 | Money Heist      |           1 |
|          8 | The Family Man   |           1 |
+------------+------------------+-------------+
8 rows in set (0.013 sec)

mysql> SELECT
    ->     c.title,
    ->     COUNT(wh.history_id) AS total_views
    -> FROM Content c
    -> INNER JOIN Watch_History wh
    ->     ON c.content_id = wh.content_id
    -> GROUP BY c.content_id, c.title
    -> ORDER BY total_views DESC;
+------------------+-------------+
| title            | total_views |
+------------------+-------------+
| Interstellar     |           4 |
| Dangal           |           2 |
| The Last Kingdom |           1 |
| Stranger Things  |           1 |
| Inception        |           1 |
| Drishyam         |           1 |
| Money Heist      |           1 |
| The Family Man   |           1 |
+------------------+-------------+
8 rows in set (0.007 sec)

mysql> SELECT
    ->     c.title,
    ->     COUNT(wh.history_id) AS total_views
    -> FROM Content c
    -> INNER JOIN Watch_History wh
    ->     ON c.content_id = wh.content_id
    -> GROUP BY c.content_id, c.title
    -> ORDER BY total_views DESC
    -> LIMIT 1;
+--------------+-------------+
| title        | total_views |
+--------------+-------------+
| Interstellar |           4 |
+--------------+-------------+
1 row in set (0.011 sec)

mysql> SELECT
    ->     u.full_name,
    ->     u.email,
    ->     c.title,
    ->     c.content_type,
    ->     c.language,
    ->     wh.watch_time,
    ->     wh.watched_at
    -> FROM Watch_History wh
    -> INNER JOIN Users u
    ->     ON wh.user_id = u.user_id
    -> INNER JOIN Content c
    ->     ON wh.content_id = c.content_id
    -> ORDER BY wh.watched_at DESC;
+--------------+-----------------+------------------+--------------+----------+------------+---------------------+
| full_name    | email           | title            | content_type | language | watch_time | watched_at          |
+--------------+-----------------+------------------+--------------+----------+------------+---------------------+
| Priya Patel  | priya@gmail.com | Interstellar     | Movie        | English  |        169 | 2026-12-08 12:38:37 |
| Rahul Sharma | rahul@gmail.com | Interstellar     | Movie        | English  |        150 | 2026-12-08 12:17:29 |
| Rahul Sharma | rahul@gmail.com | Inception        | Movie        | English  |        120 | 2026-12-08 12:17:29 |
| Rahul Sharma | rahul@gmail.com | Dangal           | Movie        | Hindi    |        100 | 2026-12-08 12:17:29 |
| Rahul Sharma | rahul@gmail.com | Interstellar     | Movie        | English  |        169 | 2026-12-08 12:17:29 |
| Priya Patel  | priya@gmail.com | Stranger Things  | Series       | English  |         55 | 2026-12-08 12:17:29 |
| Priya Patel  | priya@gmail.com | Money Heist      | Series       | Spanish  |         45 | 2026-12-08 12:17:29 |
| Amit Verma   | amit@gmail.com  | Interstellar     | Movie        | English  |        169 | 2026-12-08 12:17:29 |
| Amit Verma   | amit@gmail.com  | The Last Kingdom | Series       | English  |         60 | 2026-12-08 12:17:29 |
| Sneha Desai  | sneha@gmail.com | Drishyam         | Movie        | Hindi    |        163 | 2026-12-08 12:17:29 |
| Sneha Desai  | sneha@gmail.com | The Family Man   | Series       | Hindi    |         45 | 2026-12-08 12:17:29 |
| Karan Mehta  | karan@gmail.com | Dangal           | Movie        | Hindi    |         90 | 2026-12-08 12:17:29 |
+--------------+-----------------+------------------+--------------+----------+------------+---------------------+
12 rows in set (0.012 sec)

mysql>
mysql> DELIMITER //
mysql>
mysql> CREATE PROCEDURE RecordPayment(
    ->     IN p_user_id INT,
    ->     IN p_subscription_id INT,
    ->     IN p_amount DECIMAL(8,2),
    ->     IN p_payment_method VARCHAR(50)
    -> )
    -> BEGIN
    ->     INSERT INTO Payments (
    ->         user_id,
    ->         subscription_id,
    ->         amount,
    ->         payment_method,
    ->         payment_status
    ->     )
    ->     VALUES (
    ->         p_user_id,
    ->         p_subscription_id,
    ->         p_amount,
    ->         p_payment_method,
    ->         'SUCCESS'
    ->     );
    -> END //
Query OK, 0 rows affected (0.316 sec)

mysql>
mysql> DELIMITER ;
mysql>
mysql> CALL RecordPayment(2, 3, 299.00, 'UPI');
Query OK, 1 row affected (0.301 sec)

mysql> SELECT * FROM Payments;
+------------+---------+-----------------+--------+----------------+----------------+---------------------+
| payment_id | user_id | subscription_id | amount | payment_method | payment_status | payment_date        |
+------------+---------+-----------------+--------+----------------+----------------+---------------------+
|          1 |       1 |               1 | 799.00 | UPI            | SUCCESS        | 2026-12-08 12:17:29 |
|          2 |       1 |               2 | 499.00 | Card           | SUCCESS        | 2026-12-08 12:17:29 |
|          3 |       2 |               3 | 299.00 | UPI            | SUCCESS        | 2026-12-08 12:17:29 |
|          4 |       3 |               4 | 799.00 | Net Banking    | SUCCESS        | 2026-12-08 12:17:29 |
|          5 |       4 |               5 | 149.00 | Card           | SUCCESS        | 2026-12-08 12:17:29 |
|          6 |       2 |               3 | 299.00 | UPI            | SUCCESS        | 2026-12-08 12:40:04 |
+------------+---------+-----------------+--------+----------------+----------------+---------------------+
6 rows in set (0.009 sec)

mysql> SELECT
    ->     p.payment_id,
    ->     u.full_name,
    ->     u.email,
    ->     us.subscription_id,
    ->     sp.plan_name,
    ->     p.amount,
    ->     p.payment_method,
    ->     p.payment_status,
    ->     p.payment_date
    -> FROM Payments p
    -> INNER JOIN Users u
    ->     ON p.user_id = u.user_id
    -> INNER JOIN User_Subscriptions us
    ->     ON p.subscription_id = us.subscription_id
    -> INNER JOIN Subscription_Plans sp
    ->     ON us.plan_id = sp.plan_id
    -> ORDER BY p.payment_date DESC;
+------------+--------------+-----------------+-----------------+-----------+--------+----------------+----------------+---------------------+
| payment_id | full_name    | email           | subscription_id | plan_name | amount | payment_method | payment_status | payment_date        |
+------------+--------------+-----------------+-----------------+-----------+--------+----------------+----------------+---------------------+
|          6 | Priya Patel  | priya@gmail.com |               3 | Basic     | 299.00 | UPI            | SUCCESS        | 2026-12-08 12:40:04 |
|          1 | Rahul Sharma | rahul@gmail.com |               1 | Premium   | 799.00 | UPI            | SUCCESS        | 2026-12-08 12:17:29 |
|          2 | Rahul Sharma | rahul@gmail.com |               2 | Standard  | 499.00 | Card           | SUCCESS        | 2026-12-08 12:17:29 |
|          3 | Priya Patel  | priya@gmail.com |               3 | Basic     | 299.00 | UPI            | SUCCESS        | 2026-12-08 12:17:29 |
|          4 | Amit Verma   | amit@gmail.com  |               4 | Premium   | 799.00 | Net Banking    | SUCCESS        | 2026-12-08 12:17:29 |
|          5 | Sneha Desai  | sneha@gmail.com |               5 | Mobile    | 149.00 | Card           | SUCCESS        | 2026-12-08 12:17:29 |
+------------+--------------+-----------------+-----------------+-----------+--------+----------------+----------------+---------------------+
6 rows in set (0.007 sec)

mysql> SELECT
    ->     SUM(amount) AS total_revenue
    -> FROM Payments
    -> WHERE payment_status = 'SUCCESS';
+---------------+
| total_revenue |
+---------------+
|       2844.00 |
+---------------+
1 row in set (0.008 sec)

mysql> SELECT
    ->     sp.plan_name,
    ->     SUM(p.amount) AS total_revenue
    -> FROM Payments p
    -> INNER JOIN User_Subscriptions us
    ->     ON p.subscription_id = us.subscription_id
    -> INNER JOIN Subscription_Plans sp
    ->     ON us.plan_id = sp.plan_id
    -> WHERE p.payment_status = 'SUCCESS'
    -> GROUP BY sp.plan_id, sp.plan_name
    -> ORDER BY total_revenue DESC;
+-----------+---------------+
| plan_name | total_revenue |
+-----------+---------------+
| Premium   |       1598.00 |
| Basic     |        598.00 |
| Standard  |        499.00 |
| Mobile    |        149.00 |
+-----------+---------------+
4 rows in set (0.011 sec)

mysql> SELECT
    ->     u.user_id,
    ->     u.full_name,
    ->     p.amount,
    ->     p.payment_method
    -> FROM Users u
    -> INNER JOIN Payments p
    ->     ON u.user_id = p.user_id
    -> WHERE p.amount > (
    ->     SELECT AVG(amount)
    ->     FROM Payments
    ->     WHERE payment_status = 'SUCCESS'
    -> )
    -> AND p.payment_status = 'SUCCESS';
+---------+--------------+--------+----------------+
| user_id | full_name    | amount | payment_method |
+---------+--------------+--------+----------------+
|       1 | Rahul Sharma | 799.00 | UPI            |
|       1 | Rahul Sharma | 499.00 | Card           |
|       3 | Amit Verma   | 799.00 | Net Banking    |
+---------+--------------+--------+----------------+
3 rows in set (0.006 sec)

mysql> SELECT * FROM High_Rated_Content;
+------------+------------------+--------------+--------------+--------+
| content_id | title            | release_year | content_type | rating |
+------------+------------------+--------------+--------------+--------+
|          1 | The Last Kingdom |         2022 | Series       |    8.5 |
|          2 | Interstellar     |         2014 | Movie        |    8.7 |
|          4 | Stranger Things  |         2022 | Series       |    8.9 |
|          5 | Inception        |         2010 | Movie        |    8.8 |
|          8 | The Family Man   |         2023 | Series       |    8.6 |
+------------+------------------+--------------+--------------+--------+
5 rows in set (0.011 sec)

mysql>
mysql> CREATE VIEW User_Subscription_Details AS
    -> SELECT
    ->     u.user_id,
    ->     u.full_name,
    ->     u.email,
    ->     sp.plan_name,
    ->     sp.price,
    ->     us.subscription_id,
    ->     us.start_date,
    ->     us.end_date,
    ->     us.status AS subscription_status
    -> FROM Users u
    -> INNER JOIN User_Subscriptions us
    ->     ON u.user_id = us.user_id
    -> INNER JOIN Subscription_Plans sp
    ->     ON us.plan_id = sp.plan_id;
Query OK, 0 rows affected (0.293 sec)

mysql>
mysql> SELECT * FROM User_Subscription_Details;
+---------+--------------+-----------------+-----------+--------+-----------------+------------+------------+---------------------+
| user_id | full_name    | email           | plan_name | price  | subscription_id | start_date | end_date   | subscription_status |
+---------+--------------+-----------------+-----------+--------+-----------------+------------+------------+---------------------+
|       1 | Rahul Sharma | rahul@gmail.com | Premium   | 799.00 |               1 | 2026-11-01 | 2026-12-01 | EXPIRED             |
|       1 | Rahul Sharma | rahul@gmail.com | Standard  | 499.00 |               2 | 2026-12-02 | 2027-01-01 | ACTIVE              |
|       2 | Priya Patel  | priya@gmail.com | Basic     | 349.00 |               3 | 2026-12-01 | 2026-12-31 | ACTIVE              |
|       3 | Amit Verma   | amit@gmail.com  | Premium   | 799.00 |               4 | 2026-12-03 | 2027-01-02 | ACTIVE              |
|       4 | Sneha Desai  | sneha@gmail.com | Mobile    | 149.00 |               5 | 2026-11-01 | 2026-12-01 | EXPIRED             |
|       1 | Rahul Sharma | rahul@gmail.com | Family    | 999.00 |               6 | 2026-12-08 | 2027-01-07 | ACTIVE              |
+---------+--------------+-----------------+-----------+--------+-----------------+------------+------------+---------------------+
6 rows in set (0.012 sec)

mysql>
mysql> CREATE VIEW Revenue_Summary AS
    -> SELECT
    ->     sp.plan_id,
    ->     sp.plan_name,
    ->     COUNT(p.payment_id) AS total_payments,
    ->     SUM(p.amount) AS total_revenue
    -> FROM Subscription_Plans sp
    -> INNER JOIN User_Subscriptions us
    ->     ON sp.plan_id = us.plan_id
    -> INNER JOIN Payments p
    ->     ON us.subscription_id = p.subscription_id
    -> WHERE p.payment_status = 'SUCCESS'
    -> GROUP BY sp.plan_id, sp.plan_name;
Query OK, 0 rows affected (0.293 sec)

mysql> SELECT * FROM Revenue_Summary;
+---------+-----------+----------------+---------------+
| plan_id | plan_name | total_payments | total_revenue |
+---------+-----------+----------------+---------------+
|       4 | Premium   |              2 |       1598.00 |
|       3 | Standard  |              1 |        499.00 |
|       2 | Basic     |              2 |        598.00 |
|       1 | Mobile    |              1 |        149.00 |
+---------+-----------+----------------+---------------+
4 rows in set (0.261 sec)

mysql> ^C
mysql> DELIMITER //
mysql>
mysql> CREATE PROCEDURE RegisterNewUser(
    ->     IN p_full_name VARCHAR(100),
    ->     IN p_email VARCHAR(150),
    ->     IN p_password VARCHAR(255),
    ->     IN p_phone VARCHAR(15)
    -> )
    -> BEGIN
    ->     INSERT INTO Users (full_name, email, password, phone)
    ->     VALUES (p_full_name, p_email, p_password, p_phone);
    -> END //
Query OK, 0 rows affected (0.280 sec)

mysql>
mysql> DELIMITER ;
mysql>
mysql> CALL RegisterNewUser(
    ->     'Vikram Singh',
    ->     'vikram@gmail.com',
    ->     'vikram123',
    ->     '9876543216'
    -> );
Query OK, 1 row affected (0.041 sec)

mysql> SELECT * FROM Users;
+---------+--------------+------------------+-----------+------------+---------------------+----------+
| user_id | full_name    | email            | password  | phone      | created_at          | status   |
+---------+--------------+------------------+-----------+------------+---------------------+----------+
|       1 | Rahul Sharma | rahul@gmail.com  | rahul123  | 9999999999 | 2026-12-08 12:17:29 | ACTIVE   |
|       2 | Priya Patel  | priya@gmail.com  | priya123  | 9876543211 | 2026-12-08 12:17:29 | ACTIVE   |
|       3 | Amit Verma   | amit@gmail.com   | amit123   | 9876543212 | 2026-12-08 12:17:29 | ACTIVE   |
|       4 | Sneha Desai  | sneha@gmail.com  | sneha123  | 9876543213 | 2026-12-08 12:17:29 | ACTIVE   |
|       5 | Karan Mehta  | karan@gmail.com  | karan123  | 9876543214 | 2026-12-08 12:17:29 | INACTIVE |
|       8 | Vikram Singh | vikram@gmail.com | vikram123 | 9876543216 | 2026-12-08 12:42:06 | ACTIVE   |
+---------+--------------+------------------+-----------+------------+---------------------+----------+
6 rows in set (0.008 sec)

mysql> DELIMITER //
mysql>
mysql> CREATE PROCEDURE AddSubscription(
    ->     IN p_user_id INT,
    ->     IN p_plan_id INT,
    ->     IN p_start_date DATE,
    ->     IN p_end_date DATE
    -> )
    -> BEGIN
    ->     INSERT INTO User_Subscriptions
    ->     (user_id, plan_id, start_date, end_date, status)
    ->     VALUES
    ->     (p_user_id, p_plan_id, p_start_date, p_end_date, 'ACTIVE');
    -> END //
Query OK, 0 rows affected (0.316 sec)

mysql>
mysql> DELIMITER ;
mysql> CALL AddSubscription(
    ->     2,
    ->     1,
    ->     '2026-12-08',
    ->     '2027-01-07'
    -> );
Query OK, 1 row affected (0.280 sec)

mysql> DELIMITER //
mysql>
mysql> CREATE PROCEDURE CancelSubscription(
    ->     IN p_subscription_id INT
    -> )
    -> BEGIN
    ->     UPDATE User_Subscriptions
    ->     SET status = 'CANCELLED'
    ->     WHERE subscription_id = p_subscription_id;
    -> END //
Query OK, 0 rows affected (0.308 sec)

mysql>
mysql> DELIMITER ;
mysql> CALL CancelSubscription(3);
Query OK, 1 row affected (0.301 sec)

mysql> SELECT * FROM User_Subscriptions;^C
mysql> SELECT * FROM User_Subscriptions;
+-----------------+---------+---------+------------+------------+-----------+
| subscription_id | user_id | plan_id | start_date | end_date   | status    |
+-----------------+---------+---------+------------+------------+-----------+
|               1 |       1 |       4 | 2026-11-01 | 2026-12-01 | EXPIRED   |
|               2 |       1 |       3 | 2026-12-02 | 2027-01-01 | ACTIVE    |
|               3 |       2 |       2 | 2026-12-01 | 2026-12-31 | CANCELLED |
|               4 |       3 |       4 | 2026-12-03 | 2027-01-02 | ACTIVE    |
|               5 |       4 |       1 | 2026-11-01 | 2026-12-01 | EXPIRED   |
|               6 |       1 |       5 | 2026-12-08 | 2027-01-07 | ACTIVE    |
|               7 |       2 |       1 | 2026-12-08 | 2027-01-07 | ACTIVE    |
+-----------------+---------+---------+------------+------------+-----------+
7 rows in set (0.006 sec)

mysql> DELIMITER //
mysql>
mysql> CREATE FUNCTION GetTotalRevenue()
    -> RETURNS DECIMAL(10,2)
    -> NOT DETERMINISTIC
    -> READS SQL DATA
    -> BEGIN
    ->     DECLARE v_revenue DECIMAL(10,2);
    ->
    ->     SELECT COALESCE(SUM(amount), 0)
    ->     INTO v_revenue
    ->     FROM Payments
    ->     WHERE payment_status = 'SUCCESS';
    ->
    ->     RETURN v_revenue;
    -> END //
Query OK, 0 rows affected (0.292 sec)

mysql>
mysql> DELIMITER ;
mysql> SELECT GetTotalRevenue() AS total_revenue;
+---------------+
| total_revenue |
+---------------+
|       2844.00 |
+---------------+
1 row in set (0.022 sec)

mysql> DELIMITER //
mysql>
mysql> CREATE FUNCTION CountSubscriptionsOfUser(
    ->     p_user_id INT
    -> )
    -> RETURNS INT
    -> NOT DETERMINISTIC
    -> READS SQL DATA
    -> BEGIN
    ->     DECLARE v_count INT;
    ->
    ->     SELECT COUNT(*)
    ->     INTO v_count
    ->     FROM User_Subscriptions
    ->     WHERE user_id = p_user_id;
    ->
    ->     RETURN v_count;
    -> END //
Query OK, 0 rows affected (0.053 sec)

mysql>
mysql> DELIMITER ;
mysql> SELECT CountSubscriptionsOfUser(1) AS total_subscriptions;
+---------------------+
| total_subscriptions |
+---------------------+
|                   3 |
+---------------------+
1 row in set (0.014 sec)

mysql> SELECT CheckSubscriptionStatus(2) AS subscription_status;
+---------------------+
| subscription_status |
+---------------------+
| ACTIVE              |
+---------------------+
1 row in set (0.254 sec)

mysql> DELIMITER //
mysql>
mysql> CREATE FUNCTION GetTotalViewsOfContent(
    ->     p_content_id INT
    -> )
    -> RETURNS INT
    -> NOT DETERMINISTIC
    -> READS SQL DATA
    -> BEGIN
    ->     DECLARE v_views INT;
    ->
    ->     SELECT COUNT(*)
    ->     INTO v_views
    ->     FROM Watch_History
    ->     WHERE content_id = p_content_id;
    ->
    ->     RETURN v_views;
    -> END //
Query OK, 0 rows affected (0.296 sec)

mysql>
mysql> DELIMITER ;
mysql> SELECT GetTotalViewsOfContent(2) AS total_views;
+-------------+
| total_views |
+-------------+
|           4 |
+-------------+
1 row in set (0.013 sec)

mysql> SHOW TABLES;
+----------------------------+
| Tables_in_ott_streaming_db |
+----------------------------+
| content                    |
| content_genre              |
| genres                     |
| high_rated_content         |
| payments                   |
| revenue_summary            |
| subscription_plans         |
| user_subscription_details  |
| user_subscriptions         |
| users                      |
| watch_history              |
+----------------------------+
11 rows in set (0.023 sec)

mysql> SHOW FULL TABLES
    -> WHERE Table_type = 'VIEW';
+----------------------------+------------+
| Tables_in_ott_streaming_db | Table_type |
+----------------------------+------------+
| high_rated_content         | VIEW       |
| revenue_summary            | VIEW       |
| user_subscription_details  | VIEW       |
+----------------------------+------------+
3 rows in set (0.014 sec)

mysql> SHOW PROCEDURE STATUS
    -> WHERE Db = 'OTT_Streaming_DB';
+------------------+---------------------+-----------+----------+----------------+---------------------+---------------------+---------------+---------+----------------------+----------------------+--------------------+
| Db               | Name                | Type      | Language | Definer        | Modified            | Created             | Security_type | Comment | character_set_client | collation_connection | Database Collation |
+------------------+---------------------+-----------+----------+----------------+---------------------+---------------------+---------------+---------+----------------------+----------------------+--------------------+
| ott_streaming_db | AddContent          | PROCEDURE | SQL      | root@localhost | 2026-12-08 12:26:31 | 2026-12-08 12:26:31 | DEFINER       |         | cp850                | cp850_general_ci     | utf8mb4_0900_ai_ci |
| ott_streaming_db | AddSubscription     | PROCEDURE | SQL      | root@localhost | 2026-12-08 12:42:23 | 2026-12-08 12:42:23 | DEFINER       |         | cp850                | cp850_general_ci     | utf8mb4_0900_ai_ci |
| ott_streaming_db | AddSubscriptionPlan | PROCEDURE | SQL      | root@localhost | 2026-12-08 12:29:43 | 2026-12-08 12:29:43 | DEFINER       |         | cp850                | cp850_general_ci     | utf8mb4_0900_ai_ci |
| ott_streaming_db | AddWatchHistory     | PROCEDURE | SQL      | root@localhost | 2026-12-08 12:38:30 | 2026-12-08 12:38:30 | DEFINER       |         | cp850                | cp850_general_ci     | utf8mb4_0900_ai_ci |
| ott_streaming_db | CancelSubscription  | PROCEDURE | SQL      | root@localhost | 2026-12-08 12:42:39 | 2026-12-08 12:42:39 | DEFINER       |         | cp850                | cp850_general_ci     | utf8mb4_0900_ai_ci |
| ott_streaming_db | RecordPayment       | PROCEDURE | SQL      | root@localhost | 2026-12-08 12:39:58 | 2026-12-08 12:39:58 | DEFINER       |         | cp850                | cp850_general_ci     | utf8mb4_0900_ai_ci |
| ott_streaming_db | RegisterNewUser     | PROCEDURE | SQL      | root@localhost | 2026-12-08 12:41:50 | 2026-12-08 12:41:50 | DEFINER       |         | cp850                | cp850_general_ci     | utf8mb4_0900_ai_ci |
+------------------+---------------------+-----------+----------+----------------+---------------------+---------------------+---------------+---------+----------------------+----------------------+--------------------+
7 rows in set (0.289 sec)

mysql> SHOW FUNCTION STATUS
    -> WHERE Db = 'OTT_Streaming_DB';
+------------------+--------------------------+----------+----------+----------------+---------------------+---------------------+---------------+---------+----------------------+----------------------+--------------------+
| Db               | Name                     | Type     | Language | Definer        | Modified            | Created             | Security_type | Comment | character_set_client | collation_connection | Database Collation |
+------------------+--------------------------+----------+----------+----------------+---------------------+---------------------+---------------+---------+----------------------+----------------------+--------------------+
| ott_streaming_db | CheckSubscriptionStatus  | FUNCTION | SQL      | root@localhost | 2026-12-08 12:32:18 | 2026-12-08 12:32:18 | DEFINER       |         | cp850                | cp850_general_ci     | utf8mb4_0900_ai_ci |
| ott_streaming_db | CountSubscriptionsOfUser | FUNCTION | SQL      | root@localhost | 2026-12-08 12:43:19 | 2026-12-08 12:43:19 | DEFINER       |         | cp850                | cp850_general_ci     | utf8mb4_0900_ai_ci |
| ott_streaming_db | GetTotalRevenue          | FUNCTION | SQL      | root@localhost | 2026-12-08 12:43:06 | 2026-12-08 12:43:06 | DEFINER       |         | cp850                | cp850_general_ci     | utf8mb4_0900_ai_ci |
| ott_streaming_db | GetTotalViewsOfContent   | FUNCTION | SQL      | root@localhost | 2026-12-08 12:43:35 | 2026-12-08 12:43:35 | DEFINER       |         | cp850                | cp850_general_ci     | utf8mb4_0900_ai_ci |
+------------------+--------------------------+----------+----------+----------------+---------------------+---------------------+---------------+---------+----------------------+----------------------+--------------------+
4 rows in set (0.010 sec)

mysql>
