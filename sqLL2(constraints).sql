-- DELETING TABLE 
DROP TABLE IF EXISTS users;

-- CREATING TABLE
CREATE TABLE users(
	user_id INT PRIMARY KEY,
	name VARCHAR(50) NOT NULL,
	email VARCHAR(100) UNIQUE,
	age INTEGER CHECK(age >= 18),
	reg_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- INSERTING DATA INTO TABLE 
INSERT INTO users (user_id, name, email, age)
VALUES (1, 'John Doe', 'johndoe@example.com', 25);

-- INSERTING DATA INTO ROW 2
INSERT INTO users (user_id, name, email, age)
VALUES (2, 'Johny Doe', 'johnydoe@example.com', 25);

--
SELECT * FROM users;