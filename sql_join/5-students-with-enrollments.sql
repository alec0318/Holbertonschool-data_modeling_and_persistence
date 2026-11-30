SELECT students.name As student_name
FROM students
WHERE students.id IN (
    SELECT enrollments.student_id
    FROM enrollments
)
ORDER BY student_name ASC;