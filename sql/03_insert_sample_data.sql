/*
===========================================================
EXPENSE MANAGEMENT DATABASE
03 - INSERT SAMPLE DATA
===========================================================

The insertion order follows the foreign-key dependencies
defined in 02_define_foreign_keys.sql.

Insertion order:
1. AppUser
2. Currency
3. AppGroup
4. Membership
5. Category
6. Expense
7. ParticipationExpense
8. ExchangeRate
9. Payment
10. Notification
11. MessageGroup
12. MessagePrivate
===========================================================
*/


-- =========================================================
-- 1. APP USER
-- =========================================================

INSERT INTO APPUSER VALUES
(1, 'Maria', 'Sanchez', 'msasnchez@gmail.com', 'msa', 698569878);

INSERT INTO APPUSER VALUES
(2, 'Jesus', 'Benito', 'jbenito@gmail.com', 'jbe', 654912357);

INSERT INTO APPUSER VALUES
(3, 'Diego', 'Martinez', 'dmartinez@gmail.com', 'dma', 665998312);

INSERT INTO APPUSER VALUES
(4, 'Rodrigo', 'Morales', 'rmorales@gmail.com', 'rmo', NULL);

INSERT INTO APPUSER VALUES
(5, 'Jorge', 'Pizarro', 'jpizarro@gmail.com', 'jpi', 632547896);

INSERT INTO APPUSER VALUES
(6, 'Manuel', 'Lopez', 'mlopez@gmail.com', 'mlo', 665932154);

INSERT INTO APPUSER VALUES
(7, 'Lucia', 'Martin', 'lmartin@gmail.com', 'lma', 614563259);

INSERT INTO APPUSER VALUES
(8, 'Sara', 'Garcia', 'sgarcia@gmail.com', NULL, NULL);

INSERT INTO APPUSER VALUES
(9, 'Raquel', 'Sanchez', 'rsanchez@gmail.com', 'Rsa', 664852354);

INSERT INTO APPUSER VALUES
(10, 'Marta', 'Rodriguez', 'mrodriguez@gmail.com', NULL, 611562498);


-- =========================================================
-- 2. CURRENCY
-- =========================================================

INSERT INTO CURRENCY VALUES (1, 'Euros');
INSERT INTO CURRENCY VALUES (2, 'US Dollars');
INSERT INTO CURRENCY VALUES (3, 'Pound');
INSERT INTO CURRENCY VALUES (4, 'Yen');
INSERT INTO CURRENCY VALUES (5, 'Franc');
INSERT INTO CURRENCY VALUES (6, 'Pesos');
INSERT INTO CURRENCY VALUES (7, 'Yuan');
INSERT INTO CURRENCY VALUES (8, 'Canada Dollars');
INSERT INTO CURRENCY VALUES (9, 'Reales');
INSERT INTO CURRENCY VALUES (10, 'Soles');


-- =========================================================
-- 3. APP GROUP
-- =========================================================

INSERT INTO APPGROUP VALUES
(1, 'Group1', TO_DATE('2025-10-16', 'YYYY-MM-DD'),
 'Trip to Italy', 1);

INSERT INTO APPGROUP VALUES
(2, 'Group2', TO_DATE('2024-01-24', 'YYYY-MM-DD'),
 'Household Expenses', 2);

INSERT INTO APPGROUP VALUES
(3, 'Group3', TO_DATE('2025-08-13', 'YYYY-MM-DD'),
 NULL, 1);

INSERT INTO APPGROUP VALUES
(4, 'Group4', TO_DATE('2023-04-28', 'YYYY-MM-DD'),
 'Trip to Canada', 8);

INSERT INTO APPGROUP VALUES
(5, 'Group5', TO_DATE('2024-02-12', 'YYYY-MM-DD'),
 '3 days in Brazil', 9);

INSERT INTO APPGROUP VALUES
(6, 'Group6', TO_DATE('2025-6-03', 'YYYY-MM-DD'),
 NULL, 3);

INSERT INTO APPGROUP VALUES
(7, 'Group7', TO_DATE('2024-11-30', 'YYYY-MM-DD'),
 'Friends', 1);

INSERT INTO APPGROUP VALUES
(8, 'Group8', TO_DATE('2025-09-05', 'YYYY-MM-DD'),
 'US days', 2);

INSERT INTO APPGROUP VALUES
(9, 'Group9', TO_DATE('2024-05-25', 'YYYY-MM-DD'),
 'Short trip', 1);

INSERT INTO APPGROUP VALUES
(10, 'Group10', TO_DATE('2025-08-13', 'YYYY-MM-DD'),
 NULL, 1);


-- =========================================================
-- 4. MEMBERSHIP
-- =========================================================

INSERT INTO MEMBERSHIP VALUES
(2, 3, TO_DATE('2025-08-13', 'YYYY-MM-DD'), 'Owner', NULL);

INSERT INTO MEMBERSHIP VALUES
(1, 9, TO_DATE('2024-05-25', 'YYYY-MM-DD'), 'Owner', NULL);

INSERT INTO MEMBERSHIP VALUES
(6, 10, TO_DATE('2025-08-13', 'YYYY-MM-DD'), 'Owner', NULL);

INSERT INTO MEMBERSHIP VALUES
(8, 4, TO_DATE('2023-04-28', 'YYYY-MM-DD'), 'Owner', NULL);

INSERT INTO MEMBERSHIP VALUES
(3, 8, TO_DATE('2025-09-05', 'YYYY-MM-DD'), 'Owner', NULL);

INSERT INTO MEMBERSHIP VALUES
(7, 5, TO_DATE('2024-02-12', 'YYYY-MM-DD'), 'Owner', NULL);

INSERT INTO MEMBERSHIP VALUES
(4, 1, TO_DATE('2025-10-16', 'YYYY-MM-DD'), 'Owner', NULL);

INSERT INTO MEMBERSHIP VALUES
(5, 6, TO_DATE('2025-6-03', 'YYYY-MM-DD'), 'Owner', NULL);

INSERT INTO MEMBERSHIP VALUES
(10, 2, TO_DATE('2024-01-24', 'YYYY-MM-DD'), 'Owner', NULL);

INSERT INTO MEMBERSHIP VALUES
(9, 7, TO_DATE('2024-11-30', 'YYYY-MM-DD'), 'Owner', NULL);

INSERT INTO MEMBERSHIP VALUES
(4, 7, TO_DATE('2024-11-30', 'YYYY-MM-DD'),
 'Admin', TO_DATE('2025-09-30', 'YYYY-MM-DD'));

INSERT INTO MEMBERSHIP VALUES
(3, 7, TO_DATE('2024-11-30', 'YYYY-MM-DD'), 'Member', NULL);

INSERT INTO MEMBERSHIP VALUES
(6, 2, TO_DATE('2024-06-03', 'YYYY-MM-DD'), 'Admin', NULL);

INSERT INTO MEMBERSHIP VALUES
(5, 3, TO_DATE('2025-08-15', 'YYYY-MM-DD'), 'Admin', NULL);

INSERT INTO MEMBERSHIP VALUES
(1, 5, TO_DATE('2024-02-14', 'YYYY-MM-DD'), 'Member', NULL);


-- =========================================================
-- 5. CATEGORY
-- =========================================================

INSERT INTO Category VALUES (1, 3, 'Breakfast');
INSERT INTO Category VALUES (2, 3, 'Meal');
INSERT INTO Category VALUES (3, 3, 'Dinner');
INSERT INTO Category VALUES (4, 7, 'Market');
INSERT INTO Category VALUES (5, 7, 'Gifts');
INSERT INTO Category VALUES (6, 2, 'Lihgt');
INSERT INTO Category VALUES (7, 2, 'Water');
INSERT INTO Category VALUES (8, 2, 'Rent');
INSERT INTO Category VALUES (9, 5, 'House');
INSERT INTO Category VALUES (10, 4, 'Flights');
INSERT INTO Category VALUES (11, 7, 'Invoces');
INSERT INTO Category VALUES (12, 5, 'Invoces');


-- =========================================================
-- 6. EXPENSE
-- =========================================================

INSERT INTO EXPENSE VALUES
(1, 3, 2, 100.23, 2,
 TO_DATE('2025-08-15', 'YYYY-MM-DD'),
 TO_DATE('2025-08-16', 'YYYY-MM-DD'),
 'Shared', 2);

INSERT INTO EXPENSE VALUES
(2, 3, 5, 70.00, 1,
 TO_DATE('2025-08-18', 'YYYY-MM-DD'),
 TO_DATE('2025-08-18', 'YYYY-MM-DD'),
 'Equal', 3);

INSERT INTO EXPENSE VALUES
(3, 7, 9, 150.60, 1,
 TO_DATE('2024-12-18', 'YYYY-MM-DD'),
 TO_DATE('2024-12-20', 'YYYY-MM-DD'),
 'Equal', 4);

INSERT INTO EXPENSE VALUES
(4, 7, 3, 100.8, 2,
 TO_DATE('2025-01-15', 'YYYY-MM-DD'),
 TO_DATE('2025-01-20', 'YYYY-MM-DD'),
 'Exact', 5);

INSERT INTO EXPENSE VALUES
(5, 7, 4, 46.23, 2,
 TO_DATE('2025-01-20', 'YYYY-MM-DD'),
 TO_DATE('2025-01-21', 'YYYY-MM-DD'),
 'Exact', 5);

INSERT INTO EXPENSE VALUES
(6, 2, 10, 156.25, 1,
 TO_DATE('2025-01-29', 'YYYY-MM-DD'),
 TO_DATE('2025-01-30', 'YYYY-MM-DD'),
 'Exact', 6);

INSERT INTO EXPENSE VALUES
(7, 2, 6, 200.00, 1,
 TO_DATE('2025-02-02', 'YYYY-MM-DD'),
 TO_DATE('2025-02-05', 'YYYY-MM-DD'),
 'Equal', 7);

INSERT INTO EXPENSE VALUES
(8, 5, 7, 500.00, 1,
 TO_DATE('2025-02-20', 'YYYY-MM-DD'),
 TO_DATE('2025-02-25', 'YYYY-MM-DD'),
 'Equal', 9);

INSERT INTO EXPENSE VALUES
(9, 5, 1, 62.00, 9,
 TO_DATE('2025-02-25', 'YYYY-MM-DD'),
 TO_DATE('2025-02-25', 'YYYY-MM-DD'),
 'Shared', 9);

INSERT INTO EXPENSE VALUES
(10, 5, 1, 90.00, 9,
 TO_DATE('2025-02-27', 'YYYY-MM-DD'),
 TO_DATE('2025-02-28', 'YYYY-MM-DD'),
 'Equal', 9);

INSERT INTO EXPENSE VALUES
(11, 7, 9, 200.00, 1,
 TO_DATE('2025-02-02', 'YYYY-MM-DD'),
 TO_DATE('2025-02-05', 'YYYY-MM-DD'),
 'Equal', 11);

INSERT INTO EXPENSE VALUES
(15, 7, 3, 2.00, 1,
 TO_DATE('2025-03-03', 'YYYY-MM-DD'),
 TO_DATE('2025-03-03', 'YYYY-MM-DD'),
 'Equal', 11);

INSERT INTO EXPENSE VALUES
(13, 5, 1, 1000.00, 1,
 TO_DATE('2025-03-02', 'YYYY-MM-DD'),
 TO_DATE('2025-03-05', 'YYYY-MM-DD'),
 'Equal', 12);

INSERT INTO EXPENSE VALUES
(14, 5, 7, 4.00, 1,
 TO_DATE('2025-03-06', 'YYYY-MM-DD'),
 TO_DATE('2025-03-06', 'YYYY-MM-DD'),
 'Equal', 12);


-- =========================================================
-- 7. PARTICIPATION EXPENSE
-- =========================================================

INSERT INTO PARTICIPATIONEXPENSE VALUES (1, 2, 3, 40.09);
INSERT INTO PARTICIPATIONEXPENSE VALUES (1, 5, 3, 60.14);
INSERT INTO PARTICIPATIONEXPENSE VALUES (2, 5, 3, 35.00);
INSERT INTO PARTICIPATIONEXPENSE VALUES (2, 2, 3, 35.00);
INSERT INTO PARTICIPATIONEXPENSE VALUES (3, 9, 7, 50.20);
INSERT INTO PARTICIPATIONEXPENSE VALUES (3, 4, 7, 50.20);
INSERT INTO PARTICIPATIONEXPENSE VALUES (3, 3, 7, 50.20);
INSERT INTO PARTICIPATIONEXPENSE VALUES (4, 3, 7, 25.20);
INSERT INTO PARTICIPATIONEXPENSE VALUES (4, 4, 7, 25.20);
INSERT INTO PARTICIPATIONEXPENSE VALUES (4, 9, 7, 50.40);
INSERT INTO PARTICIPATIONEXPENSE VALUES (5, 9, 7, 10.00);
INSERT INTO PARTICIPATIONEXPENSE VALUES (5, 3, 7, 20.00);
INSERT INTO PARTICIPATIONEXPENSE VALUES (5, 4, 7, 16.23);
INSERT INTO PARTICIPATIONEXPENSE VALUES (6, 10, 2, 56.00);
INSERT INTO PARTICIPATIONEXPENSE VALUES (6, 6, 2, 100.25);
INSERT INTO PARTICIPATIONEXPENSE VALUES (7, 10, 2, 100.00);
INSERT INTO PARTICIPATIONEXPENSE VALUES (7, 6, 2, 100.00);
INSERT INTO PARTICIPATIONEXPENSE VALUES (8, 7, 5, 300.00);
INSERT INTO PARTICIPATIONEXPENSE VALUES (8, 1, 5, 200.00);
INSERT INTO PARTICIPATIONEXPENSE VALUES (9, 1, 5, 31.00);
INSERT INTO PARTICIPATIONEXPENSE VALUES (9, 7, 5, 31.00);
INSERT INTO PARTICIPATIONEXPENSE VALUES (10, 1, 5, 45.00);
INSERT INTO PARTICIPATIONEXPENSE VALUES (10, 7, 5, 45.00);


-- =========================================================
-- 8. EXCHANGE RATE
-- =========================================================

INSERT INTO EXCHANGERATE VALUES
(1, 1, 2, TO_DATE('2025-01-10', 'YYYY-MM-DD'), 1.08);

INSERT INTO EXCHANGERATE VALUES
(2, 2, 3, TO_DATE('2025-02-15', 'YYYY-MM-DD'), 0.75);

INSERT INTO EXCHANGERATE VALUES
(3, 3, 1, TO_DATE('2025-03-20', 'YYYY-MM-DD'), 1.33);

INSERT INTO EXCHANGERATE VALUES
(4, 4, 1, TO_DATE('2025-04-05', 'YYYY-MM-DD'), 0.007);

INSERT INTO EXCHANGERATE VALUES
(5, 1, 5, TO_DATE('2025-05-10', 'YYYY-MM-DD'), 1.10);

INSERT INTO EXCHANGERATE VALUES
(6, 5, 6, TO_DATE('2025-06-25', 'YYYY-MM-DD'), 5.20);

INSERT INTO EXCHANGERATE VALUES
(7, 6, 7, TO_DATE('2025-07-15', 'YYYY-MM-DD'), 0.30);

INSERT INTO EXCHANGERATE VALUES
(8, 7, 8, TO_DATE('2025-08-05', 'YYYY-MM-DD'), 0.18);

INSERT INTO EXCHANGERATE VALUES
(9, 8, 9, TO_DATE('2025-09-10', 'YYYY-MM-DD'), 3.90);

INSERT INTO EXCHANGERATE VALUES
(10, 9, 10, TO_DATE('2025-10-10', 'YYYY-MM-DD'), 0.75);


-- =========================================================
-- 9. PAYMENT
-- =========================================================

INSERT INTO Payment VALUES
(1, 3, 5, 2, 50.00, 2,
 TO_DATE('2025-08-17', 'YYYY-MM-DD'),
 'Payment for shared expense');

INSERT INTO Payment VALUES
(2, 3, 2, 5, 35.00, 1,
 TO_DATE('2025-08-19', 'YYYY-MM-DD'),
 'Payment for equal expense');

INSERT INTO Payment VALUES
(3, 7, 3, 9, 100.00, 1,
 TO_DATE('2024-12-22', 'YYYY-MM-DD'),
 'Payment for equal expense');

INSERT INTO Payment VALUES
(4, 7, 4, 3, 80.00, 2,
 TO_DATE('2025-01-21', 'YYYY-MM-DD'),
 'Payment for exact expense');

INSERT INTO Payment VALUES
(5, 7, 9, 4, 40.00, 2,
 TO_DATE('2025-01-22', 'YYYY-MM-DD'),
 'Payment for exact expense');

INSERT INTO Payment VALUES
(6, 2, 6, 10, 150.00, 1,
 TO_DATE('2025-01-31', 'YYYY-MM-DD'),
 'Payment for exact expense');

INSERT INTO Payment VALUES
(7, 2, 10, 6, 190.00, 1,
 TO_DATE('2025-02-06', 'YYYY-MM-DD'),
 'Payment for equal expense');

INSERT INTO Payment VALUES
(8, 5, 1, 7, 400.00, 1,
 TO_DATE('2025-02-26', 'YYYY-MM-DD'),
 'Payment for equal expense');

INSERT INTO Payment VALUES
(9, 5, 7, 1, 60.00, 9,
 TO_DATE('2025-02-26', 'YYYY-MM-DD'),
 'Payment for shared expense');

INSERT INTO Payment VALUES
(10, 5, 7, 1, 85.00, 9,
 TO_DATE('2025-02-28', 'YYYY-MM-DD'),
 'Payment for equal expense');


-- =========================================================
-- 10. NOTIFICATION
-- =========================================================

INSERT INTO NOTIFICATION VALUES
(1, 1, 2, 'Payment received for expense',
 TO_DATE('2025-08-20', 'YYYY-MM-DD'), 'N');

INSERT INTO NOTIFICATION VALUES
(2, 2, 5, 'Payment received for expense',
 TO_DATE('2025-08-22', 'YYYY-MM-DD'), 'Y');

INSERT INTO NOTIFICATION VALUES
(3, 3, 3, 'Payment received for expense',
 TO_DATE('2024-12-25', 'YYYY-MM-DD'), 'N');

INSERT INTO NOTIFICATION VALUES
(4, 4, 4, 'Payment received for expense',
 TO_DATE('2025-01-22', 'YYYY-MM-DD'), 'Y');

INSERT INTO NOTIFICATION VALUES
(5, 5, 9, 'Payment received for expense',
 TO_DATE('2025-01-23', 'YYYY-MM-DD'), 'Y');

INSERT INTO NOTIFICATION VALUES
(6, 6, 10, 'Payment received for expense',
 TO_DATE('2025-01-30', 'YYYY-MM-DD'), 'N');

INSERT INTO NOTIFICATION VALUES
(7, 7, 6, 'Payment received for expense',
 TO_DATE('2025-02-06', 'YYYY-MM-DD'), 'Y');

INSERT INTO NOTIFICATION VALUES
(8, 8, 7, 'Payment received for expense',
 TO_DATE('2025-02-27', 'YYYY-MM-DD'), 'N');

INSERT INTO NOTIFICATION VALUES
(9, 9, 1, 'Payment received for expense',
 TO_DATE('2025-02-26', 'YYYY-MM-DD'), 'Y');

INSERT INTO NOTIFICATION VALUES
(10, 10, 1, 'Payment received for expense',
 TO_DATE('2025-02-28', 'YYYY-MM-DD'), 'N');

INSERT INTO NOTIFICATION VALUES
(11, 10, 1, 'Payment received for expense',
 TO_DATE('2025-02-28', 'YYYY-MM-DD'), 'N');


-- =========================================================
-- 11. MESSAGE GROUP
-- =========================================================

INSERT INTO MessageGroup VALUES
(1, 3, 2, 'Hi team, payment registered.',
 TO_DATE('2025-08-17', 'YYYY-MM-DD'));

INSERT INTO MessageGroup VALUES
(2, 3, 5, 'Payment confirmed, thanks.',
 TO_DATE('2025-08-19', 'YYYY-MM-DD'));

INSERT INTO MessageGroup VALUES
(3, 7, 9, 'Expense settled.',
 TO_DATE('2024-12-22', 'YYYY-MM-DD'));

INSERT INTO MessageGroup VALUES
(4, 7, 3, 'Expense covered.',
 TO_DATE('2025-01-21', 'YYYY-MM-DD'));

INSERT INTO MessageGroup VALUES
(5, 7, 4, 'Expense done.',
 TO_DATE('2025-01-22', 'YYYY-MM-DD'));

INSERT INTO MessageGroup VALUES
(6, 2, 10, 'Expense cleared.',
 TO_DATE('2025-01-31', 'YYYY-MM-DD'));

INSERT INTO MessageGroup VALUES
(7, 2, 6, 'Expense settled.',
 TO_DATE('2025-02-06', 'YYYY-MM-DD'));

INSERT INTO MessageGroup VALUES
(8, 5, 7, 'Expense paid successfully.',
 TO_DATE('2025-02-26', 'YYYY-MM-DD'));

INSERT INTO MessageGroup VALUES
(9, 5, 1, 'Expense  completed.',
 TO_DATE('2025-02-26', 'YYYY-MM-DD'));

INSERT INTO MessageGroup VALUES
(10, 5, 1, 'Expense confirmed.',
 TO_DATE('2025-02-28', 'YYYY-MM-DD'));


-- =========================================================
-- 12. MESSAGE PRIVATE
-- =========================================================

INSERT INTO MESSAGEPRIVATE VALUES
(1, 3, 5, 2, 'Private message test',
 TO_DATE('2025-08-20', 'YYYY-MM-DD'));

INSERT INTO MESSAGEPRIVATE VALUES
(2, 3, 2, 5, 'Private message test',
 TO_DATE('2025-08-22', 'YYYY-MM-DD'));

INSERT INTO MESSAGEPRIVATE VALUES
(3, 7, 9, 3, 'Private message test',
 TO_DATE('2024-12-25', 'YYYY-MM-DD'));

INSERT INTO MESSAGEPRIVATE VALUES
(4, 7, 3, 4, 'Private message test',
 TO_DATE('2025-01-22', 'YYYY-MM-DD'));

INSERT INTO MESSAGEPRIVATE VALUES
(5, 7, 4, 9, 'Private message test',
 TO_DATE('2025-01-23', 'YYYY-MM-DD'));

INSERT INTO MESSAGEPRIVATE VALUES
(6, 2, 10, 6, 'Private message test',
 TO_DATE('2025-01-30', 'YYYY-MM-DD'));

INSERT INTO MESSAGEPRIVATE VALUES
(7, 2, 6, 10, 'Private message test',
 TO_DATE('2025-02-06', 'YYYY-MM-DD'));

INSERT INTO MESSAGEPRIVATE VALUES
(8, 5, 7, 1, 'Private message test',
 TO_DATE('2025-02-27', 'YYYY-MM-DD'));

INSERT INTO MESSAGEPRIVATE VALUES
(9, 5, 1, 7, 'Private message test',
 TO_DATE('2025-02-26', 'YYYY-MM-DD'));

INSERT INTO MESSAGEPRIVATE VALUES
(10, 5, 1, 7, 'Private message test',
 TO_DATE('2025-02-28', 'YYYY-MM-DD'));