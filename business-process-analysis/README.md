# Business Process Analysis with PL/SQL

This project demonstrates how to understand **business processes, business logic, and workflow** by analyzing **Oracle PL/SQL source code** and **table structures**.  
It simulates a simplified **insurance claim workflow system** with modular packages, procedures, and functions.

---

## 📂 Project Structure

business-process-analysis/
│
├── tables/          # Database schema
│   ├── customers.sql
│   ├── claims.sql
│   ├── claim_audit.sql
│   ├── payments.sql
│
├── packages/        # Business logic modules
│   ├── pkg_claims.pks / .pkb
│   ├── pkg_payments.pks / .pkb
│   ├── pkg_audit.pks / .pkb
│
└── functions/       # Utility and reporting functions
├── fn_get_claim_status.sql
├── fn_get_customer_summary.sql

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
    A[Customer] --> B[Submit Claim]
    B --> C{Review Claim}
    C -->|Approve| D[Claim Approved]
    C -->|Reject| E[Claim Rejected]
    D --> F[Audit Log: Approved]
    E --> F[Audit Log: Rejected]
    D --> G[Finalize Payment]
    G --> H[Audit Log: Payment]
    H --> I[Reporting Functions]
    I --> J[Customer Summary]
	

---

### 🧠 What this shows:
- **Customer** submits a claim.  
- Claim goes through **review** (approve or reject).  
- Every action is recorded in the **audit log**.  
- Approved claims move to **payment processing**.  
- Functions provide **status checks** and **customer summaries** for reporting.  

---
