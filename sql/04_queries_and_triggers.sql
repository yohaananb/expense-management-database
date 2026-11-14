-- ============================================================
-- EXPENSE MANAGEMENT DATABASE
-- 04 - QUERIES AND TRIGGERS
-- ============================================================


-- ============================================================
-- QUERIES
-- ============================================================


-- ============================================================
-- Query 1
-- Average expense amount by user and group
-- ============================================================

SELECT
    u.first_name,
    u.last_name,
    g.group_name,
    AVG(e.amount) AS average
FROM Expense e
JOIN AppUser u
    ON e.appUserId = u.appUserId
JOIN AppGroup g
    ON e.appGroupId = g.appGroupId
GROUP BY
    u.first_name,
    u.last_name,
    g.group_name
ORDER BY
    u.first_name ASC,
    u.last_name ASC,
    g.group_name ASC;


-- ============================================================
-- Query 2
-- Average expense amount by category and group
-- between June and August 2025
-- ============================================================

SELECT
    c.categoryName,
    g.group_name,
    AVG(e.amount) AS average
FROM Expense e
JOIN AppGroup g
    ON e.appGroupId = g.appGroupId
JOIN Category c
    ON e.categoryId = c.categoryId
WHERE e.expenseDate BETWEEN
      TO_DATE('2025-06-01', 'YYYY-MM-DD')
      AND TO_DATE('2025-08-31', 'YYYY-MM-DD')
GROUP BY
    c.categoryName,
    g.group_name
ORDER BY
    g.group_name,
    c.categoryName;


-- ============================================================
-- Query 3
-- Total group and private messages sent by each user
-- ============================================================

SELECT
    u.first_name,
    u.last_name,
    COUNT(DISTINCT g.messageGroupId) AS total_group_messages,
    COUNT(DISTINCT p.messagePrivateId) AS total_private_messages,
    COUNT(DISTINCT g.messageGroupId)
        + COUNT(DISTINCT p.messagePrivateId) AS total_messages
FROM AppUser u
LEFT JOIN MessageGroup g
    ON u.appUserId = g.senderId
LEFT JOIN MessagePrivate p
    ON u.appUserId = p.senderId
GROUP BY
    u.first_name,
    u.last_name
ORDER BY
    total_messages DESC;


-- ============================================================
-- Query 4
-- Payments whose amount is above the average payment
-- amount of their group
-- ============================================================

SELECT
    g.group_name AS group_name,
    payer.first_name AS payer_first_name,
    payer.last_name AS payer_last_name,
    payee.first_name AS payee_first_name,
    payee.last_name AS payee_last_name,
    p.amount,
    p.paymentDate
FROM Payment p
LEFT JOIN AppGroup g
    ON p.appGroupId = g.appGroupId
LEFT JOIN AppUser payer
    ON p.payerId = payer.appUserId
LEFT JOIN AppUser payee
    ON p.payeeId = payee.appUserId
WHERE p.amount > (
    SELECT AVG(p2.amount)
    FROM Payment p2
    WHERE p2.appGroupId = p.appGroupId
)
ORDER BY
    g.group_name,
    p.amount DESC;


-- ============================================================
-- Query 5
-- Minimum and maximum expenses for the "Invoces" category
-- ============================================================

SELECT
    g.group_name AS group_name,
    u.first_name AS first_name,
    u.last_name AS last_name,
    MIN(e.amount) AS minimum_expense,
    MAX(e.amount) AS maximum_expense
FROM Expense e
JOIN AppUser u
    ON e.appUserId = u.appUserId
JOIN AppGroup g
    ON e.appGroupId = g.appGroupId
JOIN Category c
    ON e.categoryId = c.categoryId
WHERE c.categoryName = 'Invoces'
GROUP BY
    g.group_name,
    u.first_name,
    u.last_name
ORDER BY
    g.group_name;


-- ============================================================
-- Query 6
-- Unread notifications received by active owners/admins,
-- considering only notifications belonging to the same group
-- ============================================================

SELECT
    u.first_name || ' ' || u.last_name AS full_name,
    g.group_name AS group_name,
    COUNT(n.notificationId) AS unread_notifications
FROM AppUser u
JOIN Membership m
    ON u.appUserId = m.appUserId
JOIN AppGroup g
    ON m.appGroupId = g.appGroupId
JOIN Notification n
    ON u.appUserId = n.recipientId
JOIN Payment p
    ON n.paymentId = p.paymentId
   AND p.appGroupId = m.appGroupId
WHERE m.leavingDate IS NULL
  AND m.memberRole IN ('Owner', 'Admin')
  AND n.isRead = 'N'
GROUP BY
    u.first_name,
    u.last_name,
    g.group_name
HAVING COUNT(n.notificationId) >= 1
ORDER BY
    g.group_name;


-- ============================================================
-- TRIGGERS
-- ============================================================


-- ============================================================
-- Trigger 1
-- A member cannot leave a group if their balance is not zero
-- ============================================================

CREATE OR REPLACE TRIGGER check_balance_before_leave
BEFORE UPDATE ON Membership
FOR EACH ROW
WHEN (NEW.leavingDate IS NOT NULL AND OLD.leavingDate IS NULL)
DECLARE
    v_total_paid NUMBER := 0;
    v_total_participation NUMBER := 0;
    v_total_payments_made NUMBER := 0;
    v_total_payments_received NUMBER := 0;
    v_balance NUMBER := 0;

BEGIN

    -- Total expenses paid by the user
    SELECT NVL(SUM(amount), 0)
    INTO v_total_paid
    FROM Expense
    WHERE appUserId = :NEW.appUserId
      AND appGroupId = :NEW.appGroupId;

    -- Total participation amount
    SELECT NVL(SUM(amount), 0)
    INTO v_total_participation
    FROM ParticipationExpense
    WHERE appUserId = :NEW.appUserId
      AND appGroupId = :NEW.appGroupId;

    -- Total payments made
    SELECT NVL(SUM(amount), 0)
    INTO v_total_payments_made
    FROM Payment
    WHERE payerId = :NEW.appUserId
      AND appGroupId = :NEW.appGroupId;

    -- Total payments received
    SELECT NVL(SUM(amount), 0)
    INTO v_total_payments_received
    FROM Payment
    WHERE payeeId = :NEW.appUserId
      AND appGroupId = :NEW.appGroupId;

    -- Calculate balance
    v_balance := v_total_paid
                 - v_total_participation
                 + v_total_payments_received
                 - v_total_payments_made;

    -- User can only leave with a zero balance
    IF ABS(v_balance) > 0.01 THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Cannot leave group: user balance must be zero before leaving.'
        );
    END IF;

END;



-- ============================================================
-- Trigger 2
-- Payer and payee must belong to the group and be active
-- ============================================================

CREATE OR REPLACE TRIGGER tgr_same_group
BEFORE INSERT OR UPDATE ON Payment
FOR EACH ROW
DECLARE
    payer_groupId NUMBER;
    payee_groupId NUMBER;

BEGIN

    SELECT COUNT(*)
    INTO payer_groupId
    FROM Membership
    WHERE appUserId = :NEW.payerId
      AND appGroupId = :NEW.appGroupId
      AND leavingDate IS NULL;

    SELECT COUNT(*)
    INTO payee_groupId
    FROM Membership
    WHERE appUserId = :NEW.payeeId
      AND appGroupId = :NEW.appGroupId
      AND leavingDate IS NULL;

    IF payer_groupId = 0 THEN

        RAISE_APPLICATION_ERROR(
            -20003,
            'The payer have to belong to the group'
        );

    ELSIF payee_groupId = 0 THEN

        RAISE_APPLICATION_ERROR(
            -20004,
            'The payee have to belong to the group'
        );

    END IF;

END;



-- ============================================================
-- Trigger 3
-- Automatically generates the ID and timestamp
-- for private messages
-- ============================================================

CREATE SEQUENCE sequ_pm
START WITH 11;


CREATE OR REPLACE TRIGGER tg_pmID
BEFORE INSERT ON MessagePrivate
FOR EACH ROW
BEGIN

    SELECT sequ_pm.NEXTVAL
    INTO :NEW.messagePrivateId
    FROM dual;

END;



CREATE OR REPLACE TRIGGER tg_defaultdate
BEFORE INSERT ON MessagePrivate
FOR EACH ROW
BEGIN

    IF :NEW.messageTime IS NULL THEN
        :NEW.messageTime := CURRENT_TIMESTAMP;
    END IF;

END;



-- ============================================================
-- Trigger 4
-- When the payment currency differs from the group's base
-- currency, an exchange rate must exist for that date
-- ============================================================

CREATE OR REPLACE TRIGGER check_currency
BEFORE INSERT OR UPDATE ON Payment
FOR EACH ROW
DECLARE
    v_base_currency NUMBER;
    v_exists NUMBER;

BEGIN

    -- Get the group's base currency
    SELECT baseCurrencyId
    INTO v_base_currency
    FROM AppGroup
    WHERE appGroupId = :NEW.appGroupId;

    -- Check exchange rate only when currencies differ
    IF :NEW.currencyId != v_base_currency THEN

        SELECT COUNT(*)
        INTO v_exists
        FROM ExchangeRate
        WHERE currencyFrom = :NEW.currencyId
          AND currencyTo = v_base_currency
          AND TRUNC(exchangeDate) = TRUNC(:NEW.paymentDate);

        -- Reject payment if no exchange rate exists
        IF v_exists = 0 THEN

            RAISE_APPLICATION_ERROR(
                -20002,
                'Missing exchange rate for this payment date.'
            );

        END IF;

    END IF;

END;
