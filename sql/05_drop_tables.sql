-- ============================================================
-- EXPENSE MANAGEMENT DATABASE
-- 05 - DROP TABLES
-- ============================================================


-- ============================================================
-- Drop tables with foreign key dependencies first
-- ============================================================

DROP TABLE MessagePrivate CASCADE CONSTRAINTS;

DROP TABLE MessageGroup CASCADE CONSTRAINTS;

DROP TABLE Notification CASCADE CONSTRAINTS;

DROP TABLE Payment CASCADE CONSTRAINTS;

DROP TABLE ExchangeRate CASCADE CONSTRAINTS;

DROP TABLE ParticipationExpense CASCADE CONSTRAINTS;

DROP TABLE Expense CASCADE CONSTRAINTS;

DROP TABLE Category CASCADE CONSTRAINTS;

DROP TABLE Membership CASCADE CONSTRAINTS;


-- ============================================================
-- Drop main/reference tables
-- ============================================================

DROP TABLE AppGroup CASCADE CONSTRAINTS;

DROP TABLE Currency CASCADE CONSTRAINTS;

DROP TABLE AppUser CASCADE CONSTRAINTS;

-- ============================================================
-- Drop sequence used by private message IDs
-- ============================================================

DROP SEQUENCE sequ_pm;