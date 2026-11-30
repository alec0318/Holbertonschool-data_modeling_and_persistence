SELECT genre, SUM(STOCK)
FROM books
GROUP BY genre;