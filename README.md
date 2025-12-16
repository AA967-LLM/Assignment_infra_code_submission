# Terraform Infra Assignment

This repo provisions Azure infrastructure using Terraform modules (resource groups, virtual networks/subnets, NSGs, storage accounts, and Linux VMs with NIC/public IP). CI/CD runs via Azure Pipelines with security checks and gated applies.

## Trunk-based workflow
- `main` is the trunk; every change lands through a short-lived branch and PR.
- PRs must be small, rebased on latest `main`, and pass pipeline checks (fmt, validate, tflint, tfsec, plan).
- Apply runs only from `main` via the gated `Apply` stage (environment approval required).
- Fix forward: revert only if needed, otherwise follow-on PRs address issues quickly.

## How to run locally
1) Export Azure creds: `ARM_CLIENT_ID`, `ARM_CLIENT_SECRET`, `ARM_SUBSCRIPTION_ID`, `ARM_TENANT_ID`.
2) Install Terraform >= 1.6 plus optional tools `tflint` and `tfsec`.
3) From repo root:
   - `terraform fmt -recursive`
   - `terraform init`
   - `terraform validate`
   - `terraform plan -out=tfplan`
4) Apply (only when ready): `terraform apply tfplan`.

## Azure Pipelines
- Triggers on PRs to `main` and pushes to `main`.
- Jobs: `terraform fmt -check`, `terraform validate`, `tflint`, `tfsec`, and `terraform plan` (artifact published).
- Apply stage is `main`-only and requires manual approval via the `tf-prod` environment.

## Module overview
- `modules/resource_group`: creates resource groups.
- `modules/network`: virtual networks and subnets.
- `modules/nsg`: network security groups and optional rules.
- `modules/storage`: storage accounts.
- `modules/compute`: NICs, optional public IPs, and Linux VMs.
