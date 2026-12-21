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
![Expired subscriptions Result](img/datubase/Datu%20base%