# Business Process Analysis with PL/SQL

This project demonstrates how to understand **business processes, business logic, and workflow** by analyzing **Oracle PL/SQL source code** and **table structures**.  
It simulates a simplified **insurance claim workflow system** with modular packages, procedures, and functions.

---

## 📂 Project Structure

business-process-analysis/

tables/ # Database schema
- customers.sql
- claims.sql
- claim_audit.sql
- payments.sql

packages/ # Business logic modules
- pkg_claims.pks / .pkb
- pkg_payments.pks / .pkb
- pkg_audit.pks / .pkb

functions/ # Utility and reporting functions
- fn_get_claim_status.fnc
- fn_get_customer_summary.fnc

---

## 🧱 Database Tables

- **customers** → Stores customer information  
- **claims** → Tracks claim lifecycle (pending, approved, rejected)  
- **claim_audit** → Logs workflow actions for compliance and traceability  
- **payments** → Records claim payments and settlement status  

---

## 📦 Packages

- **pkg_claims** → Create, approve, reject claims  
- **pkg_payments** → Finalize payments for approved claims  
- **pkg_audit** → Centralized logging of all workflow actions  

---

## 🧮 Functions

- **fn_get_claim_status** → Returns current status of a claim  
- **fn_get_customer_summary** → Provides aggregated summary of claims and payments for a customer  

---

## 🔄 Business Workflow

1. **Customer submits claim** → `pkg_claims.create_claim`  
2. **Claim reviewed** → `pkg_claims.approve_claim` or `pkg_claims.reject_claim`  
3. **Audit logged** → `pkg_audit.log_action`  
4. **Payment processed** → `pkg_payments.finalize_payment`  
5. **Status retrieved** → `fn_get_claim_status`  
6. **Customer summary generated** → `fn_get_customer_summary`  

---

## 🎯 Objective

This repository shows how developers and analysts can:
- Reconstruct **business rules** from PL/SQL code  
- Understand **workflow processes** from procedures and audit logs  
- Map **business processes** by analyzing table structures and relationships  

**Takeaway:** Source code + table structures = the blueprint of the business process.

## 🔄 Business Workflow Diagram

flowchart TD
1. A[Customer] --> B[Submit Claim]
2. B --> C{Review Claim}
3. C -->|Approve| D[Claim Approved]
4. C -->|Reject| E[Claim Rejected]
5. D --> F[Audit Log: Approved]
6. E --> F[Audit Log: Rejected]
7. D --> G[Finalize Payment]
8. G --> H[Audit Log: Payment]
9. H --> I[Reporting Functions]
10. I --> J[Customer Summary]

	

---

### 🧠 What this shows:
- **Customer** submits a claim.  
- Claim goes through **review** (approve or reject).  
- Every action is recorded in the **audit log**.  
- Approved claims move to **payment processing**.  
- Functions provide **status checks** and **customer summaries** for reporting.  

---
