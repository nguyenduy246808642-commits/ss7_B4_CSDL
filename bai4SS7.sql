-- Ta hiểu là trong boolean 
-- TRUE AND TRUE = TRUE
-- TRUE AND FALSE = FALSE
-- TRUE AND UNKNOWN = UNKNOWN
-- NOT IN (1, 2, NULL)

-- trở thành:FALSE / UNKNOWN cho mọi dòng

-- => nên lọc ra 0 kết quả

-- sửa code 
SELECT *
FROM Courses
WHERE id NOT IN (
    SELECT course_id
    FROM Enrollments
    WHERE course_id IS NOT NULL
);