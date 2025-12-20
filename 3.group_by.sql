select * from students2

  
-- group by -> groups rows that have the same values into summary rows, used with aggregate functions
select * from students2 group by country;        -- error
select country from students2 group by country;

-- total student, avg age from a country 
select country, count(*), avg(age) from students2 group by country;

-- count student of a grade
select grade, count(*) from students2 group by grade;




---------- filtering with group by -----------
-- WHERE filters rows BEFORE grouping
-- HAVING filters groups AFTER grouping (works on aggregated data).

-- courses with more than 3 students                   
select course, count(*) from students2 group by course having count(*)>3;    

-- countries where avg age > 21
select country, avg(age) from students2 group by country having avg(age)>21;
      






















