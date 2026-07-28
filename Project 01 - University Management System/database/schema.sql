drop database if exists university_db;
create database if not exists university_db;
use university_db;
create table if not exists Departments (
department_id int primary key auto_increment,
department_name varchar(100)
);
create table if not exists Students (
student_id int primary key auto_increment ,
student_name varchar(100) not null,
age int ,
email varchar(100) unique,
department_id int ,
foreign key(department_id) references departments(department_id) on update cascade on delete cascade
);

create table if not exists Courses (
course_id int primary key auto_increment ,
course_name varchar(100) ,
department_id int ,
foreign key(department_id) references departments(department_id) on update cascade on delete cascade
);

create table if not exists Enrollment (
student_id int ,
course_id int ,
grade int ,
created_at datetime default now(),
PRIMARY KEY (student_id, course_id),
foreign key(student_id) references students(student_id) on update cascade on delete cascade ,
foreign key(course_id) references Courses(course_id) on update cascade on delete cascade
);