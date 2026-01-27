# MySQL RDS Multi-Service User Isolation

## Objective
- Each service has a dedicated DB user.
- Each user is restricted to the DB that service uses.
- Enforces least privilege + zero-trust.
- Shared users are removed after rollout.

## Structure
- `sql/` - SQL scripts to create users, enforce policies, logging, etc.
- `terraform/` - Infrastructure as Code for DB security (parameter groups, passwords).
- `tests/` - Scripts to validate SSL, privileges, and connection limits.
- `docs/` - Optional diagrams or additional documentation.

## Instructions
1. Replace placeholder passwords in SQL or Terraform files with secure environment variables.
2. Apply SQL scripts to your RDS instance in order.
3. Use Terraform to enforce secure DB parameter groups and generate random passwords.
4. Run test scripts to validate isolation and SSL enforcement.

