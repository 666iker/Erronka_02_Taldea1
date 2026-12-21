# 1. Migration to MYSQL

We created the database in MySQL / MariaDB under the name `streaming_db`, based on the relational model previously designed in Microsoft Access for the streaming platform. To do this, we used statements like `CREATE DATABASE` and `CREATE TABLE`.

# 2. Table Architecture and Statements

The database is made up of 13 connected tables covering user management, subscriptions, roles, the media catalog (series, episodes, movies, and documentaries), genre categories, and watch history.

## 2.1. Information Block

These tables store the main data for each part of the system:

* **Users:** Stores data for the 50 users (name, password, email, birth date, and sign-up date) and links their subscription and role.
* **Subscription:** Stores info on active subscriptions (individual or shared plans and related details).
* **Plan:** Stores the available plans (individual or shared), with their name, monthly price, and description.
* **Role:** Defines the platform's access profiles (Adults and Kids).
* **Content:** Stores general info for the 73 catalog items: title, minimum age (-18 or +18), runtime, and plot summary.
* **Serie_Season:** Records the seasons for available shows (Chernobyl, The Expanse, Stranger Things, and Avatar: The Last Airbender).
* **Episodes, Film, Documentary:** Give specific details from Content based on the format (episodes linked to a season, 20 movies, or 10 documentaries).
* **Genre:** Stores the genres and subgenres along with their hierarchy using the internal reference `Id_genre_group`.

## 2.2. Relationships Block

These tables act as a bridge between entities for many-to-many (N:M) relationships or interactions:

* **Content_Genre (Content ↔ Genre):** Links each piece of content to one or more genres or subgenres in the catalog.
* **Content_Role (Content ↔ Role):** Shows which roles (Adults or Kids) can access each piece of content based on its rating.
* **Content_User (Users ↔ Content):** Tracks every interaction between a user and a piece of content, including date/time (`time_stamp`), stop point (`stop_mark`), and rating (`feedback`).

## 2.3. Statements

### 2.3.1. Create database

```sql
CREATE DATABASE IF NOT EXISTS streaming_db;
```

### 2.3.2. Create table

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

## 2.4. PK and FK

* **PRIMARY KEY:** In the main entities (`Users`, `Content`, `Genre`, `Role`, `Subscription`, `Serie_Season`), they are integer columns (`INT NOT NULL AUTO_INCREMENT`). In associative tables (`Content_Genre`, `Content_Role`, `Content_User`), we used composite primary keys. `Content_User` also includes `time_stamp` so a user can watch the same content more than once at different times.
* **FOREIGN KEY:** Declared explicitly using `CONSTRAINT ... FOREIGN KEY (...) REFERENCES ...` when creating child tables.

# 3. Integrity Rules

Integrity rules are constraints and logical conditions that keep stored data accurate, coherent, valid, and consistent. The DBMS automatically rejects any `INSERT` or `UPDATE` that violates them.

* **Limited Selection Rule:** `minimun_age` only allows `'-18'` or `'+18'`.
  `CONSTRAINT chk_content_age CHECK (minimun_age IN ('-18', '+18'))`
* **Greater-Than / Less-Than Validation Rule:** A playback cannot be recorded earlier than 02/02/2026.
  `CONSTRAINT chk_content_user_timestamp CHECK (time_stamp >= '2026-02-02 00:00:00')`
* **Data Type Rule:** Sets exact column formats, such as `TIME` (`hh:mm:ss`) or `INT(11)`.
  `duration TIME NOT NULL`
* **Null Value Rule:** Required fields cannot be `NULL`.
  `title VARCHAR(200) NOT NULL`
* **Unique Rule:** Prevents duplicates in unique columns like `Email` or `Name_users`.
  `CONSTRAINT uq_users_email UNIQUE (Email)`
* **Default Value Rule:** Assigns an initial value if none is provided.
  `feedback VARCHAR(20) NOT NULL DEFAULT 'No feedback'`

# 4. Primary keys and foreign keys

## 4.1. ER diagram image

![Relational Diagram](img/datubase/Datu%20base%20irudiak/image29.png)

![ER Diagram](img/datubase/Datu%20base%20irudiak/image6.png)

## 4.2. Primary Key and Foreign Key Specifications

* **Role** — PK: `Id_role` (Simple, `INT AUTO_INCREMENT`) | FK: None
* **Subscription** — PK: `Id_subscription` (Simple, `INT AUTO_INCREMENT`) | FK: `Id_plan` → `Plan(Id_plan)`
* **Plan** — PK: `Id_plan` (Simple, `INT`) | FK: None
* **Users** — PK: `Id_users` (Simple, `INT AUTO_INCREMENT`) | FK: `Id_subscription` → `Subscription(Id_subscription)`, `Id_role` → `Role(Id_role)`
* **Content** — PK: `Id_content` (Simple, `INT AUTO_INCREMENT`) | FK: None
* **Serie_Season** — PK: `Id_season` (Simple, `INT AUTO_INCREMENT`) | FK: None
* **Episodes** — PK: `Id_content` (Simple, 1:1 Inheritance) | FK: `Id_content` → `Content(Id_content)`, `Id_season` → `Serie_Season(Id_season)`
* **Film** — PK: `Id_content` (Simple, 1:1 Inheritance) | FK: `Id_content` → `Content(Id_content)`
* **Documentary** — PK: `Id_content` (Simple, 1:1 Inheritance) | FK: `Id_content` → `Content(Id_content)`
* **Genre** — PK: `Id_genre` (Simple, `INT AUTO_INCREMENT`) | FK: `Id_genre_group` → `Genre(Id_genre)` (Self-referencing)
* **Content_Genre** — PK: `(Id_genre, Id_content)` (Composite) | FK: `Id_genre` → `Genre(Id_genre)`, `Id_content` → `Content(Id_content)`
* **Content_Role** — PK: `(Id_role, Id_content)` (Composite) | FK: `Id_role` → `Role(Id_role)`, `Id_content` → `Content(Id_content)`
* **Content_User** — PK: `(Id_user, Id_content, time_stamp)` (Historical composite) | FK: `Id_user` → `Users(Id_users)`, `Id_content` → `Content(Id_content)`

## 4.3. Integrity specifications

* **ON DELETE CASCADE and ON UPDATE CASCADE:** Used in `Content_Genre`, `Content_Role`, `Content_User`, `Episodes`, `Film`, and `Documentary` so changes or deletions in parent rows automatically propagate to matching child rows.
* **ON DELETE RESTRICT:** Used between `Users` and `Role`. A role cannot be deleted while active users are linked to it.
* **ON DELETE SET NULL:** Used in `Genre.Id_genre_group` (subgenres become standalone `NULL` if a parent genre is deleted) and `Users.Id_subscription` (users stay if a subscription is deleted, turning the field to `NULL`).

# 5. Queries

In this section we did 20 queries in total: 15 specified from the beginning and 5 selected by us.

## 5.1. Query 1
Extract information about the series in your database (`content_id`, episode title, episode details, series season or title, series name).

```sql
SELECT content.Id_content, serie_season.title AS "serie/season title", content.title AS "episode title", content.minimun_age, content.duration, content.summary
FROM content
INNER JOIN episodes ON content.Id_content = episodes.Id_content
INNER JOIN serie_season ON serie_season.Id_season = episodes.Id_season;
```

![Query 1 Result](img/datubase/Datu%20base%20irudiak/image22.png)

## 5.2. Query 2
Total number of views by user.

```sql
SELECT content_user.Id_user, users.Name_users, COUNT(content_user.Id_content) AS "Views by user"
FROM content_user
INNER JOIN users ON content_user.Id_user = users.Id_users
GROUP BY users.Name_users
ORDER BY content_user.Id_user;
```

![Query 2 Result](img/datubase/Datu%20base%20irudiak/image53.png)

## 5.3. Query 3
List all the content, ordered by views from highest to lowest (top 5).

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

![Query 3 Result](img/datubase/Datu%20base%20irudiak/image28.png)

## 5.4. Query 4
List of all contents that have 0 views. Since every content had at least one view, we inserted a new one first.

```sql
INSERT INTO Content (title, minimun_age, duration, summary) VALUES
    ('My Octopus Teacher', -18, '01:25:00', 'A filmmaker forges an unusual friendship with an octopus living in a South African kelp forest, learning as the animal shares the mysteries of its world.');

INSERT INTO documentary (Id_content) VALUES
    (74);

SELECT content.Id_content, serie_season.title AS "serie/season title", content.title AS "content title", COUNT(content_user.Id_content) AS "Views"
FROM content_user
RIGHT JOIN content ON content_user.Id_content = content.Id_content
LEFT JOIN episodes ON content.Id_content = episodes.Id_content
LEFT JOIN serie_season ON serie_season.Id_season = episodes.Id_season
GROUP BY content.Id_content
HAVING Views = 0;
```

![Insert My Octopus Teacher into Content](img/datubase/Datu%20base%20irudiak/image38.png)

![Insert into Documentary](img/datubase/Datu%20base%20irudiak/image60.png)

![Content with 0 views Result](img/datubase/Datu%20base%20irudiak/image59.png)

## 5.5. Query 5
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

![Query 5 Result](img/datubase/Datu%20base%20irudiak/image34.png)

## 5.6. Query 6
List of users whose subscription is expired or inactive.

```sql
SELECT subscription.Id_subscription, subscription.Paying_method, subscription.Renew_type, subscription.Duration_Months, subscription.Date_start,
DATEDIFF(CURDATE(), Date_start) AS Days_elapsed,
DATEDIFF(CURDATE(), Date_start) - (Duration_Months * 30) AS Days_expired,
subscription.Id_plan
FROM subscription
WHERE DATEDIFF(CURDATE(), Date_start) > (Duration_Months * 30)
ORDER BY Days_expired DESC;
```

![Expired subscriptions Result](img/datubase/Datu%20base%20irudiak/image43.png)

## 5.7. Query 7
Total amount of money each user has spent on subscriptions in the last three months (without using `MONTH`).

```sql
SELECT users.Id_users, subscription.Id_subscription, users.Name_users, DATEDIFF(CURDATE(), subscription.Date_start) AS Days_since_payment, (subscription.Duration_Months * plan.Price_per_month) AS total_subscription_price
FROM users
INNER JOIN subscription ON subscription.Id_subscription = users.Id_subscription
INNER JOIN plan ON plan.Id_plan = subscription.Id_plan
WHERE DATEDIFF(CURDATE(), subscription.Date_start) < 90
ORDER BY subscription.Id_subscription;
```

![Query 7 Result](img/datubase/Datu%20base%20irudiak/image13.png)

## 5.8. Query 8
Total amount of money each user has spent on subscriptions (only those > €20).

```sql
SELECT users.Id_users, users.Name_users, subscription.Duration_Months * plan.Price_per_month AS spent_eur_quantity
FROM users
INNER JOIN subscription ON subscription.Id_subscription = users.Id_subscription
INNER JOIN plan ON plan.Id_plan = subscription.Id_plan
GROUP BY users.Id_users
HAVING spent_eur_quantity > 20
ORDER BY spent_eur_quantity;
```

![Query 8 Result](img/datubase/Datu%20base%20irudiak/image20.png)

## 5.9. Query 9
Total amount spent > €20 for users whose name starts with A or B.

```sql
SELECT users.Id_users, users.Name_users, subscription.Duration_Months * plan.Price_per_month AS spent_eur_quantity
FROM users
INNER JOIN subscription ON subscription.Id_subscription = users.Id_subscription
INNER JOIN plan ON plan.Id_plan = subscription.Id_plan
GROUP BY users.Id_users
HAVING spent_eur_quantity > 20 AND (users.Name_users LIKE "a%" OR users.Name_users LIKE "b%")
ORDER BY spent_eur_quantity;
```

![Query 9 Result](img/datubase/Datu%20base%20irudiak/image19.png)

## 5.10. Query 10
Total number of minutes watched on the platform.

```sql
SELECT ROUND(SUM(TIME_TO_SEC(content_user.stop_mark)) / 60, 2) AS minutos_totales
FROM content_user;
```

![Total watched minutes Result](img/datubase/Datu%20base%20irudiak/image45.png)

## 5.11. Query 11
Total number of minutes each user has watched.

```sql
SELECT content_user.Id_user, users.Name_users, ROUND(SUM(TIME_TO_SEC(content_user.stop_mark)) / 60, 2) AS minutos_totales
FROM content_user
INNER JOIN users ON users.Id_users = content_user.Id_user
GROUP BY content_user.Id_user
ORDER BY minutos_totales DESC;
```

![Total watched minutes per user Result](img/datubase/Datu%20base%20irudiak/image57.png)

## 5.12. Query 12
User who watched the most minutes.

```sql
SELECT content_user.Id_user, users.Name_users, ROUND(SUM(TIME_TO_SEC(content_user.stop_mark)) / 60, 2) AS minutos_totales
FROM content_user
INNER JOIN users ON users.Id_users = content_user.Id_user
GROUP BY content_user.Id_user
ORDER BY minutos_totales DESC
LIMIT 1;
```

![Query 12 Result](img/datubase/Datu%20base%20irudiak/image32.png)

## 5.13. Query 13
User who watched the least minutes.

```sql
SELECT content_user.Id_user, users.Name_users, ROUND(SUM(TIME_TO_SEC(content_user.stop_mark)) / 60, 2) AS minutos_totales
FROM content_user
INNER JOIN users ON users.Id_users = content_user.Id_user
GROUP BY content_user.Id_user
ORDER BY minutos_totales
LIMIT 1;
```

![Query 13 Result](img/datubase/Datu%20base%20irudiak/image7.png)

## 5.14. Query 14
How many different pieces of content each user has watched.

```sql
SELECT users.Id_users, users.Name_users, COUNT(DISTINCT content_user.Id_user, content_user.Id_content) AS "different content"
FROM users
INNER JOIN content_user ON content_user.Id_user = users.Id_users
GROUP BY users.Id_users;
```

![Query 14 Result](img/datubase/Datu%20base%20irudiak/image30.png)

## 5.15. Query 15
Total views by content type (films, documentaries, episodes).

```sql
SELECT COUNT(film.Id_content) AS film_ikustaldiak, COUNT(documentary.Id_content) AS dokumental_ikustaldiak, COUNT(episodes.Id_content) AS kapitulu_ikustaldiak
FROM Content
INNER JOIN content_user ON Content.Id_content = Content_User.Id_content
LEFT JOIN film ON Content.Id_content = Film.Id_content
LEFT JOIN documentary ON Content.Id_content = Documentary.Id_content
LEFT JOIN episodes ON Content.Id_content = Episodes.Id_content;
```

![Query 15 Result](img/datubase/Datu%20base%20irudiak/image17.png)

## 5.16. Query 16
Count views where users with the Kids role watched +18 content (role/age-restriction error check).

```sql
SELECT COUNT(Content_User.Id_user) AS Kids_rol_error
FROM Content_User
JOIN Users ON Content_User.Id_user = Users.Id_users
JOIN Role ON Users.Id_role = Role.Id_role
JOIN Content ON Content_User.Id_content = Content.Id_content
WHERE Role.Name_Role = 'Kids' AND Content.minimun_age = '+18';
```

![Kids role error check Result](img/datubase/Datu%20base%20irudiak/image67.png)

## 5.17. Query 17
Genres containing "drama" with their ID, name, genre group ID, and associated content count.

```sql
SELECT content_genre.Id_genre, genre.Name_genre, genre.Id_genre_group, COUNT(content_genre.Id_content) AS content_quantity
FROM genre
LEFT JOIN content_genre ON genre.Id_genre = content_genre.Id_genre
WHERE genre.Name_genre LIKE "%drama%"
GROUP BY content_genre.Id_genre
ORDER BY content_quantity DESC;
```

![Genres containing drama Result](img/datubase/Datu%20base%20irudiak/image61.png)

## 5.18. Query 18
Number of distinct episodes watched by each user.

```sql
SELECT users.Id_users, users.Name_users, COUNT(DISTINCT content_user.Id_content) AS diff_episodes_watch
FROM users
INNER JOIN content_user ON content_user.Id_user = users.Id_users
INNER JOIN content ON content.Id_content = content_user.Id_content
INNER JOIN episodes ON episodes.Id_content = content.Id_content
INNER JOIN serie_season ON episodes.Id_season = serie_season.Id_season
GROUP BY users.Id_users;
```

![Different episodes watched Result](img/datubase/Datu%20base%20irudiak/image50.png)

## 5.19. Query 19
Plan ID, name, monthly price, distinct subscriptions, and estimated monthly revenue in EUR per plan.

```sql
SELECT plan.Id_plan, plan.Name_plan, plan.Price_per_month, COUNT(DISTINCT subscription.Id_subscription) AS total_subscription, COUNT(DISTINCT subscription.Id_subscription) * plan.Price_per_month AS mensual_eur_earnings_estimated
FROM plan
INNER JOIN subscription ON plan.Id_plan = subscription.Id_plan
INNER JOIN users ON subscription.Id_subscription = users.Id_subscription
GROUP BY plan.Id_plan, plan.Name_plan, plan.Price_per_month
ORDER BY mensual_eur_earnings_estimated DESC;
```

![Query 19 Result](img/datubase/Datu%20base%20irudiak/image12.png)

## 5.20. Query 20
Number of users by payment method.

```sql
SELECT subscription.Paying_method, COUNT(users.Id_users) AS total_users
FROM subscription
INNER JOIN users ON subscription.Id_subscription = users.Id_subscription
GROUP BY subscription.Paying_method
ORDER BY total_users DESC;
```

![Query 20 Result](img/datubase/Datu%20base%20irudiak/image27.png)

# 6. Remote access

For this, we need a virtual machine prepared in advance and joined to our group's domain.

## 6.1. Step 1: Firewall
Create a new inbound rule in Windows Firewall for port `3306` (TCP) so external computers can access MySQL/XAMPP.

![Windows Defender Firewall](img/datubase/Datu%20base%20irudiak/image49.png)

![Inbound Rules](img/datubase/Datu%20base%20irudiak/image58.png)

![Rule Type: Port](img/datubase/Datu%20base%20irudiak/image33.png)

![Protocol and Ports: TCP 3306](img/datubase/Datu%20base%20irudiak/image63.png)

![Action: Allow the connection](img/datubase/Datu%20base%20irudiak/image37.png)

![Profile: Domain, Private, Public](img/datubase/Datu%20base%20irudiak/image14.png)

![Name: MySQL XAMPP](img/datubase/Datu%20base%20irudiak/image46.png)

![Firewall Rule Options](img/datubase/Datu%20base%20irudiak/image5.png)

## 6.2. Step 2: MySQL Config (`my.ini`)
In XAMPP, go to Config → `my.ini`, set `bind-address=0.0.0.0`, ensure `#skip-networking` is commented out, and save changes (`Ctrl + G`).

![XAMPP Control Panel](img/datubase/Datu%20base%20irudiak/image62.png)

![XAMPP Config my.ini](img/datubase/Datu%20base%20irudiak/image48.png)

![Bind address 0.0.0.0](img/datubase/Datu%20base%20irudiak/image40.png)

![Comment out skip-networking](img/datubase/Datu%20base%20irudiak/image11.png)

## 6.3. Step 3: Remote User
Create a user with all privileges for remote connections:

```sql
CREATE USER 'MySQL_Urruneko_Erabiltzailea'@'%' IDENTIFIED BY 'Admin123';
GRANT ALL PRIVILEGES ON *.* TO 'MySQL_Urruneko_Erabiltzailea'@'%' WITH GRANT OPTION;
FLUSH PRIVILEGES;
```

![Create remote user](img/datubase/Datu%20base%20irudiak/image41.png)

![Grant all privileges and flush](img/datubase/Datu%20base%20irudiak/image23.png)

## 6.4. Step 4: Connect
* **Command:** `mysql -u MySQL_Urruneko_Erabiltzailea -p -h 192.168.53.153 -P 3306`
* **Password:** `Admin123`

![Remote connection test via CMD](img/datubase/Datu%20base%20irudiak/image3.png)

# 7. Data insertion

We inserted 50 users, 50+ content items, and 50 views per user (2,500 in total) using AI and `INSERT` statements.

![User quantity](img/datubase/Datu%20base%20irudiak/image51.png)
*User quantity*

![Content quantity](img/datubase/Datu%20base%20irudiak/image47.png)
*Content quantity*

![Quantity of views](img/datubase/Datu%20base%20irudiak/image36.png)
*Quantity of views*

![Distinct users in views](img/datubase/Datu%20base%20irudiak/image10.png)
*Distinct users in views (2,500 views / 50 distinct users = 50 views per user).*

## 7.1. AI Prompt

### 7.1.1. AI Prompt (content)
Original prompt and examples of corrections (formatting, incorrect/missing data, series details):

![AI Prompt Content](img/datubase/Datu%20base%20irudiak/image52.png)

![AI Prompt Different Series](img/datubase/Datu%20base%20irudiak/image26.png)

![AI Prompt The Expanse Fix](img/datubase/Datu%20base%20irudiak/image8.png)

### 7.1.2. AI Prompt (users)
Original prompt and adjustments (inserting subscriptions first, adding 20 users then the remaining 30):

![AI Prompt Users 1](img/datubase/Datu%20base%20irudiak/image24.png)

![User Table Structure Reference](img/datubase/Datu%20base%20irudiak/image54.png)

![AI Prompt Subscriptions Diversity](img/datubase/Datu%20base%20irudiak/image18.png)

![AI Prompt Users 3](img/datubase/Datu%20base%20irudiak/image65.png)

![AI Prompt Users 2](img/datubase/Datu%20base%20irudiak/image56.png)

![AI Prompt Subscriptions](img/datubase/Datu%20base%20irudiak/image31.png)

### 7.1.3. AI Prompt (views)
Created with detailed specifications so no issues occurred:

![AI Prompt content_user Interactions](img/datubase/Datu%20base%20irudiak/image39.png)

## 7.2. Insert
Example of manual `INSERT` statements:

![Insert My Octopus Teacher into Content](img/datubase/Datu%20base%20irudiak/image38.png)

![Insert into Documentary](img/datubase/Datu%20base%20irudiak/image60.png)

## 7.3. Referential Integrity with UPDATE
With `ON UPDATE CASCADE`, modifying a parent primary key automatically updates matching rows in child tables:

![Update Role Id_role](img/datubase/Datu%20base%20irudiak/image44.png)

![Role table after update](img/datubase/Datu%20base%20irudiak/image21.png)

![Users table updated in cascade](img/datubase/Datu%20base%20irudiak/image68.png)

# 8. Data transaction

A transaction runs a group of SQL statements as a single unit: either all apply (`COMMIT`) or none do.

## 8.1. Data transaction example 1
Insert a new subscription and user together (since no user can exist without a subscription):

```sql
START TRANSACTION;
INSERT INTO subscription (Id_subscription, Paying_method, Renew_type, Duration_Months, Date_start, Id_plan)
VALUES (999, 'Credit card', 'Automatic', 1, '2026-12-18', 1);
INSERT INTO users (Id_users, Name_users, Password, Email, Date_of_birth, Date_of_creation, Id_subscription, Id_role)
VALUES (999, 'prueba_erabiltzailea', 'prueba_pasahitza', 'prueba_@gmail.com', '2000-05-10', '2026-12-18', 999, 1);
COMMIT;
```

![Transaction 1 execution](img/datubase/Datu%20base%20irudiak/image25.png)

![Verify user 999](img/datubase/Datu%20base%20irudiak/image9.png)

![Verify subscription 999](img/datubase/Datu%20base%20irudiak/image42.png)

## 8.2. Data transaction example 2
Insert new content and its format subtype (`documentary`) together:

```sql
START TRANSACTION;
INSERT INTO content (Id_content, title, minimun_age, duration, summary)
VALUES (100, 'demo documentary ', '+18', '01:35:00', 'demo summary .');
INSERT INTO documentary (Id_content)
VALUES (100);
COMMIT;
```

![Transaction 2 execution](img/datubase/Datu%20base%20irudiak/image16.png)

![Verify content 100](img/datubase/Datu%20base%20irudiak/image35.png)

![Verify documentary 100](img/datubase/Datu%20base%20irudiak/image4.png)

# 9. Data deletion

`DELETE` removes specific rows from a table using a `WHERE` clause so the rest of the database stays intact.

## 9.1. Data deletion example

```sql
DELETE FROM content
WHERE Id_content = 74;
```

![Cascade delete transaction](img/datubase/Datu%20base%20irudiak/image66.png)

![Verify content 74 deleted](img/datubase/Datu%20base%20irudiak/image64.png)

## 9.2. Data deletion example with referential integrity
With `RESTRICT`, MySQL blocks deleting a parent row while child rows still reference it:

```sql
DELETE FROM Role
WHERE Id_role = 1;
```

![Foreign key error 1451](img/datubase/Datu%20base%20irudiak/image15.png)
````[cite: 74, 75]