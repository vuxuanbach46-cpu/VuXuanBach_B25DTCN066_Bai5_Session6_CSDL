use demoss2 ;
 	

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    id INT PRIMARY KEY,
    room_id INT,
    status VARCHAR(20)
);

-- Rooms (5 phòng)
INSERT INTO Rooms VALUES
(1, 'Phòng VIP'),
(2, 'Phòng Deluxe'),
(3, 'Phòng Standard'),
(4, 'Phòng Family'),
(5, 'Phòng Dorm');

-- Bookings (có NULL để tạo bẫy)
INSERT INTO Bookings VALUES
(1, 1, 'COMPLETED'),
(2, 1, 'COMPLETED'),
(3, 2, 'CANCELLED'),
(4, 3, 'COMPLETED'),
(5, NULL, 'COMPLETED'); -- ⚠️ Bẫy NULL

select room_id , room_name
from Rooms
where room_id not in ( select room_id from Bookings where room_id is not null) ;

select r.room_id , r.room_name
from Rooms r
left join Bookings b
on r.room_id = b.room_id  
where b.room_id is null;

-- Bẫy dữ liệu logic : nếu k có where mà dùng not in (là kiểm tra theo dạng and) nếu các điều kiện đầu đúng nhưng có 1 cái null thì sẽ bị sai dẫn đến toàn bộ sẽ sai khi đó hàng sẽ rỗng
-- Cách khắc phục : sử dụng where kết hợp với is not null   