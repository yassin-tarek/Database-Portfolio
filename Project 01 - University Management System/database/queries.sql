/*
=========================================
- BASIC SELECT CHALLENGES
=========================================
*/
-- 1. Display all students.

	select * from students;

-- 2. Display only:	- student_name   - email
	
    select student_name , email from students;
    
-- 3. Find students older than 21.
	
    select * from students where age > 21;
    
-- 4. Find students from the Computer Science department.

	select * from students where department_id = 1;

-- 5. Find students whose names start with 'A'.

	select * from students where student_name like 'A%';

-- 6. Find students aged between 20 and 25.
	
    select * from students where age between 20 and 25;
    
-- 7. Find students without emails.
	
    select * from students where email is null;
    
/*
=========================================
- SORTING & LIMITING
=========================================
*/
-- 8. Display students from oldest to youngest.
	
	select * from students order by age desc;
    
-- 9. Display the top 3 oldest students.

	select * from students order by age desc limit 3;

-- 10. Display students sorted by:	- department_id		- then age

	select * from students order by department_id , age;

/*
=========================================
- AGGREGATE FUNCTIONS
=========================================
*/
-- 11. Count all students.

	select count(*) as total_students from students;

-- 12. Find the average student age.

	select avg(age) as avg_age from students;

-- 13. Find the oldest student age.

	select * from students where age = (select max(age) from students);

-- 14. Find the youngest student age.

	select * from students where age = (select min(age) from students);

-- 15. Count students in each department.

	select department_id , count(student_id) as total_students from students 
    group by department_id;

-- 16. Show departments that have more than 2 students. (Hint: HAVING)

	select department_id , count(student_id) as total_students from students 
    group by department_id 
    having total_Students > 2;

/*
=========================================
- UPDATE & DELETE
=========================================
*/
-- 17. Change a student's email.

	update students 
    set email = 'ahmed@workbench.com'
	where student_id = 1 ;
    
-- 18. Increase every student's age by 1.

	update students 
    set age = age + 1
    where student_id > 0;

-- 19. Move a student to another department.

	update students
    set department_id = 1
    where student_id = 7;
    
-- 20. Delete students younger than 18.

	delete from students 
    where age < 18 and student_id > 0; -- student_id > 0 due to safe mode 

/*
=========================================
- JOIN CHALLENGES
=========================================
*/
-- 21. Display:    Student Name + Department Name    (INNER JOIN)

	select student_name , department_name from students as s inner join departments as d
    on s.department_id = d.department_id;

-- 22. Display all students, including students	without a department.    (LEFT JOIN)

	select student_name , department_name from students as s left join departments as d
    on s.department_id = d.department_id;
	
-- 23. Display:		Course Name + Department Name

	select course_name , department_name from courses as c inner join departments as d
    on c.department_id = d.department_id;

-- 24. Display:		Student Name + Course Name + grade		(Use multiple JOINs)

	select student_name , course_name , grade from students as s 
    inner join enrollment as e
    on s.student_id = e.student_id
    inner join courses as c
    on c.course_id = e.course_id;
    
/*
=========================================
- RELATIONSHIP CHALLENGES
=========================================
*/
-- 25. Find how many students are enrolled in each course.

	select course_id , count(student_id) as total_students from enrollment group by course_id;

-- 26. Find departments that have no students.		(Hint: LEFT JOIN or NOT EXISTS)

	select * from students as s left join departments as d
    on s.department_id = d.department_id
    having d.department_id is null;

/*
=========================================
- SUBQUERY CHALLENGES
=========================================
*/
-- 27. Find students older than the average student age.

	select * from students where age > (
    select avg(age) from students
    );

-- 28. Find the oldest student.

	select * from students where age = (
    select max(age) from students
    );

-- 29. Find students who belong to existing	departments.    (Hint: EXISTS)

	SELECT * FROM students s WHERE EXISTS
(
    SELECT *
    FROM departments d
    WHERE d.department_id = s.department_id
);

-- 30. Find the department with the highest	number of students. (Hint: GROUP BY + Subquery)

SELECT MAX(student_count) FROM (
    SELECT COUNT(student_id) AS student_count
    FROM students
    GROUP BY department_id
) AS department_counts; 

-- 31. Find students whose age is greater than ALL students in the Artificial Intelligence department.	(Hint: ALL)

	select * from students where age =(
	select max(age) from (
	select * from students where department_id = 3) as AI_department);

/*