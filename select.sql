-- Active: 1764827392833@@127.0.0.1@5432@ph
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    age INT check (age > 18),
    grade CHAR(2),
    course VARCHAR(50),
    email VARCHAR(100),
    dob DATE,
    blood_group VARCHAR(5),
    country VARCHAR(50)
);

INSERT INTO students (first_name, last_name, age, grade, course, email, dob, blood_group, country) VALUES
('Arif', 'Hossain', 21, 'A', 'Computer Science', 'arif.cs@example.com', '2004-03-15', 'A+', 'Bangladesh'),
('Mehedi', 'Hasan', 22, 'B', 'Software Engineering', 'mehedi.se@example.com', '2003-08-24', 'B+', 'Bangladesh'),
('Rahim', 'Uddin', 23, 'A', 'Business Studies', 'rahim.bs@example.com', '2002-01-12', 'O+', 'Pakistan'),
('Karim', 'Islam', 25, 'C', 'Accounting', 'karim.acc@example.com', '2000-05-10', 'AB+', 'India'),
('Sana', 'Akter', 20, 'A', 'English Literature', 'sana.el@example.com', '2005-10-11', 'A-', 'Bangladesh'),
('Mita', 'Sultana', 21, 'A', 'Nursing', 'mita.ns@example.com', '2004-11-19', 'B-', 'Nepal'),
('Joya', 'Sen', 26, 'B', 'Fine Arts', 'joya.fa@example.com', '1999-02-09', 'O+', 'India'),
('Rafi', 'Chowdhury', 24, 'A', 'Data Science', 'rafi.ds@example.com', '2001-06-14', 'A-', 'Bangladesh'),
('Imran', 'Majumder', 22, 'C', 'History', 'imran.hs@example.com', '2003-12-01', 'AB-', 'Sri Lanka'),
('Selina', 'Parvin', 27, 'A', 'Law', 'selina.lw@example.com', '1998-03-30', 'B+', 'Bangladesh'),
('Anik', 'Roy', 23, 'B', 'Marketing', 'anik.mk@example.com', '2002-07-18', 'A+', 'India'),
('Rasel', 'Miah', 26, 'A', 'Computer Science', 'rasel.cs@example.com', '1999-04-22', 'O-', 'Bangladesh'),
('Tania', 'Haque', 21, 'A', 'Medical Science', 'tania.ms@example.com', '2004-09-09', 'AB+', 'Bangladesh'),
('Farhan', 'Ahmed', 22, 'B', 'Economics', 'farhan.ec@example.com', '2003-06-17', 'B-', 'Pakistan'),
('Nishat', 'Rahman', 25, 'A', 'Psychology', 'nishat.ps@example.com', '2000-08-02', 'O+', 'Bangladesh'),
('Zahid', 'Khan', 24, 'C', 'Sociology', 'zahid.sc@example.com', '2001-10-13', 'A-', 'Bangladesh'),
('Iftekhar', 'Jamil', 23, 'A', 'Anthropology', 'iftekhar.at@example.com', '2002-05-05', 'B+', 'India'),
('Rubel', 'Sheikh', 28, 'B', 'Civil Engineering', 'rubel.ce@example.com', '1997-01-20', 'O+', 'Bangladesh'),
('Sadia', 'Jahan', 21, 'A', 'Pharmacy', 'sadia.ph@example.com', '2004-12-25', 'AB-', 'Nepal'),
('Mamun', 'Ali', 26, 'A', 'Electrical Engineering', 'mamun.ee@example.com', '1999-04-15', 'A+', 'Bangladesh');


-- SELECT * FROM students;

SELECT email as student_email, age as student_age, first_name, last_name, course, blood_group FROM students;

SELECT * FROM students ORDER BY first_name ASC;

SELECT * FROM students ORDER BY age ASC;

SELECT * FROM students ORDER BY age DESC;


SELECT DISTINCT country FROM students; 

SELECT * FROM students WHERE country = 'Bangladesh';

SELECT * FROM students WHERE grade = 'A' AND course = 'Computer Science' AND blood_group = 'A+';

SELECT * FROM students WHERE country = 'Bangladesh' OR country = 'Nepal';

SELECT * FROM students WHERE (country = 'Bangladesh' OR country = 'Nepal') and age = 21 and course = 'Medical Science';

SELECT * FROM students WHERE age >= 22;


SELECT * FROM students WHERE age != 20;


SELECT * FROM students WHERE age <> 20;

SELECT upper(first_name), * FROM students;

SELECT concat(first_name, ' ', last_name), * FROM students;

SELECT * FROM students WHERE NOT country = 'Bangladesh';

SELECT * FROM students WHERE email IS NOT NULL;

SELECT * FROM students;

SELECT COALESCE(email, 'Email not provided') FROM students;


SELECT * FROM students WHERE country IN('Pakistan', 'Bangladesh');


SELECT * FROM students WHERE country NOT IN('Pakistan', 'Bangladesh');

SELECT * FROM students WHERE age BETWEEN 19 and 22;

SELECT * FROM students WHERE dob BETWEEN '2004-03-15' and '2004-03-19';

SELECT * FROM students WHERE first_name LIKE '%if';

SELECT * FROM students WHERE first_name LIKE 'A%';


SELECT * FROM students WHERE first_name LIKE '__i%';

SELECT * FROM students WHERE first_name LIKE '___a';

SELECT * FROM students WHERE first_name LIKE '___a_';

SELECT * FROM students WHERE first_name ILIKE '%a';


--Pagination

SELECT * FROM students LIMIT 5 OFFSET 2;

SELECT * FROM students LIMIT 5 OFFSET 5 * 0;

SELECT * FROM students LIMIT 5 OFFSET 5 * 1;

SELECT * FROM students LIMIT 5 OFFSET 5 * 2;

SELECT * FROM students LIMIT 5 OFFSET 5 * 5;

SELECT * FROM students;

DELETE FROM students WHERE grade = 'A';

UPDATE students SET email = 'default@gmail.com' WHERE student_id = 42;