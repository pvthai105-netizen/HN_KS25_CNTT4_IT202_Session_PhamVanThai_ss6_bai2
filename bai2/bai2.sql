create database hotel_management;
use hotel_management;

create table rooms(
	roomId int primary key auto_increment,
    room_name varchar(100),
    price_per_night bigint,
    hotel_id int
); 
insert into rooms (hotel_id, room_name, price_per_night) 
values
(1, 'Phòng Đơn Tiêu Chuẩn', 500000),
(1, 'Phòng Đôi Sang Trọng', 850000),
(1, 'Phòng Suite Tổng Thống', 2500000),
(2, 'Phòng Tập Thể 10 Người', 200000),
(2, 'Phòng Studio', 600000),
(3, 'Căn Hộ View Biển', 1200000),
(3, 'Phòng Gia Đình', 1500000);

-- đề bài cho
select hotel_id, room_name, min(price_per_night) min_price
from rooms
group by hotel_id;

-- làm lại
select hotel_id, min(price_per_night) min_price
from rooms
group by hotel_id;
-- việc thêm room_name gây lỗi vì việc cho hiện ra bởi trong một khách sạn thì room_name rất đa dạng
-- nếu lấy cả room_name thì mySql sẽ không phân biệt được đâu là thứ mình muốn nhóm vì rất nhiwwuf tên phòng khác nhau ngược lại
-- nếu lấy hotel_id thì nó chỉ có một cái độc nhất vì đấy là id của mỗi khách sạn vừa không thể trùng
-- vừa dễ thao tác vì nó là các con số đơn lẻ và là định danh luôn cho môtj nhóm