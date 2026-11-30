SELECT name As student_name
FROm students
WHERE id IN (
    SELECT enrollments.student_id
    FROM enrollments
);