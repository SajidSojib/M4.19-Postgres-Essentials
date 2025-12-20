create table students(
  student_id int2 primary key,
  first_name varchar(50) not null,
  last_name varchar(50) not null,
  email varchar(100) unique not null,
  phone varchar(20),
  country varchar(50),
  enrollment_date date default current_date
);

create table courses(
  course_id int2 primary key,
  course_title varchar(150) not null,
  category varchar(50) not null,
  price numeric(10,2) not null check (price>0),
  instructor varchar(100) not null,
  published_year int2
)

create table enrollments(
  enrollment_id int2 primary key,
  student_id int2 references students(student_id),
  course_id int2 references courses(course_id),
  enrollment_date date default current_date,
  progress_percentage int2 check (progress_percentage between 0 and 100),
  paid_amount numeric(10,2) check (paid_amount>0)
)









