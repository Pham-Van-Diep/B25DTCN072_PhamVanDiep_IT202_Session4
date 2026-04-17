create database onlinelearning;
use onlinelearning;

-- Giảng viên (Teacher)
create table Teachers(
	teacherId int primary key auto_increment,
    teacherName varchar(50) not null,
    teacherEmail varchar(100) not null unique
);

-- Sinh viên (Student)
create table Students(
	studentID int primary key auto_increment,
    studentName varchar(50) not null,
    dateofbirth date not null,
    email varchar(50) not null unique
);

-- Khóa học (Course)
create table Courses(
	courseId int primary key auto_increment,
    courseName varchar(50),
    `describe` text,
    numberOfLessons int not null,
    teacherId int,
    foreign key (teacherId) references Teachers(teacherId) on delete cascade
);

-- Đăng ký học (Enrollment)
create table Enrollments(
	enrollmentId int primary key auto_increment,
	studentID int,
    courseId int,
    enrollmentDate date default (current_date),
    foreign key (studentID) references Students(studentID) on delete cascade,
    foreign key (courseId) references Courses(courseId) on delete cascade,
    unique(studentID, courseId) -- Không cho đăng ký trùng khóa học
);

-- Kết quả học tập (Score)
CREATE TABLE Results (
    resultId INT PRIMARY KEY AUTO_INCREMENT,
    studentID INT,
    courseId INT,
    midtermScore DECIMAL(4 , 2 ) CHECK (midtermScore >= 0 AND midtermScore <= 10),
    finalScore DECIMAL(4 , 2 ) CHECK (finalScore >= 0 AND finalScore <= 10),
    FOREIGN KEY (StudentID) REFERENCES Students (StudentID) ON DELETE CASCADE,
    FOREIGN KEY (CourseID) REFERENCES Courses (CourseID) ON DELETE CASCADE,
    UNIQUE (StudentID , CourseID)
);

-- Nhập Giảng viên
INSERT INTO Teachers (teacherName, teacherEmail) 
VALUES 	(N'Nguyễn Quảng An', 'an@gmail.com'),
		(N'Lương Quốc Tuấn', 'tuan@gmail.com'),
		(N'Lâm Tùng Dương', 'duong@gmail.com'),
		(N'Nguyễn Thanh Bình Phước', 'phuoc@gmail.com'),
		(N'Nguyễn Công Hưởng', 'huong@gmail.com');

-- Nhập Sinh viên
INSERT INTO Students (studentName, dateofbirth, email) 
VALUES 	(N'Thân Văn Minh Tuyến', '2007-08-02', 'tuyen@gmail.com'),
		(N'Trần Huy Đạt', '2007-01-14', 'dat@gmail.com'),
		(N'Trương công Duy', '2007-12-27', 'duy@gmail.com'),
		(N'Lê Đức Duy', '2001-02-24', 'duygia@gmail.com'),
		(N'Hà Minh Diệu', '2007-03-27', 'dieu@gmail.com');
        
-- Nhập Khóa học
INSERT INTO Courses (courseName, `describe`, numberOfLessons, teacherId) 
VALUES 	('SQL Cơ bản', 'Học về truy vấn dữ liệu', 12, 1),
		('Java Web', 'Lập trình backend với Java', 24, 2),
		('Python for AI', 'Ứng dụng Python trong trí tuệ nhân tạo', 30, 1),
		('ReactJS', 'Xây dựng giao diện hiện đại', 20, 3),
		('Project Management', 'Quản trị dự án phần mềm', 15, 4);

-- Đăng ký học
INSERT INTO Enrollments (studentID, courseId, enrollmentDate) 
VALUES 	(1, 1, '2023-09-01'),
		(1, 2, '2023-09-02'),
		(2, 1, '2023-09-01'),
		(3, 3, '2023-09-05'),
		(4, 4, '2023-09-10');

-- Nhập kết quả
INSERT INTO Results (studentID, courseId, midtermScore, finalScore) 
VALUES 	(1, 1, 8.5, 9.0),
		(1, 2, 7.0, 8.0),
		(2, 1, 6.5, 7.5),
		(3, 3, 9.0, 9.5),
		(4, 4, 5.0, 6.0);

-- Cập nhật email cho một sinh viên
update Students
set email = 'newemail@gmail.com'
where studentID = 1;

-- Cập nhật mô tả cho một khóa học
update Courses
set `describe` = 'Lập trình Fullstack với Java và Spring Boot'
where courseId = 2;

-- Cập nhật điểm cuối kỳ cho một sinh viên 
update Results
set finalScore = 9.5
where studentID = 1 and courseId = 1;

-- Xóa lượt đăng ký của sinh viên 4 tại khóa 4
delete from Enrollments
where StudentID = 4 AND CourseID = 4;

-- Xóa kết quả học tập tương ứng
delete from Results 
where StudentID = 4 AND CourseID = 4;

-- Lấy danh sách tất cả sinh viên
select * from Students;

-- Lấy danh sách giảng viên (Teacher)
select * from Teachers;

-- Lấy danh sách các khóa học (Course)
select * from Courses;

-- Lấy thông tin các lượt đăng ký khóa học (Enrollment)
select * from Enrollments;

-- Lấy thông tin các lần đánh giá kết quả (Score)
select * from Results;
