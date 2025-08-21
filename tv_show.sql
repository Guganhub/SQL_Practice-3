-- Many to Many relationship 
use tv_db;
create table reviewers ( id int primary key auto_increment, first_name varchar(50) not null, last_name varchar(50) not null);

create table series ( id int primary key auto_increment, title varchar(100), released_year year, genre varchar(100));

create table reviews (id int primary key auto_increment, rating decimal(2,1), series_id int ,reviewer_id int,foreign key(series_id) references series(id), foreign key(reviewer_id) references reviewers(id) );


INSERT INTO series (title, released_year, genre) VALUES
('Archer', 2009,'Animation'),('Arrested Development', 2003,'Comedy'),
("Bob's Burgers", 2011,'Animation'),('Bojack Horseman', 2014,'Animation'),
("Breaking Bad", 2008,'Drama'),('Curb Your Enthusiasm', 2000,'Comedy'),
("Fargo", 2014,'Drama'),('Freaks and Geeks', 1999,'Comedy'),
('General Hospital', 1963,'Drama'),('Halt and Catch Fire', 2014,'Drama'),
('Malcolm In The Middle', 2000,'Comedy'),('Pushing Daisies', 2007,'Comedy'),
('Seinfeld', 1989,'Comedy'),('Stranger Things', 2016,'Drama');

select * from series;

INSERT INTO reviewers (first_name, last_name) VALUES ('Thomas','Stoneman'),('Wyatt','Skaggs'),('Kimbra','Masters'),('Domingo','Cortes'),('Colt','Steele'),('Pinkie','Petit'),('Marlon','Crafford');

select * from reviewers;

INSERT INTO reviews(series_id, reviewer_id, rating) VALUES
(1,1,8.0),(1,2,7.5),(1,3,8.5),(1,4,7.7),(1,5,8.9),(2,1,8.1),(2,4,6.0),(2,3,8.0),(2,6,8.4),(2,5,9.9),(3,1,7.0),(3,6,7.5),(3,4,8.0),(3,3,7.1),(3,5,8.0),(4,1,7.5),(4,3,7.8),(4,4,8.3),(4,2,7.6),(4,5,8.5),
(5,1,9.5),(5,3,9.0),(5,4,9.1),(5,2,9.3),(5,5,9.9),(6,2,6.5),(6,3,7.8),(6,4,8.8),(6,2,8.4),(6,5,9.1),
(7,2,9.1),(7,5,9.7),(8,4,8.5),(8,2,7.8),(8,6,8.8),(8,5,9.3),(9,2,5.5),(9,3,6.8),(9,4,5.8),(9,6,4.3),(9,5,4.5),
(10,5,9.9),(13,3,8.0),(13,4,7.2),(14,2,8.5),(14,3,8.9),(14,4,8.9);

select * from reviews;

select * from series;

select title, rating from series join reviews on series.id = reviews.series_id;

select title, avg(rating) as average_rating from series join reviews on series.id = reviews.series_id group by title order by average_rating;

select first_name, last_name , rating from reviewers join reviews on reviewers.id = reviews.reviewer_id;

select title as 'unreviewed_series' from series left join reviews on series.id = reviews.series_id where rating is null;

select genre, avg(rating) from series join reviews on series.id = reviews.series_id group by genre;

select first_name, last_name, 
count(rating) as rating, 
ifnull(min(rating),0) as Min,
ifnull(max(rating),0) as Max,
round(ifnull(avg(rating),0)) as Avg,
case
when count(rating) > 0 then 'Active'
else 'Inactive' end as Status
from reviewers left join reviews on reviewers.id = reviews.reviewer_id group by first_name,last_name;


select title, rating , concat(first_name,' ',last_name) as reviewer from series join reviews on series.id = reviews.series_id join reviewers on reviewers.id = reviews.reviewer_id;

select title, rating , concat(first_name,' ',last_name) as reviewer, genre from series join reviews on series.id = reviews.series_id join reviewers on reviewers.id = reviews.reviewer_id;

--  views
create view full_reviews as select title, rating , concat(first_name,' ',last_name) as reviewer, genre from series join reviews on series.id = reviews.series_id join reviewers on reviewers.id = reviews.reviewer_id;

select * from full_reviews;

-- Having clause
select title , avg(rating) from full_reviews group by title having count(rating) > 2;

-- with rollup
 select title , avg(rating) from full_reviews group by title with rollup;
 
 CREATE TABLE employees (
    emp_no INT PRIMARY KEY AUTO_INCREMENT,
    department VARCHAR(20),
    salary INT
);
 
INSERT INTO employees (department, salary) VALUES
('engineering', 80000),
('engineering', 69000),
('engineering', 70000),
('engineering', 103000),
('engineering', 67000),
('engineering', 89000),
('engineering', 91000),
('sales', 59000),
('sales', 70000),
('sales', 159000),
('sales', 72000),
('sales', 60000),
('sales', 61000),
('sales', 61000),
('customer service', 38000),
('customer service', 45000),
('customer service', 61000),
('customer service', 40000),
('customer service', 31000),
('customer service', 56000),
('customer service', 55000);

-- over() 
select emp_no, department, avg(salary) over() from employees;
-- partition by 
select emp_no , department,avg(salary) over(partition by department) from employees;

-- order by
select emp_no , department, salary,sum(salary) over(partition by department order by salary desc) as rolling_dept, sum(salary) over(partition by department) as salary from employees;

-- Rank
select emp_no, department, salary, rank() over(partition by department order by salary desc) as dept_salary_rank, rank() over(order by salary desc) as overall_salary_rank from employees;

-- RowNumber 
select emp_no, department, salary, row_number() over(partition by department order by salary desc) as'row_number' ,rank() over(partition by department order by salary desc) as dept_salary_rank, rank() over(order by salary desc) as overall_salary_rank from employees;

-- dense rank
select emp_no, department, salary, row_number() over(partition by department order by salary desc) as'row_number' ,rank() over(partition by department order by salary desc) as dept_salary_rank, rank() over(order by salary desc) as overall_salary_rank, dense_rank() over(order by salary desc) as 'Dense_Rank' from employees;