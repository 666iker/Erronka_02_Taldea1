---
layout: page
title: Datu Baseak
---
# Streaming DB - Database Documentation

## 1. Migration to MySQL

We created the database in MySQL / MariaDB under the name `streaming_db`, based on the relational model previously designed in Microsoft Access for the streaming platform. To do this, we used statements like `CREATE DATABASE` and `CREATE TABLE`.

---

## 2. Table Architecture and Statements

The database is made up of 13 connected tables covering user management, subscriptions, roles, the media catalog (series, episodes, movies, and documentaries), genre categories, and watch history.

### 2.1. Information Block
These tables store the main data for each part of the system:

- **`Users`:** stores data for the 50 users (name, password, email, birth date, and sign-up date) and links their subscription and role.
- **`Subscription`:** stores info on active subscriptions (individual or shared plans and related details).
- **`Plan`:** stores the available plans (individual or shared), with their name, monthly price, and description.
- **`Role`:** defines the platform's access profiles (`Adults` and `Kids`).
- **`Content`:** stores general info for the 73 catalog items: title, minimum age (`-18` or `+18`), runtime, and plot summary.
- **`Serie_Season`:** records the seasons for available shows (*Chernobyl*, *The Expanse*, *Stranger Things*, and *Avatar: The Last Airbender*).
- **`Episodes`, `Film`, `Documentary`:** give specific details from `Content` based on the format (episodes linked to a season, 20 movies, or 10 documentaries).
- **`Genre`:** stores the genres and subgenres along with their hierarchy using the internal reference `Id_genre_group`.

### 2.2. Relationships Block
These tables act as a bridge between different entities for many-to-many (N:M) relationships or event tracking:

- **`Content_Genre` (`Content` ↔ `Genre`):** links each piece of content to one or more genres or subgenres in the catalog.
- **`Content_Role` (`Content` ↔ `Role`):** shows which roles (`Adults` or `Kids`) can access each piece of content based on its rating.
- **`Content_User` (`Users` ↔ `Content`):** tracks every interaction between a user and a piece of content, including the date/time (`time_stamp`), stop point (`stop_mark`), and rating (`feedback`).

### 2.3. Statements

#### Create database
```sql
CREATE DATABASE IF NOT EXISTS streaming_db;
```

#### Create table
```sql
CREATE TABLE Role (
    Id_role INT AUTO_INCREMENT PRIMARY KEY,
    Name_Role VARCHAR(50) NOT NULL
);

CREATE TABLE Users (
    Id_users INT AUTO_INCREMENT PRIMARY KEY,
    Name_users VARCHAR(20) NOT NULL,
    Password VARCHAR(20) NOT NULL,
    Email VARCHAR(150) NOT NULL,
    Date_of_birth DATE NOT NULL DEFAULT (CURRENT_DATE),
    Date_of_creation DATE NOT NULL DEFAULT (CURRENT_DATE),
    Id_subscription INT,
    Id_role INT,
    CONSTRAINT uq_users_name UNIQUE (Name_users),
    CONSTRAINT uq_users_email UNIQUE (Email),
    CONSTRAINT chk_users_birth_min CHECK (
        Date_of_birth >= '1926-02-02'
    ),
    CONSTRAINT chk_users_creation_min CHECK (
        Date_of_creation >= '2026-02-02'
    ),
    CONSTRAINT fk_users_subscription FOREIGN KEY (Id_subscription)
        REFERENCES Subscription(Id_subscription)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT fk_users_role FOREIGN KEY (Id_role)
        REFERENCES Role(Id_role)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Content_User (
    Id_user INT NOT NULL,
    Id_content INT NOT NULL,
    time_stamp DATETIME NOT NULL DEFAULT '2026-02-02 00:00:00',
    stop_mark TIME NOT NULL DEFAULT '00:00:00',
    feedback VARCHAR(20) NOT NULL DEFAULT 'No feedback',
    PRIMARY KEY (Id_user, Id_content, time_stamp),
    CONSTRAINT chk_content_user_timestamp CHECK (
        time_stamp >= '2026-02-02 00:00:00'
    ),
    CONSTRAINT chk_content_user_feedback CHECK (
        feedback IN ('Like', 'Dislike', 'No feedback')
    ),
    CONSTRAINT fk_content_user_user FOREIGN KEY (Id_user)
        REFERENCES Users(Id_users)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_content_user_content FOREIGN KEY (Id_content)
        REFERENCES Content(Id_content)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
```

### 2.4. PK and FK

- **`PRIMARY KEY`:** In the main entities (`Users`, `Content`, `Genre`, `Role`, `Subscription`, `Serie_Season`), they are integer columns (`INT NOT NULL AUTO_INCREMENT`). In the associative tables (`Content_Genre`, `Content_Role`, `Content_User`), we used composite primary keys so the same pair can't be repeated. `Content_User` also includes `time_stamp`, so a user can watch the same content more than once at different dates/times.
- **`FOREIGN KEY`:** Declared explicitly with `CONSTRAINT ... FOREIGN KEY (...) REFERENCES ...` when creating the child tables.

---

## 3. Integrity Rules

Integrity rules are constraints defined on the database structure so stored data stays valid and consistent. MySQL/MariaDB automatically rejects any `INSERT` or `UPDATE` that breaks them.

- **Limited Selection Rule:** `minimun_age` only allows `'-18'` or `'+18'`.
  ```sql
  CONSTRAINT chk_content_age CHECK (minimun_age IN ('-18', '+18'))
  ```
- **Greater-Than / Less-Than Validation Rule:** playback date must be equal to or later than `02/02/2026`.
  ```sql
  CONSTRAINT chk_content_user_timestamp CHECK (time_stamp >= '2026-02-02 00:00:00')
  ```
- **Data Type Rule:** sets the exact format of each column (e.g., `TIME` for durations/stop marks, `INT(11)` for IDs).
  ```sql
  duration TIME NOT NULL
  ```
- **Null Value Rule:** required fields can't be left `NULL`.
  ```sql
  title VARCHAR(200) NOT NULL
  ```
- **Unique Rule:** prevents duplicate values in unique columns like `Email` or `Name_users`.
  ```sql
  CONSTRAINT uq_users_email UNIQUE (Email)
  ```
- **Default Value Rule:** assigns an initial value if none is given during insertion.
  ```sql
  feedback VARCHAR(20) NOT NULL DEFAULT 'No feedback'
  ```

---

## 4. Primary Keys and Foreign Keys

### 4.1. ER Diagram Images

![Relational Schema](img/datubase/relational_diagram.png)

![ER Diagram](img/datubase/er_diagram.png)

### 4.2. Primary Key and Foreign Key Specifications

- **`Role`:** PK `Id_role` (Simple, `INT AUTO_INCREMENT`) | FK: none
- **`Subscription`:** PK `Id_subscription` (Simple, `INT AUTO_INCREMENT`) | FK: `Id_plan` → `Plan(Id_plan)`
- **`Plan`:** PK `Id_plan` (Simple, `INT`) | FK: none
- **`Users`:** PK `Id_users` (Simple, `INT AUTO_INCREMENT`) | FK: `Id_subscription` → `Subscription(Id_subscription)`, `Id_role` → `Role(Id_role)`
- **`Content`:** PK `Id_content` (Simple, `INT AUTO_INCREMENT`) | FK: none
- **`Serie_Season`:** PK `Id_season` (Simple, `INT AUTO_INCREMENT`) | FK: none
- **`Episodes`:** PK `Id_content` (Simple, 1:1 Inheritance) | FK: `Id_content` → `Content(Id_content)`, `Id_season` → `Serie_Season(Id_season)`
- **`Film`:** PK `Id_content` (Simple, 1:1 Inheritance) | FK: `Id_content` → `Content(Id_content)`
- **`Documentary`:** PK `Id_content` (Simple, 1:1 Inheritance) | FK: `Id_content` → `Content(Id_content)`
- **`Genre`:** PK `Id_genre` (Simple, `INT AUTO_INCREMENT`) | FK: `Id_genre_group` → `Genre(Id_genre)` (Self-referencing)
- **`Content_Genre`:** PK `(Id_genre, Id_content)` (Composite) | FK: `Id_genre` → `Genre(Id_genre)`, `Id_content` → `Content(Id_content)`
- **`Content_Role`:** PK `(Id_role, Id_content)` (Composite) | FK: `Id_role` → `Role(Id_role)`, `Id_content` → `Content(Id_content)`
- **`Content_User`:** PK `(Id_user, Id_content, time_stamp)` (Historical composite) | FK: `Id_user` → `Users(Id_users)`, `Id_content` → `Content(Id_content)`

### 4.3. Integrity Specifications

- **`ON DELETE CASCADE` and `ON UPDATE CASCADE`:** used in `Content_Genre`, `Content_Role`, `Content_User`, `Episodes`, `Film`, and `Documentary` so changes or deletions in parent rows automatically update or remove matching child rows.
- **`ON DELETE RESTRICT`:** used between `Users` and `Role`. A role (`Adults` or `Kids`) can't be deleted while active users are still linked to it.
- **`ON DELETE SET NULL`:** used in `Genre.Id_genre_group` (deleting a parent genre turns its subgenres into standalone genres) and `Users.Id_subscription` (deleting a subscription keeps the users and sets that field to `NULL`).

---

## 5. Queries

We wrote 20 queries in total: 15 required from the start and 5 chosen by us.

### 5.1. Query 1
Extract information about the series in your database (`content_id`, episode title, episode details, series season or title, series name).

```sql
SELECT content.Id_content, serie_season.title AS "serie/season title", content.title AS "episode title", content.minimun_age, content.duration, content.summary
FROM content
INNER JOIN episodes ON content.Id_content = episodes.Id_content
INNER JOIN serie_season ON serie_season.Id_season = episodes.Id_season;
```

![Query 1](img/datubase/query1.png)

### 5.2. Query 2
Total number of views by user.

```sql
SELECT content_user.Id_user, users.Name_users, COUNT(content_user.Id_content) AS "Views by user"
FROM content_user
INNER JOIN users ON content_user.Id_user = users.Id_users
GROUP BY users.Name_users
ORDER BY content_user.Id_user;
```

![Query 2](img/datubase/query2.png)

### 5.3. Query 3
List all the content, ordered by views from highest to lowest (only the five most viewed).

```sql
SELECT content.Id_content, serie_season.title AS "serie/season title", content.title AS "content title", COUNT(content_user.Id_content) AS "Views"
FROM content_user
INNER JOIN content ON content_user.Id_content = content.Id_content
LEFT JOIN episodes ON content.Id_content = episodes.Id_content
LEFT JOIN serie_season ON serie_season.Id_season = episodes.Id_season
GROUP BY content.Id_content
ORDER BY Views DESC
LIMIT 5;
```

![Query 3](img/datubase/query3.png)

### 5.4. Query 4
List of all contents that have 0 views. If every content has at least one view, insert a new one.

```sql
INSERT INTO Content (title, minimun_age, duration, summary) VALUES
('My Octopus Teacher', -18, '01:25:00', 'A filmmaker forges an unusual friendship with an octopus living in a South African kelp forest, learning as the animal shares the mysteries of its world.');

INSERT INTO documentary (Id_content) VALUES (74);

SELECT content.Id_content, serie_season.title AS "serie/season title", content.title AS "content title", COUNT(content_user.Id_content) AS "Views"
FROM content_user
RIGHT JOIN content ON content_user.Id_content = content.Id_content
LEFT JOIN episodes ON content.Id_content = episodes.Id_content
LEFT JOIN serie_season ON serie_season.Id_season = episodes.Id_season
GROUP BY content.Id_content
HAVING Views = 0;
```

![Query 4 - Insert Content](img/datubase/query4_1.png)
![Query 4 - Insert Documentary](img/datubase/query4_2.png)
![Query 4 - Select Result](img/datubase/query4_3.png)

### 5.5. Query 5
Number of views there have been for each plan.

```sql
SELECT plan.Id_plan, plan.Name_plan, COUNT(content_user.Id_content) AS "Views"
FROM plan
INNER JOIN subscription ON plan.Id_plan = subscription.Id_plan
INNER JOIN users ON subscription.Id_subscription = users.Id_subscription
INNER JOIN content_user ON users.Id_users = content_user.Id_user
GROUP BY plan.Id_plan
ORDER BY Views;
```

![Query 5](img/datubase/query5.png)

### 5.6. Query 6
List of users whose subscription is expired or inactive (if there are none, insert another user).

```sql
SELECT subscription.Id_subscription, subscription.Paying_method, subscription.Renew_type, subscription.Duration_Months, subscription.Date_start,
DATEDIFF(CURDATE(), Date_start) AS Days_elapsed,
DATEDIFF(CURDATE(), Date_start) - (Duration_Months * 30) AS Days_expired,
subscription.Id_plan
FROM subscription
WHERE DATEDIFF(CURDATE(), Date_start) > (Duration_Months * 30)
ORDER BY Days_expired DESC;
```

![Query 6](img/datubase/query6.png)

### 5.7. Query 7
Total amount of money each user has spent on subscriptions in the last three months (functions such as `MONTH` are not allowed).

```sql
SELECT users.Id_users, subscription.Id_subscription, users.Name_users, DATEDIFF(CURDATE(), subscription.Date_start) AS Days_since_payment, (subscription.Duration_Months * plan.Price_per_month) AS total_subscription_price
FROM users
INNER JOIN subscription ON subscription.Id_subscription = users.Id_subscription
INNER JOIN plan ON plan.Id_plan = subscription.Id_plan
WHERE DATEDIFF(CURDATE(), subscription.Date_start) < 90
ORDER BY subscription.Id_subscription;
```

![Query 7](img/datubase/query7.png)

### 5.8. Query 8
Total amount of money each user has spent on subscriptions, only for those who spent more than €20.

```sql
SELECT users.Id_users, users.Name_users, subscription.Duration_Months * plan.Price_per_month AS spent_eur_quantity
FROM users
INNER JOIN subscription ON subscription.Id_subscription = users.Id_subscription
INNER JOIN plan ON plan.Id_plan = subscription.Id_plan
GROUP BY users.Id_users
HAVING spent_eur_quantity > 20
ORDER BY spent_eur_quantity;
```

![Query 8](img/datubase/query8.png)

### 5.9. Query 9
Total amount of money each user has spent on subscriptions, only those who spent more than €20 and whose name starts with A or B.

```sql
SELECT users.Id_users, users.Name_users, subscription.Duration_Months * plan.Price_per_month AS spent_eur_quantity
FROM users
INNER JOIN subscription ON subscription.Id_subscription = users.Id_subscription
INNER JOIN plan ON plan.Id_plan = subscription.Id_plan
GROUP BY users.Id_users
HAVING spent_eur_quantity > 20 AND (users.Name_users LIKE "a%" OR users.Name_users LIKE "b%")
ORDER BY spent_eur_quantity;
```

![Query 9](img/datubase/query9.png)

### 5.10. Query 10
Total number of minutes watched on our platform.

```sql
SELECT ROUND(SUM(TIME_TO_SEC(content_user.stop_mark)) / 60, 2) AS minutos_totales
FROM content_user;
```

![Query 10](img/datubase/query10.png)

### 5.11. Query 11
Total number of minutes each user has watched in total.

```sql
SELECT content_user.Id_user, users.Name_users, ROUND(SUM(TIME_TO_SEC(content_user.stop_mark)) / 60, 2) AS minutos_totales
FROM content_user
INNER JOIN users ON users.Id_users = content_user.Id_user
GROUP BY content_user.Id_user
ORDER BY minutos_totales DESC;
```

![Query 11](img/datubase/query11.png)

### 5.12. Query 12
How many minutes did the user who watched the most TV spend watching?

```sql
SELECT content_user.Id_user, users.Name_users, ROUND(SUM(TIME_TO_SEC(content_user.stop_mark)) / 60, 2) AS minutos_totales
FROM content_user
INNER JOIN users ON users.Id_users = content_user.Id_user
GROUP BY content_user.Id_user
ORDER BY minutos_totales DESC
LIMIT 1;
```

![Query 12](img/datubase/query12.png)

### 5.13. Query 13
How many minutes did the user who watched the least TV spend watching?

```sql
SELECT content_user.Id_user, users.Name_users, ROUND(SUM(TIME_TO_SEC(content_user.stop_mark)) / 60, 2) AS minutos_totales
FROM content_user
INNER JOIN users ON users.Id_users = content_user.Id_user
GROUP BY content_user.Id_user
ORDER BY minutos_totales
LIMIT 1;
```

![Query 13](img/datubase/query13.png)

### 5.14. Query 14
How many different pieces of content has each user watched?

```sql
SELECT users.Id_users, users.Name_users, COUNT(DISTINCT content_user.Id_user, content_user.Id_content) AS "different content"
FROM users
INNER JOIN content_user ON content_user.Id_user = users.Id_users
GROUP BY users.Id_users;
```

![Query 14](img/datubase/query14.png)

### 5.15. Query 15
Calculate how many views there have been in total by content type (movie, documentary, episode views).

```sql
SELECT
COUNT(film.Id_content) AS film_ikustaldiak,
COUNT(documentary.Id_content) AS dokumental_ikustaldiak,
COUNT(episodes.Id_content) AS kapitulu_ikustaldiak
FROM Content
INNER JOIN content_user ON Content.Id_content = Content_User.Id_content
LEFT JOIN film ON Content.Id_content = Film.Id_content
LEFT JOIN documentary ON Content.Id_content = Documentary.Id_content
LEFT JOIN episodes ON Content.Id_content = Episodes.Id_content;
```

![Query 15](img/datubase/query15.png)

### 5.16. Query 16
Count the number of views where users with the `Kids` role have watched content rated `+18`.

```sql
SELECT COUNT(Content_User.Id_user) AS Kids_rol_error
FROM Content_User
JOIN Users ON Content_User.Id_user = Users.Id_users
JOIN Role ON Users.Id_role = Role.Id_role
JOIN Content ON Content_User.Id_content = Content.Id_content
WHERE Role.Name_Role = 'Kids' AND Content.minimun_age = '+18';
```

![Query 16](img/datubase/query16.png)

### 5.17. Query 17
List the genre ID, name, genre group ID, and number of associated contents for genres whose name contains "drama", ordered from highest to lowest content count (including genres with 0 contents).

```sql
SELECT content_genre.Id_genre, genre.Name_genre, genre.Id_genre_group, COUNT(content_genre.Id_content) AS content_quantity
FROM genre
LEFT JOIN content_genre ON genre.Id_genre = content_genre.Id_genre
WHERE genre.Name_genre LIKE "%drama%"
GROUP BY content_genre.Id_genre
ORDER BY content_quantity DESC;
```

![Query 17](img/datubase/query17.png)

### 5.18. Query 18
Count the number of distinct episodes each user has watched, showing the user ID and name.

```sql
SELECT users.Id_users, users.Name_users, COUNT(DISTINCT content_user.Id_content) AS diff_episodes_watch
FROM users
INNER JOIN content_user ON content_user.Id_user = users.Id_users
INNER JOIN content ON content.Id_content = content_user.Id_content
INNER JOIN episodes ON episodes.Id_content = content.Id_content
INNER JOIN serie_season ON episodes.Id_season = serie_season.Id_season
GROUP BY users.Id_users;
```

![Query 18](img/datubase/query18.png)

### 5.19. Query 19
List the plan ID, name, monthly price, total distinct subscriptions associated with users, and estimated monthly revenue in EUR per plan, ordered from highest to lowest estimated earnings.

```sql
SELECT
plan.Id_plan, plan.Name_plan, plan.Price_per_month,
COUNT(DISTINCT subscription.Id_subscription) AS total_subscription,
COUNT(DISTINCT subscription.Id_subscription) * plan.Price_per_month AS mensual_eur_earnings_estimated
FROM plan
INNER JOIN subscription ON plan.Id_plan = subscription.Id_plan
INNER JOIN users ON subscription.Id_subscription = users.Id_subscription
GROUP BY plan.Id_plan, plan.Name_plan, plan.Price_per_month
ORDER BY mensual_eur_earnings_estimated DESC;
```

![Query 19](img/datubase/query19.png)

### 5.20. Query 20
Count the number of users by payment method, ordered from highest to lowest user count.

```sql
SELECT subscription.Paying_method, COUNT(users.Id_users) AS total_users
FROM subscription
INNER JOIN users ON subscription.Id_subscription = users.Id_subscription
GROUP BY subscription.Paying_method
ORDER BY total_users DESC;
```

![Query 20](img/datubase/query20.png)

---

## 6. Remote Access

For this, we need a virtual machine prepared in advance and joined to our group's domain.

### 6.1. Step 1
Create a new inbound rule in Windows Firewall so port `3306` (used by XAMPP and MySQL) can be accessed by external computers.

![Firewall Rule 1](img/datubase/firewall1.png)
![Firewall Rule 2](img/datubase/firewall2.png)
![Firewall Rule 3](img/datubase/firewall3.png)
![Firewall Rule 4](img/datubase/firewall4.png)
![Firewall Rule 5](img/datubase/firewall5.png)
![Firewall Rule 6](img/datubase/firewall6.png)
![Firewall Rule 7](img/datubase/firewall7.png)
![Firewall Rule 8](img/datubase/firewall8.png)

### 6.2. Step 2
Change the MySQL configuration in XAMPP (`Config` → `my.ini`). Change `bind-address` to `0.0.0.0` so anyone can connect, and make sure `#skip-networking` is commented out. Save changes with `Ctrl + G`.

![XAMPP Config 1](img/datubase/xampp1.png)
![XAMPP Config 2](img/datubase/xampp2.png)
![XAMPP Config 3](img/datubase/xampp3.png)
![XAMPP Config 4](img/datubase/xampp4.png)

### 6.3. Step 3
Create a user with all privileges for remote connections:

```sql
CREATE USER 'MySQL_Urruneko_Erabiltzailea'@'%' IDENTIFIED BY 'Admin123';
GRANT ALL PRIVILEGES ON *.* TO 'MySQL_Urruneko_Erabiltzailea'@'%' WITH GRANT OPTION;
FLUSH PRIVILEGES;
```

![Create User 1](img/datubase/remote_user1.png)
![Create User 2](img/datubase/remote_user2.png)

### 6.4. Step 4
Connect to the remote database:

```bash
mysql -u MySQL_Urruneko_Erabiltzailea -p -h 192.168.53.153 -P 3306
```
Password: `Admin123`

![Remote Connection](img/datubase/remote_connect.png)

---

## 7. Data Insertion

We needed to insert 50 users, 50 content items, and 50 views per user (2,500 in total) using AI and `INSERT` statements.

![User quantity](img/datubase/user_quantity.png)
![Content quantity](img/datubase/content_quantity.png)
![Views quantity](img/datubase/views_quantity.png)
![Distinct users in views](img/datubase/distinct_users.png)

### 7.1. AI Prompts

- **Content:** we ran into formatting issues, incorrect data, and non-existent data that we had to fix later.
  ![AI Prompt Content](img/datubase/prompt_content.png)
  ![AI Content Fix 1](img/datubase/prompt_content_fix1.png)
  ![AI Content Fix 2](img/datubase/prompt_content_fix2.png)
- **Users:** we had to insert subscriptions first and adjust overly large subscription groups. Twenty users were added first, then the remaining 30.
  ![AI Prompt Users](img/datubase/prompt_users.png)
  ![AI Prompt Users Access](img/datubase/prompt_users_access.png)
  ![AI Users Fix 1](img/datubase/prompt_users_fix1.png)
  ![AI Users Fix 2](img/datubase/prompt_users_fix2.png)
  ![AI Users Fix 3](img/datubase/prompt_users_fix3.png)
  ![AI Users Fix 4](img/datubase/prompt_users_fix4.png)
- **Views:** we were more specific in the prompt, so we did not run into any issues.
  ![AI Prompt Views](img/datubase/prompt_views.png)

### 7.2. Insert
We used `INSERT` statements to add all data into their respective tables.

![Insert Example 1](img/datubase/insert1.png)
![Insert Example 2](img/datubase/insert2.png)

### 7.3. Referential Integrity with UPDATE
With `ON UPDATE CASCADE`, changing the ID of a record in the parent table automatically updates the matching rows in the child table, preventing orphan records.

![Update Cascade 1](img/datubase/update1.png)
![Update Cascade 2](img/datubase/update2.png)
![Update Cascade 3](img/datubase/update3.png)

---

## 8. Data Transactions

A transaction is a group of SQL statements executed as a single unit: either all are applied (`COMMIT`) or none are.

### 8.1. Data transaction example 1
Used to insert a new user and subscription together so there is no user without a subscription:

```sql
START TRANSACTION;
INSERT INTO subscription (Id_subscription, Paying_method, Renew_type, Duration_Months, Date_start, Id_plan)
VALUES (999, 'Credit card', 'Automatic', 1, '2026-12-18', 1);
INSERT INTO users (Id_users, Name_users, Password, Email, Date_of_birth, Date_of_creation, Id_subscription, Id_role)
VALUES (999, 'prueba_erabiltzailea', 'prueba_pasahitza', 'prueba_@gmail.com', '2000-05-10', '2026-12-18', 999, 1);
COMMIT;
```

![Transaction 1 - Query](img/datubase/tx1_1.png)
![Transaction 1 - Users](img/datubase/tx1_2.png)
![Transaction 1 - Subscription](img/datubase/tx1_3.png)

### 8.2. Data transaction example 2
Used to insert a new content item and its type (and optionally genre) together:

```sql
START TRANSACTION;
INSERT INTO content (Id_content, title, minimun_age, duration, summary)
VALUES (100, 'demo documentary ', '+18', '01:35:00', 'demo summary .');
INSERT INTO documentary (Id_content)
VALUES (100);
COMMIT;
```

![Transaction 2 - Query](img/datubase/tx2_1.png)
![Transaction 2 - Content](img/datubase/tx2_2.png)
![Transaction 2 - Documentary](img/datubase/tx2_3.png)

---

## 9. Data Deletion

`DELETE` removes specific rows from a table using a `WHERE` clause so the rest of the table stays intact.

### 9.1. Data deletion example
```sql
DELETE FROM content
WHERE Id_content = 74;
```

![Delete Example 1](img/datubase/delete1.png)
![Delete Example 2](img/datubase/delete2.png)

### 9.2. Data deletion example with referential integrity
With `RESTRICT`, MySQL blocks deleting a parent record while child rows still reference it:

```sql
DELETE FROM Role
WHERE Id_role = 1;
```

![Delete Restrict Error](img/datubase/delete_error.png)
````[cite: 29]