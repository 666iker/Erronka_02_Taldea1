---
layout: page
title: Datu-Baseak
---
# Datu baseak - Proiektuaren Dokumentazioa

## 1. Migration to MYSQL


Based on the relational model previously designed in Microsoft Access for the streaming platform, the database was created in MySQL / MariaDB under the name streaming_db. To do this, statements like CREATE DATABASE and CREATE TABLE were used.



## 2. Table Architecture and Statements 

The database is made up of 12 connected tables that cover some data like user management, subscriptions, roles, the media catalog (series, episodes, movies, and documentaries), genre categories, and watch history. Para cumplir ese objetivo hemos creado tablas que contienen informacion (y en algunos casos relaciones) y otras tablas que constan solo de relac

### 2.1. Bloque de información 

These tables store the main data for each part of the system (users, plans, profiles, content, seasons, and genres).
Table
Information Role
Users
Stores data for the 20 users (name, password, email, birth date, and sign-up date) and links their subscription and role.


Subscription
Stores info on active subscriptions (individual or shared plans and related details).


Role
Defines the platform's access profiles (Adults and Kids).


Content
Stores general info for the 73 catalog items: title, minimum age (-18 or +18), runtime, and plot summary.


Serie_Season
Records the seasons for available shows (Chernobyl, The Expanse, Stranger Things, and Avatar: The Last Airbender).
Episodes, Film, Documentary
Give specific details from Content based on the format (episodes linked to a season, 20 movies, or 10 documentaries).
Genre
Stores the 24 genres and subgenres along with their hierarchy using the internal reference Id_genre_group.



### 2.2. Bloque de Relaciones 

These tables act as a bridge to connect different entities without repeating their main data, allowing many-to-many (N:M) relationships or tracking events and interactions between them.


Relational Table
Connected Entities
What the Relationship Represents
Content_Genre
Content  Genre
Links each piece of content to one or more genres or subgenres in the catalog.
Content_Role
Content  Role
Shows which roles (Adults or Kids) can access each piece of content based on its rating.
Content_User
Users  Content
Tracks every interaction between a user and a piece of content, including the date/time (time_stamp), stop point (stop_mark), and rating (feedback).



### 2.3. Statements

#### 2.3.1. Create database

CREATE DATABASE IF NOT EXISTS streaming_db 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci; 

#### 2.3.2. Create table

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



### 2.4. PK y FK 


#### 2.4.1. PRIMARY KEY

In the main entities (Users, Content, Genre, Role, Subscription, Serie_Season), they were defined using integer columns (INT(11) NOT NULL AUTO_INCREMENT), allowing both automatic sequential assignment and controlled manual insertion when exact IDs need to be kept (such as loading users 1 to 20). In the junction or associative tables (Content_Genre, Content_Role, Content_User), they were created using composite primary keys (PRIMARY KEY (col1, col2)), preventing duplicate pairs in the same relationship. 

#### 2.4.2. FOREIGN KEY

They were explicitly declared using CONSTRAINT ... FOREIGN KEY (...) REFERENCES ... clauses when creating the child tables. To ensure MySQL accepted the constraints without errors, both ends of each relationship were verified beforehand to have the exact same data type (INT(11)) and use the InnoDB engine.

## 3. Reglas de Integridad 

Integrity rules are a set of constraints and logical conditions defined on the database structure, aimed at ensuring the accuracy, coherence, validity, and consistency of the stored data. These rules act as preventive barriers within the Database Management System (DBMS) itself, automatically rejecting any insertion (INSERT) or modification (UPDATE) operation that tries to enter incorrect, inconsistent, or out-of-domain values.


### 3.1. Limited Selection Rule 

-What it is: Restricts the allowed values in the minimun_age column exclusively to the labels '-18' (suitable for all audiences/minors) or '+18' (adults-only content). 

-Example: CONSTRAINT chk_content_age CHECK (minimun_age IN ('-18', '+18'))  

### 3.2. Greater-Than / Less-Than Validation Rule 

-What it is: Prevents playbacks from being recorded with dates earlier than or equal to 02/02/2026, requiring the viewing date and time to be later than that minimum value.
-Example: CONSTRAINT chk_cu_timestamp CHECK (time_stamp > '2026-02-02 00:00:00')


### 3.3. Data Type Rule 

-What it is: Defines the exact format and data type each column must store in MySQL/MariaDB, such as TIME for durations and stop marks (hh:mm:ss) or INT(11) for numeric identifiers.
-Example: duration TIME NOT NULL

### 3.4. Null Value Rule

-What it is: Prevents required fields from remaining empty (NULL) when inserting or updating records, requiring a valid value in every row.
-Example: title VARCHAR(150) NOT NULL



### 3.5. Unique Rule 

-What it is: Ensures there are no duplicate values in columns that must uniquely identify a record, such as the email address (Email) or username (Name_users) in the Users table.

-Example: CONSTRAINT uq_users_email UNIQUE (Email)


### 3.6. Default Value Rule 

-What it is: Automatically assigns an initial value when none is provided during insertion, such as 'No feedback' for ratings or '00:00:00' for the stop point (stop_mark).
-Example: feedback VARCHAR(20) NOT NULL DEFAULT 'No feedback'

## 4. Claves principales y claves foraneas

### 4.1. Imagen del er diagrama






### 4.2. Primary Key and Foreign Key Specifications 


Table
Primary Key (PK)
PK Type
Foreign Keys (FK) and Referenced Table
Role
Id_role
Simple (INT AUTO_INCREMENT)
—
Subscription
Id_subscription
Simple (INT AUTO_INCREMENT)
—
Users
Id_users
Simple (INT AUTO_INCREMENT)
Id_subscription → Subscription(Id_subscription)

Id_role → Role(Id_role)
Content
Id_content
Simple (INT AUTO_INCREMENT)
—
Serie_Season
Id_season
Simple (INT AUTO_INCREMENT)
—
Episodes
Id_content
Simple (1:1 Inheritance)
Id_content → Content(Id_content)

Id_season → Serie_Season(Id_season)
Film
Id_content
Simple (1:1 Inheritance)
Id_content → Content(Id_content)
Documentary
Id_content
Simple (1:1 Inheritance)
Id_content → Content(Id_content)
Genre
Id_genre
Simple (INT AUTO_INCREMENT)
Id_genre_group → Genre(Id_genre) (Self-referencing)
Content_Genre
(Id_genre, Id_content)
Composite
Id_genre → Genre(Id_genre)

Id_content → Content(Id_content)
Content_Role
(Id_role, Id_content)
Composite
Id_role → Role(Id_role)

Id_content → Content(Id_content)
Content_User
(Id_user, Id_content, time_stamp)
Historical composite
Id_user → Users(Id_users)

Id_content → Content(Id_content)


### 4.3. Especificaciones de integridad


La integridad referencial garantiza que las relaciones entre tablas se mantengan siempre consistentes: no puede existir en una tabla hija un valor de clave foránea que no exista previamente como clave primaria válida en la tabla padre (evitando registros "huérfanos").
En streaming_db se ha configurado y verificado la integridad referencial mediante las siguientes políticas de acción en las cláusulas FOREIGN KEY:
#### 4.3.1. ON DELETE CASCADE y ON UPDATE CASCADE

ON DELETE CASCADE y ON UPDATE CASCADE en tablas puente y de especialización (Content_Genre, Content_Role, Content_User, Episodes, Film, Documentary): Si se elimina o actualiza el ID de un contenido en Content o de un género en Genre, MySQL propaga automáticamente el cambio o borrado a todas sus asociaciones y registros dependientes para no dejar referencias rotas.

#### 4.3.2. ON DELETE RESTRICT

ON DELETE RESTRICT en relaciones maestras (Users  Role / Subscription): Impide borrar un rol (Adults o Kids) o una suscripción mientras existan usuarios activos vinculados a ellos, protegiendo la estabilidad de las cuentas.

#### 4.3.3. ON DELETE SET NULL

ON DELETE SET NULL en la jerarquía de géneros (Genre.Id_genre_group): Si se eliminase un género principal, sus subgéneros asociados pasan automáticamente a NULL (convirtiéndose en géneros independientes) en lugar de perderse en cascada.
