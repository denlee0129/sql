--Схемы
create table students (
id serial primary key,
full_name text not null, 
email text not null unique,
birth_date date,
enrollment_date date default now()
);
select * from students;

create table courses (
id serial primary key,
course_name text not null,
teacher_name text not null,
credits integer not null check(credits > 0)
);
select * from courses;

create table grades (
id serial primary key,
student_id integer references students(id) not null,
course_id integer references courses(id) not null,
grade integer not null check (grade between 0 and 100),
unique (student_id, course_id)
);
select * from grades;

--Заполнение таблиц
insert into courses (course_name, teacher_name, credits)
values ('Python', 'Alex', 3),
	   ('SQL', 'Deni', 4),
	   ('Math', 'Dima', 2);
select * from courses;

insert into students(full_name, email, birth_date)
values ('Deni', 'liden01@icloud.com', '2009-01-04'),
	   ('Alex', 'alex243@gmail.com', '2007-03-23'),
	   ('Dima', 'dim103a@gmail.com', '2005-11-07');
select * from students;

insert into grades (student_id, course_id, grade)
values (1, 2, 80),
	   (2, 1, 90),
	   (3, 3, 87),
	   (1, 1, 79);
select id, full_name from students;
select id, course_name from courses;
select * from grades;

--обновление данных
update students 
set email = 'alexi948@gmail.com'
where id = 2;
update students 
set birth_date = '2006-11-01'
where id = 3;
select * from students;

--удаление данных студента 
delete from grades
where student_id = 3;
delete from students
where id = 3;
select * from grades;
select * from students;
select * from courses;

--проверка
select s.full_name, c.course_name, g.grade
from grades g
join students s on s.id = g.student_id
join courses c on c.id = g.course_id;