CREATE OR REPLACE PACKAGE BODY pkg_audit AS

    PROCEDURE log_action(p_claim_id IN NUMBER, p_action IN VARCHAR2) IS
    BEGIN
        INSERT INTO claim_audit (audit_id, claim_id, action, action_date)
        VALUES (claim_audit_seq.NEXTVAL, p_claim_id, p_action, SYSDATE);
    END log_action;

END pkg_audit;
/