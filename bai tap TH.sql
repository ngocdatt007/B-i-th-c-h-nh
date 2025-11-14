create database quan_ly_nhan_su ;
use bang_thanh_vien;
Create table STUDENT (
student_id INT primary key auto_increment ,
full_nam varchar(100) not null unique,
date_of_birth date not null,
sex BIT default (1),
phone varchar(11) not null unique,
adress varchar(150) not null,
point INT NOT NULL DEFAULT 100 check ( point >= 0)
);
INSERT INTO Student (full_name, date_of_birth, sex, phone, adress, point)
VALUES
(1, 'Nguyen Van A', '2000-01-15', 1, '0901234567', 'Hanoi', 90),
(2, 'Tran Thi B', '2001-02-20', 0, '0902345678', 'HCM', 85),
(3, 'Le Van C', '2000-03-05', 1, '0903456789', 'Da Nang', 70),
(4, 'Pham Thi D', '2002-04-10', 0, '0904567890', 'Hue', 95),
(5, 'Hoang Van E', '2001-05-25', 1, '0905678901', 'Hai Phong', 60),
(6, 'Dang Thi F', '2000-06-30', 0, '0906789012', 'Can Tho', 50),
(7, 'Bui Van G', '2002-07-15', 1, '0907890123', 'Nha Trang', 40),
(8, 'Nguyen Thi H', '2001-08-20', 0, '0908901234', 'Vinh', 30),
(9, 'Le Thi I', '2000-09-10', 0, '0909012345', 'Quang Ninh', 20),
(10, 'Tran Van J', '2002-10-05', 1, '0910123456', 'Da Lat', 10);

UPDATE Student
SET point = 60
WHERE sex=1;
DELETE FROM student
WHERE point<30;
SELECT student_id, fullname, sex, point FROM Student;

SELECT fullname, date_of_birth, sex, point FROM Student
WHERE point >= 80;
