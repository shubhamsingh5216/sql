-- 1. Show all available books
SELECT Title, Author, CopiesAvailable 
FROM Books
WHERE CopiesAvailable > 0;

-- 2. Find books borrowed but not yet returned
SELECT M.Name, B.Title, BB.BorrowDate 
FROM BorrowedBooks BB
JOIN Members M ON BB.MemberID = M.MemberID
JOIN Books B ON BB.BookID = B.BookID
WHERE BB.ReturnDate IS NULL;

-- 3. Count how many books each member borrowed
SELECT M.Name, COUNT(BB.BorrowID) AS TotalBorrowed
FROM Members M
LEFT JOIN BorrowedBooks BB ON M.MemberID = BB.MemberID
GROUP BY M.Name;

-- 4. Update copies when a book is borrowed
UPDATE Books
SET CopiesAvailable = CopiesAvailable - 1
WHERE BookID = 1;

-- 5. Delete a member
DELETE FROM Members WHERE MemberID = 2;
