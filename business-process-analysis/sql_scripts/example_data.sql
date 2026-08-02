-- Insert sample customers
INSERT INTO customers (customer_id, name, email, join_date)
VALUES (1, 'Alice Smith', 'alice.smith@example.com', DATE '2020-01-15');

INSERT INTO customers (customer_id, name, email, join_date)
VALUES (2, 'Bob Johnson', 'bob.johnson@example.com', DATE '2021-03-22');

INSERT INTO customers (customer_id, name, email, join_date)
VALUES (3, 'Charlie Lee', 'charlie.lee@example.com', DATE '2022-07-10');

-- Insert sample claims
INSERT INTO claims (claim_id, customer_id, status, amount, created_date)
VALUES (101, 1, 'PENDING', 5000, SYSDATE);

INSERT INTO claims (claim_id, customer_id, status, amount, created_date)
VALUES (102, 2, 'APPROVED', 12000, SYSDATE);

INSERT INTO claims (claim_id, customer_id, status, amount, created_date)
VALUES (103, 3, 'REJECTED', 8000, SYSDATE);

-- Insert sample audit logs
INSERT INTO claim_audit (audit_id, claim_id, action, action_date)
VALUES (1001, 101, 'Claim created', SYSDATE);

INSERT INTO claim_audit (audit_id, claim_id, action, action_date)
VALUES (1002, 102, 'Claim approved', SYSDATE);

INSERT INTO claim_audit (audit_id, claim_id, action, action_date)
VALUES (1003, 103, 'Claim rejected: Missing documents', SYSDATE);

-- Insert sample payments
INSERT INTO payments (payment_id, claim_id, amount, payment_date, status)
VALUES (2001, 102, 12000, SYSDATE, 'PAID');

COMMIT;