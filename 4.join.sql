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


-- inner join -> keeps only the related column
-- join = inner join
select * from posts 
join users on posts.user_id = users.id;

select * from posts 
inner join users on posts.user_id = users.id;

-- retrive all post title with their username
select title, user_name from posts                  -- it keeps only the posts whoes p.user_id = u.id
join users on posts.user_id = users.id;

-- retrive all post id, title with their username 
select p.id, title, user_name from posts as p       -- if 2 column has same name then use alyas or obj structure
inner join users as u on p.user_id = u.id;





