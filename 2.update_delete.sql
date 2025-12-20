select id, first_name, email from students2;

-- Update Table
update students2 set email = 'default@gamil.com'     -- X must specify which column to update

update table_name set what_to_update where condition(where_to_update);

update students2 set email = 'default@gamil.com' where email is null;
update students2 set first_name = 'Sojib' where id = 1;