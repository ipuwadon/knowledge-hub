CREATE OR REPLACE PACKAGE BODY pkg_payments AS

    PROCEDURE finalize_payment(p_claim_id IN NUMBER) IS
        v_amount NUMBER;
    BEGIN
        SELECT amount INTO v_amount FROM claims WHERE claim_id = p_claim_id;

        INSERT INTO payments (payment_id, claim_id, amount, payment_date, status)
        VALUES (payment_seq.NEXTVAL, p_claim_id, v_amount, SYSDATE, 'PAID');

        pkg_audit.log_action(p_claim_id, 'Payment finalized');
    END finalize_payment;

END pkg_payments;
/