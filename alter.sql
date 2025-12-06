-- Active: 1764827392833@@127.0.0.1@5432@ph
SELECT * FROM person2;

ALTER TABLE person2 ADD COLUMN email VARCHAR(50) DEFAULT 'default@gmail.com' NOT NULL;

ALTER TABLE person2 DROP COLUMN email;

ALTER TABLE person2 RENAME COLUMN age to user_age;

ALTER TABLE person2 ALTER COLUMN username TYPE VARCHAR(50);

ALTER TABLE person2 ALTER COLUMN username SET NOT NULL;

ALTER TABLE person2 ALTER COLUMN username DROP NOT NULL;

ALTER TABLE person2 ADD constraint unique_person2_user_age UNIQUE(user_age);

DROP Table person2;

TRUNCATE TABLE person2;

INSERT INTO person2 VALUES(8, 'test2', 22, 'test2@gmail.com');
