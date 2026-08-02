CREATE OR REPLACE FUNCTION fn_get_customer_summary(p_customer_id IN NUMBER)
RETURN VARCHAR2 IS
    v_summary VARCHAR2(200);
    v_claims NUMBER;
    v_payments NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_claims FROM claims WHERE customer_id = p_customer_id;
    SELECT COUNT(*) INTO v_payments FROM payments p
    JOIN claims c ON p.claim_id = c.claim_id
    WHERE c.customer_id = p_customer_id;

    v_summary := 'Customer ' || p_customer_id || ': ' || v_claims || ' claims, ' || v_payments || ' payments';
    RETURN v_summary;
END fn_get_customer_summary;
/