-- Insert sample books
INSERT INTO Books VALUES
(1, 'The Alchemist', 'Paulo Coelho', 'Fiction', 3),
(2, 'Clean Code', 'Robert C. Martin', 'Programming', 5),
(3, 'Harry Potter', 'J.K. Rowling', 'Fantasy', 2);

-- Insert sample members
INSERT INTO Members VALUES
(1, 'Amit Kumar', 'amit@example.com', '2023-01-10'),
(2, 'Neha Sharma', 'neha@example.com', '2023-05-20');

-- Insert borrowed books
INSERT INTO BorrowedBooks VALUES
(1, 1, 1, '2023-06-01', '2023-06-15'),
(2, 2, 3, '2023-06-05', NULL);
