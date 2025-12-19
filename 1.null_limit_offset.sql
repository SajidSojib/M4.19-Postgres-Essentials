alter table students2 alter column email drop not null;

INSERT INTO students2
(first_name, last_name, age, grade, course, dob, blood_group, country)
VALUES
('Forid', 'Sheikh', 18, 'F', 'Computer Science', '2004-02-15', 'O+', 'UK')


---------- Null ---------
select null = null                  -- null
select null != null                 -- null
select null <> null                 -- null

-- select students where email is null
select * from students2 where email is null;

-- select students where email is not null
select * from students2 where email is not null;


-- coalesce -> returns the first non-NULL value from a list.
select coalesce(2, null, null,3);               -- 2
select coalesce(null, null, 2, 3);              -- 2
select coalesce(null, null, 3, 2);              -- 3

select 
  first_name, age, coalesce(email, 'Not Provided') as email
from students2;



-- limit
select 
  first_name, age, email
from students2 limit 5;

-- ofsset
select 
  first_name, age, email
from students2 offset 25;

-- Pegination
select 
  id, first_name, age, email
from students2 offset 5*2 limit 5;




