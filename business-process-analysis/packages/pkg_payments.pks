CREATE OR REPLACE PACKAGE pkg_payments AS
    PROCEDURE finalize_payment(p_claim_id IN NUMBER);
END pkg_payments;
/