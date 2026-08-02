CREATE OR REPLACE FUNCTION fn_get_claim_status(p_claim_id IN NUMBER)
RETURN VARCHAR2 IS
    v_status VARCHAR2(20);
BEGIN
    SELECT status INTO v_status FROM claims WHERE claim_id = p_claim_id;
    RETURN v_status;
END fn_get_claim_status;
/