-- create database book_store;

use book_store;

-- CREATE TABLE books 
-- 	(
-- 		book_id INT NOT NULL AUTO_INCREMENT,
-- 		title VARCHAR(100),
-- 		author_fname VARCHAR(100),
-- 		author_lname VARCHAR(100),
-- 		released_year INT,
-- 		stock_quantity INT,
-- 		pages INT,
-- 		PRIMARY KEY(book_id)
-- 	);

-- INSERT INTO books (title, author_fname, author_lname, released_year, stock_quantity, pages)
-- VALUES
-- ('The Namesake', 'Jhumpa', 'Lahiri', 2003, 32, 291),
-- ('Norse Mythology', 'Neil', 'Gaiman',2016, 43, 304),
-- ('American Gods', 'Neil', 'Gaiman', 2001, 12, 465),
-- ('Interpreter of Maladies', 'Jhumpa', 'Lahiri', 1996, 97, 198),
-- ('A Hologram for the King: A Novel', 'Dave', 'Eggers', 2012, 154, 352),
-- ('The Circle', 'Dave', 'Eggers', 2013, 26, 504),
-- ('The Amazing Adventures of Kavalier & Clay', 'Michael', 'Chabon', 2000, 68, 634),
-- ('Just Kids', 'Patti', 'Smith', 2010, 55, 304),
-- ('A Heartbreaking Work of Staggering Genius', 'Dave', 'Eggers', 2001, 104, 437),
-- ('Coraline', 'Neil', 'Gaiman', 2003, 100, 208),
-- ('What We Talk About When We Talk About Love: Stories', 'Raymond', 'Carver', 1981, 23, 176),
-- ("Where I'm Calling From: Selected Stories", 'Raymond', 'Carver', 1989, 12, 526),
-- ('White Noise', 'Don', 'DeLillo', 1985, 49, 320),
-- ('Cannery Row', 'John', 'Steinbeck', 1945, 95, 181),
-- ('Oblivion: Stories', 'David', 'Foster Wallace', 2004, 172, 329),
-- ('Consider the Lobster', 'David', 'Foster Wallace', 2005, 92, 343);

select * from books;

select concat('h','i');

select concat(author_fname,' ',author_lname) as fullname from books;

select concat_ws('-',author_fname,'hi ',author_lname) as full_name from books;

select substring('Hello World',2,2) as Substring;

select substring(title,1,15) as title from books;

select concat(
	substr(title , 1, 10),
    '...') 
    as short_title from books;
    
SELECT 
    CONCAT(SUBSTR(author_fname, 1, 1),
            '.',
            SUBSTR(author_lname, 1, 1),
            '.') AS Author_Initial
FROM
    books;
    
    
select replace(title, ' ','-') as title from books;


select reverse(author_fname) as name from books;

select char_length(title) as title_length, title from books;

select ucase('hello world');

select upper(title) as upper from books;

select concat('I Love ',upper(title), '!!!') as title from books;

select reverse(upper('Why does my cat look at me with such hatred'));

select replace(title, ' ', '->') as title from books;

select author_lname as forwards ,reverse(author_lname) as backwards from books;

select upper(concat(author_fname,' ',author_lname)) as 'full name in caps' from books;

select concat(title,' was released in ', released_year) as blurb from books; 

select title, char_length(title) as 'character count' from books;

select concat(substr(title,1,10),'...') as short_title,  concat(author_lname,',',author_fname) as author, concat(stock_quantity,' in stock') as quantity from books;

INSERT INTO books(title, author_fname, author_lname, released_year, stock_quantity, pages)VALUES ('10% Happier', 'Dan', 'Harris', 2014, 29, 256),('fake_book', 'Freida', 'Harris', 2001, 287, 428),('Lincoln In The Bardo', 'George', 'Saunders', 2017, 1000, 367);

select distinct author_lname from books;

select distinct released_year from books;

select distinct concat(author_fname,' ',author_lname) from books;

select book_id,author_fname, author_lname from books order by author_fname;

select book_id, author_fname, author_lname from books order by author_lname desc;

select author_fname, author_lname,released_year from books order by author_fname desc, released_year;

select author_fname, author_lname,released_year from books order by released_year desc limit 5;

select title, author_fname from books where author_fname like '%da%';

select title from books where title like '%:%';

select title from books where title like '%stories%';

select title,pages from books order by pages desc limit 1;

select concat(title, ' - ' ,released_year) as 'summary' from books order by released_year desc limit 3;

select title,author_lname from books where author_lname like '% %';

select title, released_year, stock_quantity from books order by stock_quantity, released_year desc limit 3;

select title, author_lname from books order by author_lname,title;

select upper(concat('my favorite author is ',author_fname, ' ',author_lname,'!')) as 'yell' from books order by author_lname;

select count(*)  from books;

select count(*) from books where title like '%the%';

select author_lname from books group by author_lname;

select title  ,count(*) from books group by title;

select author_lname, count(*) as 'books_written' from books group by author_lname order by books_written desc;

select released_year , count(*) as year from books group by released_year order by released_year;

select min(pages) from books;

select title, released_year from books where released_year = (select min(released_year) from books);

select author_lname, min(released_year), max(released_year) from books group by author_lname;

select author_lname ,sum(pages) from books group by author_lname;

select avg(pages) from books;

select released_year, avg(stock_quantity) from books group by released_year;

select count(*) from books;

select released_year, count(*) from books group by released_year;

select sum(stock_quantity) from books;

select author_fname , author_lname, avg(released_year) from books group by author_fname, author_lname;

select concat(author_fname,' ',author_lname) as fullname, pages from books where pages = (select max(pages) from books);

select released_year as 'year', count(*) as books, avg(pages) as 'avg pages' from books group by released_year order by released_year;

create table people (name varchar(100), birthDate date, birthTime time, birthDT datetime);

insert into people (name, birthDate, birthTime, birthDT) values("Elton", '1999-08-25', '01:05:00','1999-08-25 01:05:00'),("Elton1", '1999-09-25', '02:05:00','1999-09-25 02:05:00'),("Elton3", '1999-10-25', '03:05:00','1999-10-25 03:05:00');

Select * from people;

select curtime();

select now();

insert into people (name, birthDate, birthTime, birthDT) values("Elton2", curdate(), curtime(),now());

select birthDate , date_format(birthDate,'%b') from people;

select birthDate,datediff(curdate(),birthdate) from people;

select birthDate,datediff(curdate(),birthdate), date_add(birthDate , interval 10000 Day) as '10000th day' from people;

create table captions (text varchar(100), created_at timestamp default current_timestamp, updated_at timestamp on update current_timestamp);

insert into captions (text ) values ('sunset2');

update captions set text ='sunset3' where text = 'sunset';

select * from captions;

-- To print current time
select curtime();

-- current date
select curdate();

-- current day of the week

select dayofweek(curdate());

-- name of the day
select dayname(curdate());

-- mm/dd/yyyy format
 select date_format(curdate() , '%m/%d/%Y') as today;

-- january 2nd at 3:15 & April 1st at 10:18
select date_format(now(), '%M %D at %k: %i');
-- create tweets table with tweet username and created time

create table tweets (username varchar(100), tweet varchar(100) , created_at timestamp default current_timestamp);

insert into tweets (username , tweet) values ('Gugan25', 'my first tweet');

select * from tweets;

use book_store;
select * from books where released_year !=2007;

select * from books where released_year >1999;
select * from books;
select title, author_lname,released_year from books where author_lname like'%E%' and released_year > 2000 ;



select * from books where released_year > 2004 and released_year <2015;

-- in operator
select * from books where author_lname in ('Carver', 'Lahiri', 'Smith');



select * from books where released_year between 2004 and 2015;

-- case statements
select title, released_year,
	case
		when released_year >= 2000 then 'modern lit'
        else '20th century lit'
        end as genre
from books;





SELECT 
    title,
    stock_quantity,
    CASE
        WHEN stock_quantity BETWEEN 0 AND 40 THEN '*'
        WHEN stock_quantity BETWEEN 41 AND 70 THEN '**'
        WHEN stock_quantity BETWEEN 71 AND 100 THEN '***'
        WHEN stock_quantity BETWEEN 101 AND 150 THEN '****'
        ELSE '*****'
    END AS stock
FROM
    books;
    
   --  select all books written before 1980
       select * from books where released_year < 1980;
       
       -- select all books from eggers or chabon
       select * from books where author_lname = 'eggers' or author_lname = 'chabon';
       
       -- select all books written by lahiri published after 2000
       select * from books where author_lname = 'lahiri' and released_year > 2000;
       
       -- select all books with pages counts between 100 and 200
       select * from books where pages between 100 and 200;
       
       -- select all books writtem by author_lname whose names starts in C and S
       select * from books where author_lname like 'c%' or author_lname like 's%';
       select title, author_lname from books where substr(author_lname, 1,1) in ('C', 'S');
       
      --  display all the books according to given conditions
       select title , author_lname,
       case
			when title like '%stories%' then 'short stories'
            when title like '%just kids%'  then 'memoir'
            when title like '%Heartbreaking%'  then 'memoir'
            else 'novel'
            end as type
            from books;
       
       -- dispaly count of books written by author
       select author_fname, author_lname , 
       case
        when count(*) = 1 then '1 Book'
        else concat(count(*),' books')
        end as count
       from books group by author_fname ,author_lname;
       
       -- named constraint and check constraint
       create table user (username varchar(50), age int, constraint age_below_18 check(age>=18));
       
       drop table user;
       
       insert into user (username , age) values ('gugan',18);
       insert into user (username , age) values ('gugan',17);
       
       -- alter table
       
       alter table user add column city varchar(25);
       
       desc user;
       
       rename table user to users;
       
       desc users;