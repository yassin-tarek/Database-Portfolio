/*
=========================================
FINAL BOSS CHALLENGE
=========================================

Create a report that shows:

- Department Name
- Number of Students
- Average Student Age
- Oldest Student Age

Requirements:

- Use JOIN
- Use GROUP BY
- Use Aggregate Functions
- Use ORDER BY

Bonus Challenge:
Add the Average grades for each department
to the report.
*/
	select d.department_name, count(DISTINCT s.student_id) as Number_of_Students , avg(s.age) as avg_age , max(s.age) as oldest_students ,avg(e.grade) as avg_grades
    from students as s 
    inner join departments as d 
    on s.department_id = d.department_id
    inner join enrollment as e
    on e.student_id = s.student_id
    group by d.department_name;