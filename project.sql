-- table for Books
Create Table books
(
    book_id INT primary KEY,
    title VARCHAR(100),
    author VARCHAR(100),
    category varchar(50),
    total_copies INT
);
-- table for students
Create table students
(
    student_id int primary key,
    name varchar(100),
    email VARCHAR(100),
    enroll_date DATE

);
-- table for books that are issued issued 
create table issuedBooks
(
    issued_id INT primary key,
    book_id INT,
    student_id INT,
    issue_date DATE,
    return_date date,
    FOREIGN KEY(book_id) REFERENCES books(book_id),
    FOREIGN KEY(student_id) REFERENCES students(student_id)
);

-- data for examples testes
INSERT into books
values
    (1, 'Harry Potter and the Philosopher''s Stone', 'J.K. Rowling', 'Fantasy', 5);
INSERT into books
values
    (2, 'Harry Potter and the Chamber of Secrets', 'J.K. Rowling', 'Fantasy', 4);
INSERT into books
values
    (3, 'Harry Potter and the Prisoner of Azkaban', 'J.K. Rowling', 'Fantasy', 6);
INSERT into books
values
    (4, 'Harry Potter and the Goblet of Fire', 'J.K. Rowling', 'Fantasy', 3);
INSERT into books
values
    (5, 'Harry Potter and the Order of the Phoenix', 'J.K. Rowling', 'Fantasy', 2);
INSERT into books
values
    (6, 'Harry Potter and the Half-Blood Prince', 'J.K. Rowling', 'Fantasy', 5);
INSERT into books
values
    (7, 'Harry Potter and the Deathly Hallows', 'J.K. Rowling', 'Fantasy', 4);
INSERT into books
values
    (8, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 8);
INSERT into books
values
    (9, 'Linchpin', 'Seth Godin', 'Business', 10);
INSERT into books
values
    (10, 'The Power of Habit', 'Charles Duhigg', 'Self-Help', 6);




-- example data for students
INSERT into students
values
    (101, 'nancy david', 'nancy@yahoo.com', '2026-01-15');
INSERT into students
values
    (102, 'ram mohan', 'ram@yahoo.com', '2026-01-20');
INSERT into students
values
    (103, 'krish vats', 'krish@yahoo.com', '2026-03-15');
INSERT into students
values
    (104, 'vanshu dixit', 'vansu@hotmail.com', '2026-03-22');
INSERT into students
values
    (105, 'harshit yadav', 'harshit@gmail.com', '2026-03-01');


-- example data for issued books
INSERT into issuedBooks
values
    (1, 1, 101, '2026-04-01', NULL);
INSERT into issuedBooks
values
    (2, 2, 102, '2026-03-01', NULL);
INSERT into issuedBooks
values
    (3, 6, 104, '2026-03-11', NULL);
INSERT into issuedBooks
values
    (4, 3, 103, '2026-04-15', NULL);
INSERT into issuedBooks
values
    (5, 9, 105, '2026-03-17', NULL);
INSERT into issuedBooks
values
    (6, 10, 105, '2026-03-09', NULL);
INSERT into issuedBooks
values
    (7, 3, 103, '2026-02-04', NULL);
INSERT into issuedBooks
values
    (8, 1, 104, '2026-01-16', NULL);
INSERT into issuedBooks
values
    (9, 2, 105, '2026-02-14', NULL);
INSERT into issuedBooks
values
    (10, 6, 103, '2026-03-07', NULL);



-- performing query =1(students who have issued books for more than 14 days )
select s.student_id , s.name, s.email, b.title, i.issue_date
from issuedBooks i, students s, books b
where i.student_id = s.student_id and i.book_id = b.book_id
    AND i.return_date IS NULL
    AND DATEDIFF(DAY, i.issue_date, GETDATE()) > 14;

-- performing query =2(most popular book by categotry)
SELECT b.category, count(i.issued_id) as total_issued
from issuedBooks i
    join books b on i.book_id = b.book_id
group by b.category
order by total_issued desc;

-- performing query =3(delete students who have not issued any book in the last 3 years)
delete from students
where student_id not in
(
    select distinct student_id
from issuedBooks
WHERE DATEDIFF(YEAR, issue_date, GETDATE()) <= 3
);