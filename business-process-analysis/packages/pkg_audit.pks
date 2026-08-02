CREATE OR REPLACE PACKAGE pkg_audit AS
    PROCEDURE log_action(p_claim_id IN NUMBER, p_action IN VARCHAR2);
END pkg_audit;
/