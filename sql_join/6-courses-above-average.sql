SELECT course_title
FROM (
    SELECT courses.title AS course_title,
        COUNT(enrollments.student_id) AS enrollment_count
    FROM courses
    LEFT JOIN enrollments
        ON courses.id = enrollments.course_id
    GROUP BY courses.id, courses.title
) AS course_counts
WHERE enrollment_count > (
    SELECT AVG(enrollment_count)
    FROM (
        SELECT COUNT(enrollments.student_id) AS enrollment_count
        FROM courses
        LEFT JOIN enrollments
            ON courses.id = enrollments.course_id
        GROUP BY courses.id
    )
)
ORDER BY course_title ASC;