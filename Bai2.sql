create database bai2;
use bai2;

create table rooms(
   id int primary key auto_increment,
   hotel_id int not null,
   room_name varchar(100),
   price_per_night decimal(15, 2)
);

insert into rooms (hotel_id, room_name, price_per_night) 
values
(1, 'Phòng Đơn Standard', 500000),
(1, 'Phòng Đôi Deluxe', 800000),
(1, 'Phòng Suite Tổng Thống', 2500000),
(2, 'Phòng View Biển', 1200000),
(2, 'Phòng Gia Đình', 1500000),
(3, 'Phòng Dorm', 200000),
(3, 'Phòng Single Economy', 350000);

select hotel_id, min(price_per_night)
from rooms
group by hotel_id;