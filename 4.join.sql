-- users table
create table users(
  id serial primary key,
  user_name varchar(50) not null
)

-- posts table
create table posts(
  id serial primary key,
  title text not null,
  user_id integer references users(id)
)

-- user data
insert into users (user_name) values('Akash'), ('Batash'), ('Sagor'), ('Nodi');

-- post data
INSERT INTO posts (title, user_id) VALUES
('My First Blog Post', 1),
('Learning PostgreSQL', 1),
('JavaScript Tips', 2),
('React vs Vue', 2),
('Travel Adventures', 4),
('Photography Guide', 4),
('Advanced SQL Queries', 1),
('Web Development Trends', 2);

insert into posts (title) values ('Python for Beginners'), ('Machine Learning Basics');



-- join -> combines 2 or table
-- join = inner join
-- left join = left outer join
-- right join = right outer join
-- full join = full outer join


-- inner join -> Returns matching rows from both tables
select * from posts 
join users on posts.user_id = users.id;

select * from posts 
inner join users on using(user_id);                 -- if both have same column

-- retrive all post title with their username
select title, user_name from posts                  -- it keeps only the posts whoes p.user_id = u.id
join users on posts.user_id = users.id;

-- retrive all post id, title with their username 
select p.id, title, user_name from posts as p       -- if 2 column has same name then use alyas or obj structure
inner join users as u on p.user_id = u.id;


-- left join -> Returns all rows from left table + matching rows from right (NULL if no match)
select * from posts 
left join users on posts.user_id = users.id;


-- right join -> Returns all rows from right table + matching rows from left (NULL if no match)
select * from posts 
right join users on posts.user_id = users.id;


-- full join -> Returns all rows from both tables (NULLs where no match)
select * from posts 
full join users on posts.user_id = users.id;



create table employees(
  emp_id int,
  emp_name varchar(50),
  dept_id int
);

create table departments(
  dept_id int,
  dept_name varchar(50)
);

INSERT INTO employees (emp_id, emp_name, dept_id)  VALUES (1, 'John Smith', 101), (2, 'Sarah Johnson', 102);
INSERT INTO departments (dept_id, dept_name) VALUES (101, 'Engineering'), (102, 'Marketing');

select * from employees;
select * from departments;

-- cross join -> Returns product (every row from table1 × every row from table2)
select * from employees cross join departments;

-- natural join -> Automatically joins on columns with same name (if no common column then cross)
select * from employees natural join departments;




