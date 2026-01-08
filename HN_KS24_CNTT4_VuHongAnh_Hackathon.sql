use hackathon;
select database();
create table creator(
	creator_id varchar(5) primary key not null,
    creator_name varchar(100) not null,
    creator_email varchar(100) not null unique,
    creator_phone varchar(15) not null,
    creator_platform varchar(50) not null
);
create table studio(
	studio_id varchar(5) primary key not null,
    studio_name varchar(100) not null,
    studio_location varchar(100) not null,
    hourly_price decimal(10,2) not null,
    studio_status varchar(20) not null
);
create table livesession(
	session_id int primary key auto_increment,
    creator_id varchar(5) not null,
    studio_id varchar(5) not null,
    session_date date not null,
    duration_hours int not null,
    foreign key (creator_id) references creator(creator_id),
	foreign key (studio_id) references studio(studio_id)
);
create table payment(
	payment_id int primary key auto_increment,
    session_id int not null,
    payment_method varchar(50) not null,
    payment_amount decimal(10,2) not null,
	payment_date date not null,
    foreign key (session_id) references livesession(session_id)
);
insert into creator(creator_id, studio_name, creator_email,creator_phone,creator_platform) values 
('CR01','Nguyen Van A','a@live.com','0901111111','Tiktok'),
('CR02','Tran Thi B','b@live.com','0902222222','Youtube'),
('CR03','Le Minh C','c@live.com','0903333333','Facebook'),
('CR04','Pham Thi D','d@live.com','0904444444','Tiktok'),
('CR05','Vu Hoang E','e@live.com','0905555555','Shopee live');
insert into studio(studio_id, creator_name, studio_location,hourly_price,studio_status) values 
('ST01','Studio A','Ha Noi',20.00,'Available'),
('ST02','Studio B','HCM',25.00,'Available'),
('ST03','Studio C','Da Nang',30.00,'Booked'),
('ST04','Studio D','Ha Noi',22.00,'Available'),
('ST05','Studio E','Can Tho',18.00,'Maintenance');
insert into livesession(creator_id, studio_id,session_date,duration_hours) values 
('CR01','ST01','Ha Noi','2025-05-01',3),
('CR02','ST02','HCM','2025-05-02',4),
('CR03','ST03','Da Nang','2025-05-03',2),
('CR01','ST04','Ha Noi','2025-05-04',5),
('CR05','ST02','Can Tho','2025-05-05',1);
insert into payment(session_id, payment_method,payment_amount,payment_date) values 
(1,'Cash',60.00,'2025-05-01'),
(2,'Credit Card',100.00,'2025-05-02'),
(3,'Bank Transfer',60.00,'2025-05-03'),
(4,'Credit Card',110.00,'2025-05-04'),
(5,'Cash',25.00,'2025-05-05');
select * from creator;
select * from studio;
select * from livesession;
select * from payment;
update creator set creator_platform = 'Youtobe' where creator_id = 'CR03';
update studio set studio_status = 'Available', hourly_price = 18*0.9 where studio_id = 'ST05';
select * from studio where studio_status='Available' and hourly_price >20.00;
select creator_name, creator_phone from creator where creator_platform = 'Tiktok';
select studio_id, studio_name, hourly_price from studio order by hourly_price desc;
select * from payment where payment_method='Credit Card';