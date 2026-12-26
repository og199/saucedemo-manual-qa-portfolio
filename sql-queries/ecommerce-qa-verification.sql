-- ============================================================================
-- QA Database Verification Queries — E-Commerce Domain (Users, Orders, Items)
-- Purpose: Validate backend data integrity after UI/API actions
-- ============================================================================

-- 1. Verify New User Registration (SELECT + WHERE)
-- Expected: 1 row matching the registered email and active status
SELECT id, email, full_name, status, created_at
FROM users
WHERE email = 'og199@example.com';

-- 2. Verify Order & User Linkage (INNER JOIN)
-- Expected: Order record accurately linked to the customer account
SELECT 
    u.id AS user_id,
    u.email,
    o.id AS order_id,
    o.order_status,
    o.total_amount,
    o.created_at AS order_date
FROM users u
INNER JOIN orders o ON u.id = o.user_id
WHERE u.email = 'og199@example.com'
ORDER BY o.created_at DESC;

-- 3. Detect Orphaned Orders / Missing Customer Records (LEFT JOIN + IS NULL)
-- Expected: 0 rows (no orders should exist without a valid user record)
SELECT 
    o.id AS orphaned_order_id,
    o.user_id,
    o.total_amount
FROM orders o
LEFT JOIN users u ON o.user_id = u.id
WHERE u.id IS NULL;

-- 4. Detect Duplicate User Accounts (GROUP BY + HAVING)
-- Expected: 0 rows (uniqueness constraint prevents duplicate user emails)
SELECT 
    email,
    COUNT(*) AS account_count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

-- 5. Verify Order Total Matches Line Items (JOIN + GROUP BY + HAVING)
-- Expected: 0 rows (stored order total matches sum of item quantities * prices)
SELECT 
    o.id AS order_id,
    o.total_amount AS stored_total,
    SUM(oi.quantity * oi.unit_price) AS calculated_total
FROM orders o
INNER JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id, o.total_amount
HAVING o.total_amount <> SUM(oi.quantity * oi.unit_price);
