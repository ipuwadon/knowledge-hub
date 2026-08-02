CREATE OR REPLACE PACKAGE pkg_claims AS
    PROCEDURE create_claim(p_customer_id IN NUMBER, p_amount IN NUMBER);
    PROCEDURE approve_claim(p_claim_id IN NUMBER);
    PROCEDURE reject_claim(p_claim_id IN NUMBER, p_reason IN VARCHAR2);
END pkg_claims;
/