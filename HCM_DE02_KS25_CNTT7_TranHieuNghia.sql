create database LibraryManagement;
use LibraryManagement;

create table Book(
    book_id varchar(10) primary key,
    book_name varchar(255) not null,
    author varchar(100),
    publication_year int,
    quantity int default 0
);


create table Reader(
    reader_id varchar(10) primary key,
    full_name varchar(100) not null,
    email varchar(100),
    phone varchar(15),
    date_of_birth date
);


create table Borrow_Card(
    borrow_id varchar(10) primary key,
    borrow_date date,
    return_date date,
    reader_id varchar(10),
    foreign key (reader_id) references Reader(reader_id)
);


create table Borrow_Detail(
    borrow_id varchar(10),
    book_id varchar(10),
    book_status varchar(20),
    borrow_fee decimal(10,2),
    primary key (borrow_id, book_id),
    foreign key (borrow_id) references Borrow_Card(borrow_id),
    foreign key (book_id) references Book(book_id)
);


alter table Reader add address varchar(255);

alter table Book change publication_year publication_year int;

insert into Book values
('B001','SQL Basics','Nguyen Van A',2020,10),
('B002','De Men Adventure','Nguyen Nhat Anh',2018,5),
('B003','Mat Biec','Nguyen Nhat Anh',2019,7),
('B004','Call of the Wild','Jack London',2016,6),
('B005','White Fang','Jack London',2017,4);

insert into Reader(reader_id,full_name,email,phone,date_of_birth,address) values
('R001','Nguyen Van B','b@gmail.com','0123','2000-01-01','HN'),
('R002','Tran Van C',null,'0456','2001-02-02','HCM'),
('R003','Le Van D','d@gmail.com','0789','1999-03-03','DN'),
('R004','Pham Van E','e@gmail.com','0111','1998-04-04','HP'),
('R005','Hoang Van F','f@gmail.com','0222','2002-05-05','CT');

insert into Borrow_Card values
('PM001','2026-04-01','2026-04-10','R001'),
('PM002','2026-04-05','2026-04-15','R002'),
('PM003','2026-03-01','2026-03-10','R003'),
('PM004','2026-04-20','2026-04-30','R004'),
('PM005','2026-02-01','2026-02-10','R005');

insert into Borrow_Detail values
('PM001','B001','New',5000),
('PM001','B002','Old',3000),
('PM002','B003','New',4000),
('PM003','B004','Old',2000),
('PM004','B005','New',3500);

set sql_safe_updates = 0;
update Book
set quantity = quantity + 5
where author = 'Nguyen Nhat Anh';
set sql_safe_updates = 1;

delete from Reader
where email is null;

select * from Book
where publication_year between 2015 and 2023;

select r.full_name, b.borrow_id
from Reader r
join Borrow_Card b on r.reader_id = b.reader_id
where month(b.borrow_date) = 4 and year(b.borrow_date) = 2026;

select bk.book_name
from Borrow_Detail bd
join Book bk on bd.book_id = bk.book_id
where bd.borrow_id = 'PM001';

select r.full_name, r.phone
from Reader r
join Borrow_Card bc on r.reader_id = bc.reader_id
join Borrow_Detail bd on bc.borrow_id = bd.borrow_id
join Book b on bd.book_id = b.book_id
where b.book_name = 'SQL Basics';

select bd.borrow_id, b.book_name, bd.book_status
from Borrow_Detail bd
join Book b on bd.book_id = b.book_id
where b.author = 'Jack London';
