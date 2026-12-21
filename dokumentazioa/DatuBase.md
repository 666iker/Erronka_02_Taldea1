# Documentazioa Datu base

## 4. Database Design & Modeling

### 4.1. Entity-Relationship (ER) and Relational Diagrams

![Entity-Relationship (ER) Diagram](img/datubase/Datu%20base%20irudiak/image6.png)

![Relational Diagram of streaming_db](img/datubase/Datu%20base%20irudiak/image29.png)

---

## 5. SQL Queries

### 5.1. Query 1: List of series episodes with season title
```sql
SELECT content.Id_content, serie_season.title AS "serie/season title", content.title AS "episode title", content.minimun_age, content.duration, content.summary
FROM content
INNER JOIN episodes ON content.Id_content = episodes.Id_content
INNER JOIN serie_season ON serie_season.Id_season = episodes.Id_season;
```
![Query 1 Result](img/datubase/Datu%20base%20irudiak/image22.png)

---

### 5.4. Query 4: Top 5 most viewed content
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
![Query 4 Result](img/datubase/Datu%20base%20irudiak/image28.png)

---

### 5.5. Query 5: Total views per plan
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

---

### 5.7. Query 7: Total subscription price for payments in the last 90 days
```sql
SELECT users.Id_users, subscription.Id_subscription, users.Name_users, DATEDIFF(CURDATE(), subscription.Date_start) AS Days_since_payment, (subscription.Duration_Months * plan.Price_per_month) AS total_subscription_price
FROM users
INNER JOIN subscription ON subscription.Id_subscription = users.Id_subscription
INNER JOIN plan ON plan.Id_plan = subscription.Id_plan
WHERE DATEDIFF(CURDATE(), subscription.Date_start) < 90
ORDER BY subscription.Id_subscription;
```
![Query 7 Result](img/datubase/Datu%20base%20irudiak/image13.png)

---

### 5.9. Query 9: Users starting with 'a' or 'b' who spent more than 20€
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

---

### 5.11. Query 11: Different contents watched by each user
```sql
SELECT users.Id_users, users.Name_users, COUNT(DISTINCT content_user.Id_user, content_user.Id_content) AS "different content"
FROM users
INNER JOIN content_user ON content_user.Id_user = users.Id_users
GROUP BY users.Id_users;
```
![Query 11 Result](img/datubase/Datu%20base%20irudiak/image30.png)

---

### 5.12. Query 12: User with the most watched minutes
```sql
SELECT content_user.Id_user, users.Name_users, ROUND(SUM(TIME_TO_SEC(content_user.stop_mark)) / 60, 2) AS minutos_totales
FROM content_user
INNER JOIN users ON users.Id_users = content_user.Id_user
GROUP BY content_user.Id_user
ORDER BY minutos_totales DESC
LIMIT 1;
```
![Query 12 Result](img/datubase/Datu%20base%20irudiak/image32.png)

---

### 5.13. Query 13: Specific user total minutes
![Query 13 Result](img/datubase/Datu%20base%20irudiak/image7.png)

---

### 5.15. Query 15: Views count by content type (Films, Documentaries, Episodes)
```sql
SELECT COUNT(film.Id_content) AS film_ikustaldiak, COUNT(documentary.Id_content) AS dokumental_ikustaldiak, COUNT(episodes.Id_content) AS kapitulu_ikustaldiak
FROM Content
INNER JOIN content_user ON Content.Id_content = Content_user.Id_content
LEFT JOIN film ON Content.Id_content = Film.Id_content
LEFT JOIN documentary ON Content.Id_content = Documentary.Id_content
LEFT JOIN episodes ON Content.Id_content = Episodes.Id_content;
```
![Query 15 Result](img/datubase/Datu%20base%20irudiak/image17.png)

---

### 5.19. Query 19: Estimated monthly earnings per plan
```sql
SELECT plan.Id_plan, plan.Name_plan, plan.Price_per_month, COUNT(DISTINCT subscription.Id_subscription) AS total_subscription, COUNT(DISTINCT subscription.Id_subscription) * plan.Price_per_month AS mensual_eur_earnings_estimated
FROM plan
INNER JOIN subscription ON plan.Id_plan = subscription.Id_plan
INNER JOIN users ON subscription.Id_subscription = users.Id_subscription
GROUP BY plan.Id_plan, plan.Name_plan, plan.Price_per_month
ORDER BY mensual_eur_earnings_estimated DESC;
```
![Query 19 Result](img/datubase/Datu%20base%20irudiak/image12.png)

---

### 5.20. Query 20: Total users per payment method
```sql
SELECT subscription.Paying_method, COUNT(users.Id_users) AS total_users
FROM subscription
INNER JOIN users ON subscription.Id_subscription = users.Id_subscription
GROUP BY subscription.Paying_method
ORDER BY total_users DESC;
```
![Query 20 Result](img/datubase/Datu%20base%20irudiak/image27.png)

---

### Additional Queries

#### Expired subscriptions
```sql
SELECT subscription.Id_subscription, subscription.Paying_method, subscription.Renew_type, subscription.Duration_Months, subscription.Date_start, DATEDIFF(CURDATE(), Date_start) AS Days_elapsed, DATEDIFF(CURDATE(), Date_start) - (Duration_Months * 30) AS Days_expired, subscription.Id_plan
FROM subscription
WHERE DATEDIFF(CURDATE(), Date_start) > (Duration_Months * 30)
ORDER BY Days_expired DESC;
```
![Expired subscriptions Result](img/datubase/Datu%20base%20irudiak/image43.png)

#### Total watched minutes in the platform
```sql
SELECT ROUND(SUM(TIME_TO_SEC(content_user.stop_mark)) / 60, 2) AS minutos_totales
FROM content_user;
```
![Total watched minutes Result](img/datubase/Datu%20base%20irudiak/image45.png)

#### Total watched minutes per user
```sql
SELECT content_user.Id_user, users.Name_users, ROUND(SUM(TIME_TO_SEC(content_user.stop_mark)) / 60, 2) AS minutos_totales
FROM content_user
INNER JOIN users ON users.Id_users = content_user.Id_user
GROUP BY content_user.Id_user
ORDER BY minutos_totales DESC;
```
![Total watched minutes per user Result](img/datubase/Datu%20base%20irudiak/image57.png)

#### Different episodes watched by each user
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

#### Views by user
```sql
SELECT content_user.Id_user, users.Name_users, COUNT(content_user.Id_content) AS "Views by user"
FROM content_user
INNER JOIN users ON content_user.Id_user = users.Id_users
GROUP BY users.Name_users
ORDER BY content_user.Id_user;
```
![Views by user Result](img/datubase/Datu%20base%20irudiak/image53.png)

#### Content with 0 views
```sql
SELECT content.Id_content, serie_season.title AS "serie/season title", content.title AS "content title", COUNT(content_user.Id_content) AS "Views"
FROM content_user
RIGHT JOIN content ON content_user.Id_content = content.Id_content
LEFT JOIN episodes ON content.Id_content = episodes.Id_content
LEFT JOIN serie_season ON serie_season.Id_season = episodes.Id_season
GROUP BY content.Id_content
HAVING VIEWS = 0;
```
![Content with 0 views Result](img/datubase/Datu%20base%20irudiak/image59.png)

#### Genres containing "drama"
```sql
SELECT content_genre.Id_genre, genre.Name_genre, genre.Id_genre_group, COUNT(content_genre.Id_content) AS content_quantity
FROM genre
LEFT JOIN content_genre ON genre.Id_genre = content_genre.Id_genre
WHERE genre.Name_genre LIKE "%drama%"
GROUP BY content_genre.Id_genre
ORDER BY content_quantity DESC;
```
![Genres containing drama Result](img/datubase/Datu%20base%20irudiak/image61.png)

#### Kids role age restriction errors check
```sql
SELECT COUNT(Content_User.Id_user) AS Kids_rol_error
FROM Content_User
JOIN Users ON Content_User.Id_user = Users.Id_users
JOIN Role ON Users.Id_role = Role.Id_role
JOIN Content ON Content_User.Id_content = Content.Id_content
WHERE Role.Name_Role = 'Kids' AND Content.minimun_age = '+18';
```
![Kids role error check Result](img/datubase/Datu%20base%20irudiak/image67.png)

---

## 6. Remote Access Configuration (XAMPP & MySQL)

### 6.1. Step 1: Configure Windows Defender Firewall
![Windows Defender Firewall](img/datubase/Datu%20base%20irudiak/image49.png)

![Inbound Rules](img/datubase/Datu%20base%20irudiak/image58.png)

![Rule Type: Port](img/datubase/Datu%20base%20irudiak/image33.png)

![Protocol and Ports: TCP 3306](img/datubase/Datu%20base%20irudiak/image63.png)

![Action: Allow the connection](img/datubase/Datu%20base%20irudiak/image37.png)

![Profile: Domain, Private, Public](img/datubase/Datu%20base%20irudiak/image14.png)

![Name: MySQL XAMPP](img/datubase/Datu%20base%20irudiak/image46.png)

![MySQL XAMPP Firewall Rule](img/datubase/Datu%20base%20irudiak/image5.png)

### 6.2. Step 2: Edit `my.ini` Configuration File
![XAMPP Control Panel](img/datubase/Datu%20base%20irudiak/image62.png)

![Open my.ini](img/datubase/Datu%20base%20irudiak/image48.png)

![Commented skip-networking](img/datubase/Datu%20base%20irudiak/image11.png)

![Commented bind-address](img/datubase/Datu%20base%20irudiak/image40.png)

### 6.3. Step 3: Create Remote User and Grant Privileges
```sql
CREATE USER 'MySQL_Urruneko_Erabiltzailea'@'%' IDENTIFIED BY 'Admin123';
```
![Create Remote User](img/datubase/Datu%20base%20irudiak/image41.png)

```sql
GRANT ALL PRIVILEGES ON *.* TO 'MySQL_Urruneko_Erabiltzailea'@'%' WITH GRANT OPTION;
FLUSH PRIVILEGES;
```
![Grant Privileges](img/datubase/Datu%20base%20irudiak/image23.png)

### 6.4. Step 4: Test Remote Connection
![Remote Connection Test](img/datubase/Datu%20base%20irudiak/image3.png)

---

## 7. Data Insertion & Integrity

### 7.1. AI Prompts Used for Data Generation

#### 7.1.1. AI Prompt: Content
![AI Prompt Content 1](img/datubase/Datu%20base%20irudiak/image52.png)

![AI Prompt Content 2](img/datubase/Datu%20base%20irudiak/image26.png)

![AI Prompt Content Correction](img/datubase/Datu%20base%20irudiak/image8.png)

#### 7.1.2. AI Prompt: Users
![User Table Structure Reference](img/datubase/Datu%20base%20irudiak/image54.png)

![AI Prompt Users 1](img/datubase/Datu%20base%20irudiak/image24.png)

![AI Prompt Users 2](img/datubase/Datu%20base%20irudiak/image56.png)

![AI Prompt Users 3](img/datubase/Datu%20base%20irudiak/image18.png)

![AI Prompt Users 4](img/datubase/Datu%20base%20irudiak/image65.png)

#### 7.1.3. AI Prompt: Subscription
![AI Prompt Subscription](img/datubase/Datu%20base%20irudiak/image31.png)

#### 7.1.4. AI Prompt: `content_user`
![AI Prompt content_user](img/datubase/Datu%20base%20irudiak/image39.png)

---

### 7.2. Data Insertion Verification

```sql
INSERT INTO Content (title, minimun_age, duration, summary)
VALUES ('My Octopus Teacher', '-18', '01:25:00', 'A filmmaker forges an unusual friendship with an octopus living in a South African kelp forest, learning as the animal shares the mysteries of its world.');
```
![Insert My Octopus Teacher into Content](img/datubase/Datu%20base%20irudiak/image38.png)

```sql
INSERT INTO documentary (Id_content) VALUES (74);
```
![Insert into Documentary](img/datubase/Datu%20base%20irudiak/image60.png)

```sql
SELECT COUNT(content.Id_content) FROM content;
```
![Content Count 74](img/datubase/Datu%20base%20irudiak/image47.png)

```sql
SELECT count(users.Id_users) FROM users;
```
![Users Count 51](img/datubase/Datu%20base%20irudiak/image51.png)

```sql
SELECT count(DISTINCT content_user.Id_user) FROM content_user;
```
![Distinct users in content_user 50](img/datubase/Datu%20base%20irudiak/image10.png)

```sql
SELECT count(content_user.Id_user) FROM content_user;
```
![Total rows in content_user 2500](img/datubase/Datu%20base%20irudiak/image36.png)

---

### 7.3. Referential Integrity with UPDATE
```sql
UPDATE Role SET Id_role = 10 WHERE Id_role = 1;
```
![Update Role Id](img/datubase/Datu%20base%20irudiak/image44.png)

```sql
SELECT * FROM `role` WHERE 1;
```
![Role Table Updated](img/datubase/Datu%20base%20irudiak/image21.png)

```sql
SELECT * FROM `users` WHERE 1;
```
![Users Table Updated with Role 10](img/datubase/Datu%20base%20irudiak/image68.png)

---

## 8. Data Transactions

### 8.1. Data Transaction Example 1 (Subscription & User)
```sql
START TRANSACTION;
INSERT INTO subscription (Id_subscription, Paying_method, Renew_type, Duration_Months, Date_start, Id_plan)
VALUES (999, 'Credit card', 'Automatic', 1, '2026-12-18', 1);
INSERT INTO users (Id_users, Name_users, Password, Email, Date_of_birth, Date_of_creation, Id_subscription, Id_role)
VALUES (999, 'prueba_erabiltzailea', 'prueba_pasahitza', 'prueba_@gmail.com', '2000-05-10', '2026-12-18', 999, 1);
COMMIT;
```
![Transaction 1 Execution](img/datubase/Datu%20base%20irudiak/image25.png)

```sql
SELECT * FROM subscription WHERE subscription.Id_subscription = 999;
```
![Verify Subscription 999](img/datubase/Datu%20base%20irudiak/image42.png)

```sql
SELECT * FROM users WHERE users.Id_users = 999;
```
![Verify User 999](img/datubase/Datu%20base%20irudiak/image9.png)

---

### 8.2. Data Transaction Example 2 (Content & Documentary)
```sql
START TRANSACTION;
INSERT INTO content (Id_content, title, minimun_age, duration, summary)
VALUES (100, 'demo documentary ', '+18', '01:35:00', 'demo summary .');
INSERT INTO documentary (Id_content) VALUES (100);
COMMIT;
```
![Transaction 2 Execution](img/datubase/Datu%20base%20irudiak/image16.png)

```sql
SELECT * FROM content WHERE id_content = 100;
```
![Verify Content 100](img/datubase/Datu%20base%20irudiak/image35.png)

```sql
SELECT * FROM documentary WHERE id_content = 100;
```
![Verify Documentary 100](img/datubase/Datu%20base%20irudiak/image4.png)

---

### 8.3. Data Transaction Example 3 (`content_user`)
```sql
START TRANSACTION;
INSERT INTO content_user (Id_user, Id_content, time_stamp, stop_mark, feedback)
VALUES (1, 74, '2026-12-18 09:00:00', '00:15:00', 'No feedback');
INSERT INTO content_user (Id_user, Id_content, time_stamp, stop_mark, feedback)
VALUES (1, 74, '2026-12-18 09:05:00', '00:20:00', 'Like');
COMMIT;
```
![Transaction 3 Execution](img/datubase/Datu%20base%20irudiak/image55.png)

---

## 9. Data Deletion & Referential Integrity

### 9.1. Manual Cascade Deletion with Transaction
```sql
START TRANSACTION;
DELETE FROM content_user WHERE Id_content = 74;
DELETE FROM content_genre WHERE Id_content = 74;
DELETE FROM documentary WHERE Id_content = 74;
DELETE FROM content WHERE Id_content = 74;
COMMIT;
```
![Cascade Delete Transaction](img/datubase/Datu%20base%20irudiak/image66.png)

```sql
SELECT * FROM content WHERE id_content = 74;
```
![Verify Content 74 Deleted](img/datubase/Datu%20base%20irudiak/image64.png)

---

### 9.2. Data Deletion with Referential Integrity Error
```sql
DELETE FROM Role WHERE Id_role = 1;
```
![Foreign Key Constraint Error 1451](img/datubase/Datu%20base%20irudiak/image15.png)

