CREATE OR REPLACE PACKAGE BODY pkg_claims AS

    PROCEDURE create_claim(p_customer_id IN NUMBER, p_amount IN NUMBER) IS
    BEGIN
        INSERT INTO claims (claim_id, customer_id, status, amount, created_date)
        VALUES (claim_seq.NEXTVAL, p_customer_id, 'PENDING', p_amount, SYSDATE);

        pkg_audit.log_action(claim_seq.CURRVAL, 'Claim created');
    END create_claim;

    PROCEDURE approve_claim(p_claim_id IN NUMBER) IS
    BEGIN
        UPDATE claims SET status = 'APPROVED' WHERE claim_id = p_claim_id;
        pkg_audit.log_action(p_claim_id, 'Claim approved');
    END approve_claim;

    PROCEDURE reject_claim(p_claim_id IN NUMBER, p_reason IN VARCHAR2) IS
    BEGIN
        UPDATE claims SET status = 'REJECTED' WHERE claim_id = p_claim_id;
        pkg_audit.log_action(p_claim_id, 'Claim rejected: ' || p_reason);
    END reject_claim;

END pkg_claims;
/