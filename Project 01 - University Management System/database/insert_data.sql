
insert into departments (department_name)
values('Computer Science'),
	  ('Information Systems'),
      ('Artificial Intelligence'),
      ('Cyber Security'),
      ('Engineering');
      
insert into students (student_name,age,email,department_id)
values( 'Ahmed khaled' , 22 , 'ahmed@mysql.com' ,null ),
	  ( 'amgad waleed' , 24 , 'amgad@home.com' , 3 ),
	  ( 'mohamed salah' , 20 , 'mohamed@liverpool.com' , 2 ),
	  ( 'emam aashour' , 23 , 'emam@elahly.com' , 5 ),
	  ( 'yassin tarek' , 22 , 'yassin@course.com' , 1 ),
	  ( 'maged salah' , 25 , 'maged@work.com' , 2 ),
	  ( 'mohamed yehia' , 18 , 'mohamed@school.com' , 3 ),
	  ( 'adel emam' , 19 , 'adel@tv.com' , 3 ),
	  ( 'big ramy' , 20 , 'ramy@gym.com' , 3 ),
	  ( 'elon mask' , 21 , 'mask@nasa.com' , 4 );
      
      insert into courses (course_name , department_id) 
      values( 'Database Systems' , 1 ),
			( 'Operating Systems' , 1 ),
			( 'Algorithms' , 1 ),
			( 'Programming Fundamentals' , 1 ),
			( 'Computer Networks' , 2 ),
			( 'Artificial Intelligence' , 3 ),
			( 'Machine Learning' , 3 ),
			( 'Cyber Security' , 4 ),
            ( 'civil engineering' , 5 );
      
      insert into enrollment (student_id , course_id , grade)
      values( 2 , 6 , 80 ),
			( 2 , 7 , 88 ),
			( 3 , 5 , 90 ),
			( 5 , 1 , 98 ),
			( 5 , 2 , 99 ),
			( 5 , 3 , 97 ),
			( 5 , 4 , 99 ),
			( 7 , 6 , 88 ),
			( 7 , 7 , 78 ),
			( 8 , 6 , 90 ),
			( 8 , 7 , 75 ),
			( 9 , 6 , 86 ),
			( 9 , 7 , 88 ),
			( 6 , 5 , 90 ),
			( 10 , 8 , 91 );
  