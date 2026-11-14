-- =====================================================
-- EXPENSE MANAGEMENT DATABASE
-- 02 - DEFINE FOREIGN KEY CONSTRAINTS
-- =====================================================
--
-- This script defines the referential integrity
-- constraints between the database tables.
--
-- Oracle SQL
-- =====================================================


-- =====================================================
-- 1. GROUP AND MEMBERSHIP RELATIONSHIPS
-- =====================================================

ALTER TABLE AppGroup
ADD CONSTRAINT fk_group_base_currency
FOREIGN KEY (baseCurrencyId)
REFERENCES Currency(currencyId);


ALTER TABLE Membership
ADD CONSTRAINT fk_membership_user
FOREIGN KEY (appUserId)
REFERENCES AppUser(appUserId);


ALTER TABLE Membership
ADD CONSTRAINT fk_membership_group
FOREIGN KEY (appGroupId)
REFERENCES AppGroup(appGroupId);


-- =====================================================
-- 2. EXPENSE RELATIONSHIPS
-- =====================================================

ALTER TABLE Expense
ADD CONSTRAINT fk_expense_membership
FOREIGN KEY (appGroupId, appUserId)
REFERENCES Membership(appGroupId, appUserId);


ALTER TABLE Expense
ADD CONSTRAINT fk_expense_currency
FOREIGN KEY (currencyId)
REFERENCES Currency(currencyId);


ALTER TABLE Expense
ADD CONSTRAINT fk_expense_category
FOREIGN KEY (categoryId)
REFERENCES Category(categoryId);


-- =====================================================
-- 3. EXPENSE PARTICIPATION RELATIONSHIPS
-- =====================================================

ALTER TABLE ParticipationExpense
ADD CONSTRAINT fk_participation_expense
FOREIGN KEY (expenseId)
REFERENCES Expense(expenseId);


ALTER TABLE ParticipationExpense
ADD CONSTRAINT fk_participation_membership
FOREIGN KEY (appGroupId, appUserId)
REFERENCES Membership(appGroupId, appUserId);


-- =====================================================
-- 4. CATEGORY RELATIONSHIPS
-- =====================================================

ALTER TABLE Category
ADD CONSTRAINT fk_category_group
FOREIGN KEY (appGroupId)
REFERENCES AppGroup(appGroupId);


-- =====================================================
-- 5. EXCHANGE RATE RELATIONSHIPS
-- =====================================================

ALTER TABLE ExchangeRate
ADD CONSTRAINT fk_exchange_rate_from_currency
FOREIGN KEY (currencyFrom)
REFERENCES Currency(currencyId);


ALTER TABLE ExchangeRate
ADD CONSTRAINT fk_exchange_rate_to_currency
FOREIGN KEY (currencyTo)
REFERENCES Currency(currencyId);


-- =====================================================
-- 6. PAYMENT RELATIONSHIPS
-- =====================================================

ALTER TABLE Payment
ADD CONSTRAINT fk_payment_group
FOREIGN KEY (appGroupId)
REFERENCES AppGroup(appGroupId);


ALTER TABLE Payment
ADD CONSTRAINT fk_payment_payer
FOREIGN KEY (appGroupId, payerId)
REFERENCES Membership(appGroupId, appUserId);


ALTER TABLE Payment
ADD CONSTRAINT fk_payment_payee
FOREIGN KEY (appGroupId, payeeId)
REFERENCES Membership(appGroupId, appUserId);


-- =====================================================
-- 7. NOTIFICATION RELATIONSHIPS
-- =====================================================

ALTER TABLE Notification
ADD CONSTRAINT fk_notification_payment
FOREIGN KEY (paymentId)
REFERENCES Payment(paymentId)
ON DELETE CASCADE;


ALTER TABLE Notification
ADD CONSTRAINT fk_notification_recipient
FOREIGN KEY (recipientId)
REFERENCES AppUser(appUserId)
ON DELETE CASCADE;


-- =====================================================
-- 8. GROUP MESSAGE RELATIONSHIPS
-- =====================================================

ALTER TABLE MessageGroup
ADD CONSTRAINT fk_group_message_sender
FOREIGN KEY (appGroupId, senderId)
REFERENCES Membership(appGroupId, appUserId);


-- =====================================================
-- 9. PRIVATE MESSAGE RELATIONSHIPS
-- =====================================================

ALTER TABLE MessagePrivate
ADD CONSTRAINT fk_private_message_sender
FOREIGN KEY (appGroupId, senderId)
REFERENCES Membership(appGroupId, appUserId);


ALTER TABLE MessagePrivate
ADD CONSTRAINT fk_private_message_recipient
FOREIGN KEY (appGroupId, recipientId)
REFERENCES Membership(appGroupId, appUserId);


ALTER TABLE MessagePrivate
ADD CONSTRAINT fk_private_message_group
FOREIGN KEY (appGroupId)
REFERENCES AppGroup(appGroupId);
