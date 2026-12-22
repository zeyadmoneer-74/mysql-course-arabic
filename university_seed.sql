SET NAMES utf8mb4;
create database university_db;
use university_db;

CREATE TABLE Departments (
  dept_id   INT PRIMARY KEY,
  dept_name VARCHAR(50)
);

create table students (
student_id int primary key,
name varchar(100),
email varchar(100),
birth_date date,
dept_id int 
);

CREATE TABLE Instructors (
  instructor_id INT PRIMARY KEY,
  name          VARCHAR(100),
  email         VARCHAR(100),
  dept_id       INT,
  manager_id    INT
);

CREATE TABLE Courses (
  course_id     INT PRIMARY KEY,
  course_name   VARCHAR(100),
  credits       INT,
  dept_id       INT,
  instructor_id INT
);

CREATE TABLE Enrollments (
  student_id INT,
  course_id  INT,
  grade      INT,
  PRIMARY KEY (student_id, course_id)
);

CREATE TABLE GradeLog (
  log_id      INT PRIMARY KEY AUTO_INCREMENT,
  student_id  INT,
  course_id   INT,
  old_grade   INT,
  new_grade   INT,
  changed_at  DATETIME
);

CREATE TABLE DeletedStudents (
  deleted_id  INT PRIMARY KEY AUTO_INCREMENT,
  student_id  INT,
  name        VARCHAR(100),
  email       VARCHAR(100),
  dept_id     INT,
  deleted_at  DATETIME
);

-- إيقاف فحص الـ FK مؤقتاً: الـ TRUNCATE بيفشل على جدول مربوط بـ FK،
-- فلو شغّلت الملف تاني بعد إضافة الـ FK في #23، لازم الفحص يبقى مقفول
-- أثناء التفريغ. البيانات هنا متسقة أصلاً مع الـ FK، فمفيش خطر.
SET FOREIGN_KEY_CHECKS = 0;

-- تفريغ الجداول أولاً (عشان لو دخلت بيانات يدوياً في #09،
-- الـ IDs متتعارضش مع الـ IDs هنا ويطلع Duplicate entry).
-- مفيش FK لسه في المرحلة دي (بيتضاف في #23)، فالترتيب مش مهم.
TRUNCATE TABLE Enrollments;
TRUNCATE TABLE GradeLog;
TRUNCATE TABLE DeletedStudents;
TRUNCATE TABLE Students;
TRUNCATE TABLE Courses;
TRUNCATE TABLE Instructors;
TRUNCATE TABLE Departments;

-- الأقسام
INSERT INTO Departments (dept_id, dept_name) VALUES
  (1, 'علوم حاسب'),
  (2, 'رياضيات'),
  (3, 'فيزياء'),
  (4, 'كيمياء'),
  (5, 'أحياء'),
  (6, 'جيولوجيا');

-- الطلبة
INSERT INTO Students (student_id, name, email, birth_date, dept_id) VALUES
  (1, 'أحمد علي', 'ahmed.ali@uni.edu', '2005-02-01', 1),
  (2, 'سارة محمد', 'sara.mohamed@uni.edu', '2005-05-08', 1),
  (3, 'عمر حسن', 'omar.hassan@uni.edu', '2001-03-24', 1),
  (4, 'مريم أحمد', 'mariam.ahmed@uni.edu', '2000-11-24', 1),
  (5, 'يوسف إبراهيم', 'youssef.ibrahim@uni.edu', '2004-02-19', 1),
  (6, 'فاطمة علي', 'fatma.ali@uni.edu', '2003-01-01', 1),
  (7, 'محمود سعيد', NULL, '2000-04-08', 1),
  (8, 'نور الدين حسن', 'nour.hassan@uni.edu', '2004-10-01', 1),
  (9, 'خالد عبد الله', 'khaled.abdullah@uni.edu', '2004-04-23', 1),
  (10, 'هدى مصطفى', 'hoda.mostafa@uni.edu', '2005-12-18', 1),
  (11, 'إسلام أحمد', 'islam.ahmed@uni.edu', '2003-04-15', 1),
  (12, 'آية محمود', 'aya.mahmoud@uni.edu', '2004-05-26', 1),
  (13, 'مصطفى كريم', 'mostafa.karim@uni.edu', '2000-03-23', 1),
  (14, 'رنا سامي', 'rana.samy@uni.edu', '2003-06-09', 1),
  (15, 'حسن علي', 'hassan.ali@uni.edu', '2001-04-25', 2),
  (16, 'إيمان فتحي', 'iman.fathy@uni.edu', '2002-02-03', 2),
  (17, 'عبد الرحمن أحمد', 'abdelrahman.ahmed@uni.edu', '2003-02-12', 2),
  (18, 'سلمى خالد', 'salma.khaled@uni.edu', '2002-10-09', 2),
  (19, 'طارق محمد', NULL, '2000-12-15', 2),
  (20, 'دينا عادل', 'dina.adel@uni.edu', '2004-02-13', 2),
  (21, 'شريف حسين', 'sherif.hussein@uni.edu', '2000-09-10', 2),
  (22, 'منى عبد الرحمن', 'mona.abdelrahman@uni.edu', '2005-10-28', 2),
  (23, 'كريم وليد', 'karim.waleed@uni.edu', '2002-10-07', 3),
  (24, 'ندى أحمد', 'nada.ahmed@uni.edu', '2005-02-02', 3),
  (25, 'أحمد سامي', 'ahmed.samy@uni.edu', '2005-04-25', 3),
  (26, 'روان محمد', 'rawan.mohamed@uni.edu', '2002-02-28', 3),
  (27, 'بلال حسن', 'belal.hassan@uni.edu', '2001-02-13', 3),
  (28, 'فرح علي', 'farah.ali@uni.edu', '2002-08-21', 3),
  (29, 'زياد محمود', 'zeyad.mahmoud@uni.edu', '2002-03-12', 3),
  (30, 'جنى أحمد', 'jana.ahmed@uni.edu', '2002-04-22', 4),
  (31, 'عمرو سعيد', 'amr.saeed@uni.edu', '2002-12-22', 4),
  (32, 'آلاء خالد', 'alaa.khaled@uni.edu', '2005-02-20', 4),
  (33, 'هشام عبد الله', 'hesham.abdullah@uni.edu', '2005-03-18', 4),
  (34, 'بسمة محمد', 'basma.mohamed@uni.edu', '2005-04-06', 4),
  (35, 'وليد حسن', 'waleed.hassan@uni.edu', '2003-07-09', 4),
  (36, 'شيماء علي', 'shaimaa.ali@uni.edu', '2005-12-18', 5),
  (37, 'محمد رضا', 'mohamed.reda@uni.edu', '2001-11-11', 5),
  (38, 'حبيبة أحمد', 'habiba.ahmed@uni.edu', '2000-04-27', 5),
  (39, 'إبراهيم سعيد', 'ibrahim.saeed@uni.edu', '2000-06-13', 5),
  (40, 'تقى محمود', 'toqa.mahmoud@uni.edu', '2002-02-07', 5);

-- المدرسين
INSERT INTO Instructors (instructor_id, name, email, dept_id, manager_id) VALUES
  (1, 'د. محمد أحمد', 'dr.mohamed.ahmed@uni.edu', 1, NULL),
  (2, 'د. سارة علي', 'dr.sara.ali@uni.edu', 1, 1),
  (3, 'د. عمر حسن', 'dr.omar.hassan@uni.edu', 1, 1),
  (4, 'د. ليلى إبراهيم', 'dr.layla.ibrahim@uni.edu', 2, 1),
  (5, 'د. خالد محمود', 'dr.khaled.mahmoud@uni.edu', 3, 1),
  (6, 'د. منى سعيد', 'dr.mona.saeed@uni.edu', 4, 4),
  (7, 'د. أحمد سامي', 'dr.ahmed.samy@uni.edu', 5, 4),
  (8, 'د. هدى كريم', 'dr.hoda.karim@uni.edu', 1, 2);

-- المقررات
INSERT INTO Courses (course_id, course_name, credits, dept_id, instructor_id) VALUES
  (1, 'قواعد البيانات', 3, 1, 2),
  (2, 'هياكل البيانات', 3, 1, 3),
  (3, 'الخوارزميات', 3, 1, 1),
  (4, 'تفاضل وتكامل', 4, 2, 4),
  (5, 'جبر خطي', 3, 2, 4),
  (6, 'فيزياء عامة', 4, 3, 5),
  (7, 'كيمياء عضوية', 3, 4, 6),
  (8, 'أحياء عامة', 3, 5, 7),
  (9, 'ذكاء اصطناعي', 3, 1, 8),
  (10, 'شبكات الحاسب', 3, 1, 3),
  (11, 'إحصاء واحتمالات', 3, 2, 4);

-- التسجيلات
INSERT INTO Enrollments (student_id, course_id, grade) VALUES
  (1, 3, 75),
  (1, 4, 91),
  (1, 8, 79),
  (2, 3, 97),
  (2, 4, 85),
  (3, 3, 87),
  (3, 10, 75),
  (3, 7, 73),
  (4, 2, 81),
  (4, 9, 55),
  (5, 1, 90),
  (5, 3, 60),
  (6, 9, 74),
  (6, 10, 74),
  (6, 2, 88),
  (7, 10, 85),
  (7, 5, NULL),
  (8, 1, 99),
  (8, 9, 91),
  (8, 5, 71),
  (9, 3, 60),
  (9, 7, 79),
  (10, 3, 98),
  (10, 9, 61),
  (11, 1, 88),
  (11, 5, 62),
  (11, 9, 59),
  (12, 2, 99),
  (12, 9, 83),
  (13, 10, 81),
  (13, 6, NULL),
  (14, 3, 65),
  (14, 5, 53),
  (15, 4, NULL),
  (15, 2, 81),
  (16, 4, 92),
  (16, 3, 80),
  (17, 4, 88),
  (17, 5, 77),
  (17, 9, 63),
  (18, 4, 92),
  (18, 5, 91),
  (18, 7, 73),
  (19, 5, 65),
  (19, 2, 64),
  (20, 5, 87),
  (20, 1, 85),
  (21, 4, 54),
  (21, 1, 95),
  (22, 4, 71),
  (22, 2, NULL),
  (22, 1, 82),
  (23, 6, 63),
  (23, 8, 84),
  (24, 6, 100),
  (24, 4, 80),
  (25, 6, 56),
  (25, 2, 92),
  (26, 6, 76),
  (26, 7, 79),
  (27, 6, 75),
  (27, 2, 96),
  (27, 1, 71),
  (28, 6, 62),
  (28, 4, 84),
  (29, 6, 61),
  (29, 7, 67),
  (30, 7, 78),
  (30, 2, 85),
  (31, 7, 50),
  (31, 9, 55),
  (32, 7, 80),
  (32, 8, 63),
  (33, 7, 74),
  (33, 3, 50),
  (34, 7, 68),
  (34, 8, 77),
  (35, 7, 68),
  (35, 3, 63),
  (35, 4, 53),
  (36, 8, 53),
  (36, 6, 87),
  (36, 1, 80),
  (37, 8, 55),
  (37, 1, 61),
  (37, 9, NULL),
  (38, 8, 57),
  (38, 4, 86),
  (38, 7, 65),
  (39, 8, 76),
  (39, 10, 92),
  (39, 2, 87),
  (40, 8, 92),
  (40, 5, 95),
  (40, 4, 70);

-- تحقق سريع من عدد الصفوف:
SELECT (SELECT COUNT(*) FROM Departments) AS departments,
       (SELECT COUNT(*) FROM Students) AS students,
       (SELECT COUNT(*) FROM Instructors) AS instructors,
       (SELECT COUNT(*) FROM Courses) AS courses,
       (SELECT COUNT(*) FROM Enrollments) AS enrollments;

-- إعادة تشغيل فحص الـ FK.
SET FOREIGN_KEY_CHECKS = 1;

-- comparsion (= , != , >= , <= ,> , <)
select *
from students
where name='حسن علي'; -- equal 

select *
from students
where student_id != 13; -- not equal

select *
from students
where student_id >= 13; -- greater than and equal

-- logical (AND , OR , NOT)
-- AND : Both conditions be true 
-- OR : one condition is enough
-- Not : reverse condition 

select *
from students
where student_id >= 13 AND dept_id=2;

select *
from students
where student_id < 13 or dept_id=1 ;

select *
from students
where NOT student_id < 13 ;

select student_id, name, birth_date
from students
where student_id between 10 and 25;

select student_id, name, birth_date
from students
where student_id IN (2,10,20,44); -- IN = OR (the same result)

select student_id, name, birth_date
from students
where name like 'عبد %';

select student_id, name, birth_date
from students
where email is NOT null;

select student_id, name, birth_date
from students
order by student_id Asc
limit 5 offset 5; 

-- offset0 = page1
-- offset=page2   = 1*5=5
-- page3           = 2*5=10

-- Aggregate Functions ( Count - max - min - Avg - sum )
select count(*) As count1 from instructors;
select count(email) AS counts from students;

select avg(grade) from enrollments;
select count(grade) from enrollments;

select min(grade) from enrollments;
select max(grade) from enrollments;

select min(name) from students;
select max(name) from students;

select min(birth_date) from students;
select max(birth_date) from students;

select sum(grade) from enrollments;

select sum(grade) AS SUMM, avg(grade) AS AVerage, max(course_id)
from enrollments;
-- Group by AND HAVING

-- GROUP BY : split the rows into buckets, one bucket per value
-- HAVING : filter the buckets

SELECT dept_id, COUNT(*) AS students , group_concat(name SEPARATOR ', ') FROM Students 
GROUP BY dept_id 
ORDER BY students DESC ;

select course_id , count(*) from enrollments
group by course_id
having course_id >5
order by course_id ASC
limit 3;


SELECT dept_id, COUNT(*) AS students,
GROUP_CONCAT(name SEPARATOR ', ' ) AS names
FROM Students
GROUP BY dept_id;

-- String functions ( concat , upper , lower , concat with separator)

SELECT CONCAT(name,'  -  ',email) AS student 
FROM Students 
LIMIT 4 ;

SELECT CONCAT( 'Student:' , name) AS label 
FROM Students 
LIMIT 4 ;

SELECT name, UPPER(email) AS email_upper 
FROM Students 
LIMIT 4 ;

SELECT name, lower(Upper(email)) AS email_upper 
FROM Students 
LIMIT 4 ;

SELECT student_id,
CONCAT_WS( ' - ' , name, email, dept_id) AS label_ws,
CONCAT(name, ' - ' , email)
AS label
FROM Students WHERE student_id IN (1, 7);




SELECT dept_id, COUNT(*) AS students,
GROUP_CONCAT(name SEPARATOR ', ') AS names
FROM Students
GROUP BY dept_id;

select count(distinct dept_id)
from students;










SELECT name, LENGTH(name) AS chars , char_length(name) 
FROM Students 
LIMIT 4; -- BYTES


SELECT name, char_length(name) AS chars 
FROM Students 
LIMIT 4; -- number of characters


SELECT name, SUBSTRING(name, 1, 3) AS first_3 
FROM Students 
LIMIT 4; -- from 1st ch. To third ch.

SELECT name, SUBSTRING(name, 4) AS rest
FROM Students 
LIMIT 4; -- from 4th ch. To END

SELECT CONCAT('[', trim('            Ahmed     '), ']') AS trimmed;
SELECT CONCAT('[', ltrim('            Ahmed     '), ']') AS trimmed;
SELECT CONCAT('[', Rtrim('            Ahmed     '), ']') AS trimmed;

SELECT replace(email, '@uni.edu', '@gmail.com') AS rest
FROM Students 
LIMIT 4;

-- Date and Time functions (CURDATE, CURTIME, NOW , YEAR , MONTH, DAY)

select now();
select curdate();
select current_date();

select curtime();

select year(birth_date) AS years, count(*)
from students
group by year(birth_date)
order by Year(birth_date) ASC;

-- DATEDIFF: days since birth
-- DATE_FORMAT codes : %Y , %m , %M , %d , %W
-- TIMESTAMPDIFF : DAY , Year , Month , HOUR , Minute
-- DATE_ADD

select name , datediff(curdate(), birth_date) from students ;
 
select name , DATE_FORMAT(birth_date, '%W' ) from students;

select name , TIMESTAMPDIFF(Hour,birth_date,curdate()) from students;

select name , date_add(birth_date, interval 10 Month) from students;
select name , date_sub(birth_date, interval 10 YEAR) from students;
-- Number functions (Round, CEil, Floor, )
-- CAST function 

select round(75.111);
select Ceil(75.111);
select floor(75.111);

Alter table students
ADD constraint fk_students_departments
foreign key (dept_id) references departments(dept_id)
on update cascade
on delete cascade;


Alter table deletedstudents
ADD constraint fk_deletedstudents_departments
foreign key (dept_id) references departments(dept_id);

Alter table instructors
ADD constraint fk_instructors_manager
foreign key (manager_id) references instructors(instructor_id);


SELECT DISTINCT dept_id FROM Students
WHERE dept_id NOT IN (SELECT dept_id FROM Departments);


select s.student_id, s.name, d.dept_name ,s.depart_id
from students s
Natural join departments d;

select c.course_name, i.name 
from courses c
join instructors i
using (instructor_id);

SELECT d.dept_name, s.name
FROM Departments d
LEFT JOIN Students s ON s.depart_id = d.dept_id 
UNION ALL
SELECT d.dept_name, s.name
FROM Departments d
right JOIN Students s ON s.depart_id = d.dept_id;

select s.name, c.course_name, e.grade, d.dept_name
from enrollments e
join students s on s.student_id = e.student_id
join courses c on c.course_id = e.course_id
join departments d on s.depart_id = d.dept_id;


select avg(e.grade) AS avgerage, d.dept_name
from departments d
join students s on s.depart_id = d.dept_id
join enrollments e on e.student_id=s.student_id
group by d.dept_name





























