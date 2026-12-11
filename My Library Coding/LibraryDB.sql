-- Library database assignment
-- Assumption: the LMS diagram images weren't accessible, so this follows the
-- table and column names in the assignment text and the usual library schema.

IF DB_ID(N'LibraryDB') IS NULL
    CREATE DATABASE LibraryDB;
GO

USE LibraryDB;
GO

CREATE TABLE PUBLISHER (
    PublisherName NVARCHAR(100) NOT NULL CONSTRAINT PK_PUBLISHER PRIMARY KEY,
    Address NVARCHAR(200) NOT NULL,
    Phone NVARCHAR(25) NOT NULL
);
GO

CREATE TABLE LIBRARY_BRANCH (
    BranchID INT NOT NULL CONSTRAINT PK_LIBRARY_BRANCH PRIMARY KEY,
    BranchName NVARCHAR(100) NOT NULL,
    BranchAddress NVARCHAR(200) NOT NULL
);
GO

CREATE TABLE BORROWER (
    CardNo INT NOT NULL CONSTRAINT PK_BORROWER PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Address NVARCHAR(200) NOT NULL,
    Phone NVARCHAR(25) NOT NULL
);
GO

CREATE TABLE BOOKS (
    BookID INT NOT NULL CONSTRAINT PK_BOOKS PRIMARY KEY,
    Title NVARCHAR(200) NOT NULL,
    PublisherName NVARCHAR(100) NOT NULL,
    CONSTRAINT FK_BOOKS_PUBLISHER FOREIGN KEY (PublisherName)
        REFERENCES PUBLISHER(PublisherName)
);
GO

CREATE TABLE BOOK_AUTHORS (
    BookID INT NOT NULL,
    AuthorName NVARCHAR(100) NOT NULL,
    CONSTRAINT PK_BOOK_AUTHORS PRIMARY KEY (BookID, AuthorName),
    CONSTRAINT FK_BOOK_AUTHORS_BOOKS FOREIGN KEY (BookID)
        REFERENCES BOOKS(BookID)
);
GO

CREATE TABLE BOOK_COPIES (
    BookID INT NOT NULL,
    BranchID INT NOT NULL,
    Number_of_Copies INT NOT NULL,
    CONSTRAINT PK_BOOK_COPIES PRIMARY KEY (BookID, BranchID),
    CONSTRAINT FK_BOOK_COPIES_BOOKS FOREIGN KEY (BookID)
        REFERENCES BOOKS(BookID),
    CONSTRAINT FK_BOOK_COPIES_BRANCH FOREIGN KEY (BranchID)
        REFERENCES LIBRARY_BRANCH(BranchID),
    CONSTRAINT CK_BOOK_COPIES_Number CHECK (Number_of_Copies >= 2)
);
GO

CREATE TABLE BOOK_LOANS (
    BookID INT NOT NULL,
    BranchID INT NOT NULL,
    CardNo INT NOT NULL,
    DateOut DATE NOT NULL,
    DateDue DATE NOT NULL,
    CONSTRAINT PK_BOOK_LOANS PRIMARY KEY (BookID, BranchID, CardNo, DateOut),
    CONSTRAINT FK_BOOK_LOANS_BOOKS FOREIGN KEY (BookID)
        REFERENCES BOOKS(BookID),
    CONSTRAINT FK_BOOK_LOANS_BRANCH FOREIGN KEY (BranchID)
        REFERENCES LIBRARY_BRANCH(BranchID),
    CONSTRAINT FK_BOOK_LOANS_BORROWER FOREIGN KEY (CardNo)
        REFERENCES BORROWER(CardNo)
);
GO

INSERT INTO LIBRARY_BRANCH (BranchID, BranchName, BranchAddress) VALUES
(1, N'Sharpstown', N'101 Main Street'),
(2, N'Central', N'22 King Street'),
(3, N'Northside', N'8 Oak Avenue'),
(4, N'Lakeside', N'47 Lake Road'),
(5, N'Westend', N'315 West Street'),
(6, N'Eastfield', N'90 Park Lane');
GO

INSERT INTO BORROWER (CardNo, Name, Address, Phone) VALUES
(1001, N'Alex Morgan', N'10 Cedar Road', N'555-0101'),
(1002, N'Jamie Chen', N'25 Birch Street', N'555-0102'),
(1003, N'Taylor Brooks', N'7 Maple Avenue', N'555-0103'),
(1004, N'Riley Patel', N'88 Queen Street', N'555-0104'),
(1005, N'Jordan Reed', N'14 Pine Road', N'555-0105'),
(1006, N'Casey Kim', N'63 Elm Street', N'555-0106'),
(1007, N'Morgan Diaz', N'5 Spruce Court', N'555-0107'),
(1008, N'Avery Singh', N'31 Willow Lane', N'555-0108');
GO

INSERT INTO PUBLISHER (PublisherName, Address, Phone) VALUES
(N'Harbor House', N'10 Harbor Way', N'555-1001'),
(N'North Star Press', N'20 North Street', N'555-1002'),
(N'Pinecone Books', N'30 Pine Avenue', N'555-1003'),
(N'Riverbend Publishing', N'40 River Road', N'555-1004'),
(N'Bluebird Press', N'50 Bluebird Lane', N'555-1005'),
(N'Lantern Books', N'60 Lantern Street', N'555-1006'),
(N'Willow Tree Press', N'70 Willow Road', N'555-1007'),
(N'Granite House', N'80 Granite Way', N'555-1008'),
(N'Sunrise Publishing', N'90 Sunrise Boulevard', N'555-1009'),
(N'Open Book Press', N'100 Library Plaza', N'555-1010');
GO

INSERT INTO BOOKS (BookID, Title, PublisherName) VALUES
(1, N'The Lost Tribe', N'Harbor House'),
(2, N'To Kill a Mockingbird', N'North Star Press'),
(3, N'Pride and Prejudice', N'Pinecone Books'),
(4, N'1984', N'Riverbend Publishing'),
(5, N'The Great Gatsby', N'Bluebird Press'),
(6, N'Moby-Dick', N'Lantern Books'),
(7, N'Jane Eyre', N'Willow Tree Press'),
(8, N'War and Peace', N'Granite House'),
(9, N'The Hobbit', N'Sunrise Publishing'),
(10, N'Little Women', N'Open Book Press'),
(11, N'Crime and Punishment', N'Harbor House'),
(12, N'Brave New World', N'North Star Press'),
(13, N'The Catcher in the Rye', N'Pinecone Books'),
(14, N'Frankenstein', N'Riverbend Publishing'),
(15, N'Wuthering Heights', N'Bluebird Press'),
(16, N'The Odyssey', N'Lantern Books'),
(17, N'Fahrenheit 451', N'Willow Tree Press'),
(18, N'Beloved', N'Granite House'),
(19, N'The Grapes of Wrath', N'Sunrise Publishing'),
(20, N'One Hundred Years of Solitude', N'Open Book Press');
GO

INSERT INTO BOOK_AUTHORS (BookID, AuthorName) VALUES
(1, N'Mark Lee'),
(2, N'Harper Lee'),
(3, N'Jane Austen'),
(4, N'George Orwell'),
(5, N'F. Scott Fitzgerald'),
(6, N'Herman Melville'),
(7, N'Charlotte Bronte'),
(8, N'Leo Tolstoy'),
(9, N'J. R. R. Tolkien'),
(10, N'Louisa May Alcott'),
(11, N'Fyodor Dostoevsky'),
(12, N'Aldous Huxley'),
(13, N'J. D. Salinger'),
(14, N'Mary Shelley'),
(15, N'Emily Bronte'),
(16, N'Homer'),
(17, N'Ray Bradbury'),
(18, N'Toni Morrison'),
(19, N'John Steinbeck'),
(20, N'Gabriel Garcia Marquez');
GO

-- Each listed book/branch combination has at least two copies.
-- The Lost Tribe is available at every branch for procedures A and B.
INSERT INTO BOOK_COPIES (BookID, BranchID, Number_of_Copies) VALUES
(1, 1, 4), (1, 2, 3), (1, 3, 2), (1, 4, 2), (1, 5, 2), (1, 6, 2),
(2, 1, 2), (3, 1, 2), (4, 1, 2),
(5, 2, 2), (6, 2, 2), (7, 2, 2),
(8, 3, 2), (9, 3, 2), (10, 3, 2),
(11, 4, 2), (12, 4, 2), (13, 4, 2),
(14, 5, 2), (15, 5, 2), (16, 5, 2),
(17, 6, 2), (18, 6, 2), (19, 6, 2), (20, 6, 2);
GO

INSERT INTO BOOK_LOANS (BookID, BranchID, CardNo, DateOut, DateDue) VALUES
(2, 1, 1001, '2026-11-01', '2026-11-22'),
(3, 1, 1002, '2026-11-03', '2026-11-24'),
(5, 2, 1003, '2026-11-05', '2026-11-26'),
(8, 3, 1004, '2026-11-07', '2026-11-28'),
(9, 3, 1001, '2026-11-09', '2026-11-30'),
(11, 4, 1005, '2026-11-11', '2026-12-02'),
(14, 5, 1006, '2026-11-13', '2026-12-04'),
(17, 6, 1007, '2026-11-15', '2026-12-06'),
(19, 6, 1002, '2026-11-17', '2026-12-08'),
(20, 6, 1003, '2026-11-19', '2026-12-10');
GO

-- Display each book title and its author.
SELECT b.Title, a.AuthorName
FROM BOOKS AS b
INNER JOIN BOOK_AUTHORS AS a ON a.BookID = b.BookID
ORDER BY b.Title, a.AuthorName;
GO

-- Relationship query across loans, books, branch, borrower, and publisher.
SELECT
    b.BookID,
    b.Title,
    p.PublisherName,
    br.BranchName,
    l.CardNo,
    bo.Name AS BorrowerName,
    l.DateOut,
    l.DateDue
FROM BOOK_LOANS AS l
FULL OUTER JOIN BOOKS AS b ON b.BookID = l.BookID
FULL OUTER JOIN LIBRARY_BRANCH AS br ON br.BranchID = l.BranchID
FULL OUTER JOIN BORROWER AS bo ON bo.CardNo = l.CardNo
FULL OUTER JOIN PUBLISHER AS p ON p.PublisherName = b.PublisherName
ORDER BY b.BookID, br.BranchID, l.CardNo;
GO

-- A. Copies of The Lost Tribe at Sharpstown.
CREATE OR ALTER PROCEDURE dbo.usp_LostTribeCopiesAtSharpstown
AS
BEGIN
    SET NOCOUNT ON;
    SELECT br.BranchName, b.Title, COALESCE(SUM(bc.Number_of_Copies), 0) AS Number_of_Copies
    FROM LIBRARY_BRANCH AS br
    CROSS JOIN BOOKS AS b
    LEFT JOIN BOOK_COPIES AS bc
        ON bc.BranchID = br.BranchID AND bc.BookID = b.BookID
    WHERE br.BranchName = N'Sharpstown'
      AND b.Title = N'The Lost Tribe'
    GROUP BY br.BranchName, b.Title;
END;
GO

-- B. Copies of The Lost Tribe at every branch, including zero-copy branches.
CREATE OR ALTER PROCEDURE dbo.usp_LostTribeCopiesByBranch
AS
BEGIN
    SET NOCOUNT ON;
    SELECT br.BranchName, COALESCE(SUM(bc.Number_of_Copies), 0) AS Number_of_Copies
    FROM LIBRARY_BRANCH AS br
    CROSS JOIN BOOKS AS b
    LEFT JOIN BOOK_COPIES AS bc
        ON bc.BranchID = br.BranchID AND bc.BookID = b.BookID
    WHERE b.Title = N'The Lost Tribe'
    GROUP BY br.BranchID, br.BranchName
    ORDER BY br.BranchName;
END;
GO

-- C. Borrowers who have no loan records.
CREATE OR ALTER PROCEDURE dbo.usp_BorrowersWithNoBooksCheckedOut
AS
BEGIN
    SET NOCOUNT ON;
    SELECT bo.CardNo, bo.Name
    FROM BORROWER AS bo
    LEFT JOIN BOOK_LOANS AS l ON l.CardNo = bo.CardNo
    WHERE l.CardNo IS NULL
    ORDER BY bo.Name;
END;
GO

-- Run the three stored procedures.
EXEC dbo.usp_LostTribeCopiesAtSharpstown;
EXEC dbo.usp_LostTribeCopiesByBranch;
EXEC dbo.usp_BorrowersWithNoBooksCheckedOut;
GO
