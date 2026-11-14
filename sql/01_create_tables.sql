-- =====================================================
-- EXPENSE MANAGEMENT DATABASE
-- 01 - CREATE TABLES
-- =====================================================
--
-- This script creates the relational database schema
-- for the expense management application.
--
-- Oracle SQL / PL-SQL
-- =====================================================


-- =====================================================
-- 1. USERS AND GROUPS
-- =====================================================

CREATE TABLE AppUser (
    appUserId NUMBER NOT NULL,
    first_name VARCHAR2(25) NOT NULL,
    last_name VARCHAR2(25) NOT NULL,
    email VARCHAR2(50) DEFAULT NULL,
    alias VARCHAR2(25),
    phone CHAR(9),

    CONSTRAINT pk_app_user PRIMARY KEY (appUserId),
    CONSTRAINT uq_app_user_email UNIQUE (email)
);


CREATE TABLE AppGroup (
    appGroupId NUMBER NOT NULL,
    group_name VARCHAR2(25) NOT NULL,
    creation_date DATE NOT NULL,
    group_description VARCHAR2(100),
    baseCurrencyId NUMBER NOT NULL,

    CONSTRAINT pk_app_group PRIMARY KEY (appGroupId)
);


-- =====================================================
-- 2. GROUP MEMBERSHIP
-- =====================================================

CREATE TABLE Membership (
    appUserId NUMBER NOT NULL,
    appGroupId NUMBER NOT NULL,
    joiningDate DATE NOT NULL,
    memberRole VARCHAR2(10) NOT NULL,
    leavingDate DATE,

    CONSTRAINT pk_membership
        PRIMARY KEY (appUserId, appGroupId),

    CONSTRAINT chk_membership_role
        CHECK (memberRole IN ('Owner', 'Admin', 'Member'))
);


-- =====================================================
-- 3. EXPENSES
-- =====================================================

CREATE TABLE Expense (
    expenseId NUMBER NOT NULL,
    appGroupId NUMBER NOT NULL,
    appUserId NUMBER NOT NULL,
    amount NUMBER(10, 2) NOT NULL,
    currencyId NUMBER NOT NULL,
    expenseDate DATE NOT NULL,
    registrationDate DATE NOT NULL,
    divisionType VARCHAR2(10) NOT NULL,
    categoryId NUMBER NOT NULL,

    CONSTRAINT pk_expense
        PRIMARY KEY (expenseId),

    CONSTRAINT chk_expense_division_type
        CHECK (divisionType IN ('Equal', 'Shared', 'Exact'))
);


CREATE TABLE ParticipationExpense (
    expenseID NUMBER NOT NULL,
    appUserId NUMBER NOT NULL,
    appGroupId NUMBER NOT NULL,
    amount NUMBER(10, 2) NOT NULL,

    CONSTRAINT pk_participation_expense
        PRIMARY KEY (expenseID, appUserId, appGroupId)
);


-- =====================================================
-- 4. CATEGORIES
-- =====================================================

CREATE TABLE Category (
    categoryId NUMBER NOT NULL,
    appGroupId NUMBER NOT NULL,
    categoryName VARCHAR2(10),

    CONSTRAINT pk_category
        PRIMARY KEY (categoryId),

    CONSTRAINT uq_category_group_name
        UNIQUE (appGroupId, categoryName)
);


-- =====================================================
-- 5. CURRENCIES AND EXCHANGE RATES
-- =====================================================

CREATE TABLE Currency (
    currencyId NUMBER NOT NULL,
    currencyName VARCHAR2(15) NOT NULL,

    CONSTRAINT pk_currency
        PRIMARY KEY (currencyId)
);


CREATE TABLE ExchangeRate (
    rateId NUMBER NOT NULL,
    currencyFrom NUMBER NOT NULL,
    currencyTo NUMBER NOT NULL,
    exchangeDate DATE NOT NULL,
    rate NUMBER NOT NULL,

    CONSTRAINT pk_exchange_rate
        PRIMARY KEY (rateId),

    CONSTRAINT uq_exchange_rate
        UNIQUE (currencyFrom, currencyTo, exchangeDate)
);


-- =====================================================
-- 6. PAYMENTS
-- =====================================================

CREATE TABLE Payment (
    paymentId NUMBER NOT NULL,
    appGroupId NUMBER NOT NULL,
    payerId NUMBER NOT NULL,
    payeeId NUMBER NOT NULL,
    amount NUMBER(10, 2) NOT NULL,
    currencyId NUMBER NOT NULL,
    paymentDate DATE NOT NULL,
    note VARCHAR2(100),

    CONSTRAINT pk_payment
        PRIMARY KEY (paymentId)
);


-- =====================================================
-- 7. NOTIFICATIONS
-- =====================================================

CREATE TABLE Notification (
    notificationId NUMBER NOT NULL,
    paymentId NUMBER NOT NULL,
    recipientId NUMBER NOT NULL,
    notificationText VARCHAR2(100),
    notificationTime TIMESTAMP NOT NULL,
    isRead VARCHAR2(2) NOT NULL,

    CONSTRAINT pk_notification
        PRIMARY KEY (notificationId),

    CONSTRAINT chk_notification_is_read
        CHECK (isRead IN ('Y', 'N'))
);


-- =====================================================
-- 8. GROUP MESSAGES
-- =====================================================

CREATE TABLE MessageGroup (
    messageGroupId NUMBER NOT NULL,
    appGroupId NUMBER NOT NULL,
    senderId NUMBER NOT NULL,
    messageText VARCHAR2(100) NOT NULL,
    messageTime TIMESTAMP NOT NULL,

    CONSTRAINT pk_message_group
        PRIMARY KEY (messageGroupId)
);


-- =====================================================
-- 9. PRIVATE MESSAGES
-- =====================================================

CREATE TABLE MessagePrivate (
    messagePrivateId NUMBER NOT NULL,
    appGroupId NUMBER NOT NULL,
    senderId NUMBER NOT NULL,
    recipientId NUMBER NOT NULL,
    messageText VARCHAR2(100) NOT NULL,
    messageTime TIMESTAMP NOT NULL,

    CONSTRAINT pk_message_private
        PRIMARY KEY (messagePrivateId)
);