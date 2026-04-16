CREATE TABLE Task (
    task_id INT PRIMARY KEY,
    task_name VARCHAR(50) NOT NULL,
    details TEXT,
    status BIT -- 0: Chưa hoàn thành, 1: Đã hoàn thành
);
INSERT INTO Task (task_id, task_name, details, status)
VALUES 
(9, 'làm bài tập elearning', 'Làm bài tập session02 - Môn Cơ sở dữ liệu', 1),
(10, 'Học SQL cơ bản', 'Xem video hướng dẫn về lệnh INSERT và UPDATE', 0);
-- Cập nhật trạng thái hoàn thành cho task 10
UPDATE Task
SET status = 1
WHERE task_id = 10;

-- Xóa task 9 khỏi hệ thống
DELETE FROM Task
WHERE task_id = 9;
-- 1. Hiển thị tất cả thông tin
SELECT * FROM Task;

-- 2. Hiển thị danh sách rút gọn
SELECT task_name, status FROM Task;