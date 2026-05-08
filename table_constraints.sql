-- Person table

CREATE TABLE Person (
    Person_ID INT NOT NULL,
    First_Name VARCHAR2(15) NOT NULL,
    Middle_Name VARCHAR2(15),
    Last_Name VARCHAR2(15) NOT NULL,
    Phone_Number VARCHAR2(20) UNIQUE,
    Email VARCHAR2(100) UNIQUE NOT NULL,
    Birthdate DATE NOT NULL,

    CONSTRAINT PK_Person PRIMARY KEY (Person_ID)
);

-- Member table

CREATE TABLE Member(
    Member_ID INT NOT NULL,
    Person_ID INT UNIQUE NOT NULL,

    Membership_Date DATE,
    Membership_Status VARCHAR2(20)
        CHECK (Membership_Status IN ('Active', 'Suspended', 'Expired', 'Cancelled')) NOT NULL,

    CONSTRAINT PK_Member PRIMARY KEY (Member_ID),

    CONSTRAINT FK_Member_Person
        FOREIGN KEY (Person_ID)
        REFERENCES Person(Person_ID)
        ON DELETE CASCADE
);

-- Librarian table

CREATE TABLE Librarian(
    Librarian_ID INT NOT NULL,
    Person_ID INT UNIQUE NOT NULL,
    Role VARCHAR2(35) NOT NULL,

    CONSTRAINT PK_Librarian PRIMARY KEY (Librarian_ID),

    CONSTRAINT FK_Librarian_Person
        FOREIGN KEY (Person_ID)
        REFERENCES Person(Person_ID)
        ON DELETE CASCADE
);

-- Author table

CREATE TABLE Author(
    Author_ID INT NOT NULL,
    Person_ID INT UNIQUE NOT NULL,
    Author_Pen_Name VARCHAR2(25),

    CONSTRAINT PK_Author PRIMARY KEY (Author_ID),

    CONSTRAINT FK_Author_Person
        FOREIGN KEY (Person_ID)
        REFERENCES Person(Person_ID)
        ON DELETE CASCADE
);

-- Category table

CREATE TABLE Category(
    Category_ID INT NOT NULL,
    Category_Name VARCHAR2(35) NOT NULL,
    Description VARCHAR2(1000),

    CONSTRAINT PK_Category PRIMARY KEY (Category_ID)
);

-- Fiction table

CREATE TABLE Fiction(
    Category_ID INT NOT NULL,
    Literary_Style VARCHAR2(100) NOT NULL,

    CONSTRAINT PK_Fiction PRIMARY KEY (Category_ID),

    CONSTRAINT FK_Fiction_Category
        FOREIGN KEY (Category_ID)
        REFERENCES Category(Category_ID)
        ON DELETE CASCADE
);

-- Non_Fiction table

CREATE TABLE Non_Fiction(
    Category_ID INT NOT NULL,
    Subject_Area VARCHAR2(100) NOT NULL,

    CONSTRAINT PK_NonFiction PRIMARY KEY (Category_ID),

    CONSTRAINT FK_NonFiction_Category
        FOREIGN KEY (Category_ID)
        REFERENCES Category(Category_ID)
        ON DELETE CASCADE
);

-- Reference Book table

CREATE TABLE Reference_Book(
    Category_ID INT NOT NULL,
    Edition_Number VARCHAR2(100) NOT NULL,

    CONSTRAINT PK_ReferenceBook PRIMARY KEY (Category_ID),

    CONSTRAINT FK_ReferenceBook_Category
        FOREIGN KEY (Category_ID)
        REFERENCES Category(Category_ID)
        ON DELETE CASCADE
);

-- Publisher table

CREATE TABLE Publisher(
    Publisher_ID INT NOT NULL,
    Publisher_Name VARCHAR2(1000) UNIQUE NOT NULL,
    Publisher_Email VARCHAR2(1000) UNIQUE NOT NULL,
    Publisher_Phone_Number VARCHAR2(20) UNIQUE,

    CONSTRAINT PK_Publisher PRIMARY KEY (Publisher_ID)
);

-- Book table

CREATE TABLE Book(
    Book_ID INT NOT NULL,

    Category_ID INT NOT NULL,
    Publisher_ID INT NOT NULL,

    Title VARCHAR2(100) NOT NULL,
    ISBN VARCHAR2(30) UNIQUE NOT NULL,
    Publication_Year CHAR(4),
    Available_Copies NUMBER CHECK (Available_Copies >= 0),

    CONSTRAINT PK_Book PRIMARY KEY (Book_ID),

    CONSTRAINT FK_Book_Category
        FOREIGN KEY (Category_ID)
        REFERENCES Category(Category_ID)
        ON DELETE RESTRICT,

    CONSTRAINT FK_Book_Publisher
        FOREIGN KEY (Publisher_ID)
        REFERENCES Publisher(Publisher_ID)
        ON DELETE RESTRICT
);

-- Writes table

CREATE TABLE Writes(
    Book_ID INT NOT NULL,
    Author_ID INT NOT NULL,

    CONSTRAINT PK_Writes PRIMARY KEY (Book_ID, Author_ID),

    CONSTRAINT FK_Writes_Book
        FOREIGN KEY (Book_ID)
        REFERENCES Book(Book_ID)
        ON DELETE CASCADE,

    CONSTRAINT FK_Writes_Author
        FOREIGN KEY (Author_ID)
        REFERENCES Author(Author_ID)
        ON DELETE CASCADE
);

-- Loan table

CREATE TABLE Loan(
    Loan_ID INT NOT NULL,

    Librarian_ID INT NOT NULL,
    Member_ID INT NOT NULL,
    Book_ID INT NOT NULL,

    Loan_Date DATE NOT NULL,
    Due_Date DATE NOT NULL,
    Return_Date DATE,
    Fine_Amount NUMBER(10,2) DEFAULT 0 CHECK (Fine_Amount >= 0),

    CONSTRAINT PK_Loan PRIMARY KEY (Loan_ID),

    CONSTRAINT FK_Loan_Librarian
        FOREIGN KEY (Librarian_ID)
        REFERENCES Librarian(Librarian_ID)
        ON DELETE RESTRICT,

    CONSTRAINT FK_Loan_Member
        FOREIGN KEY (Member_ID)
        REFERENCES Member(Member_ID)
        ON DELETE RESTRICT,

    CONSTRAINT FK_Loan_Book
        FOREIGN KEY (Book_ID)
        REFERENCES Book(Book_ID)
        ON DELETE RESTRICT
);

-- Reservation table

CREATE TABLE Reservation(
    Reservation_ID INT NOT NULL,

    Member_ID INT NOT NULL,
    Book_ID INT NOT NULL,

    Reservation_Status VARCHAR2(20)
        CHECK (Reservation_Status IN ('Pending', 'Completed','Cancelled')) NOT NULL,

    Reservation_Date DATE NOT NULL,

    CONSTRAINT PK_Reservation PRIMARY KEY (Reservation_ID),

    CONSTRAINT FK_Reservation_Member
        FOREIGN KEY (Member_ID)
        REFERENCES Member(Member_ID)
        ON DELETE CASCADE,

    CONSTRAINT FK_Reservation_Book
        FOREIGN KEY (Book_ID)
        REFERENCES Book(Book_ID)
        ON DELETE CASCADE
);

-- Payment table

CREATE TABLE Payment(
    Payment_ID INT NOT NULL,
    Loan_ID INT NOT NULL,

    Payment_Method VARCHAR2(100) NOT NULL,
    Payment_Date DATE NOT NULL,

    Payment_Status VARCHAR2(50)
        CHECK (Payment_Status IN ('Pending', 'Completed','Cancelled')) NOT NULL,

    Amount NUMBER(10,2) CHECK (Amount >= 0) NOT NULL,

    CONSTRAINT PK_Payment PRIMARY KEY (Payment_ID),

    CONSTRAINT FK_Payment_Loan
        FOREIGN KEY (Loan_ID)
        REFERENCES Loan(Loan_ID)
        ON DELETE CASCADE
);

-- Publisher Address table

CREATE TABLE Publisher_Address(
    Publisher_ID INT NOT NULL,
    Publisher_Address VARCHAR2(100) NOT NULL,

    CONSTRAINT PK_PublisherAddress
        PRIMARY KEY (Publisher_ID, Publisher_Address),

    CONSTRAINT FK_PublisherAddress_Publisher
        FOREIGN KEY (Publisher_ID)
        REFERENCES Publisher(Publisher_ID)
        ON DELETE CASCADE
);
