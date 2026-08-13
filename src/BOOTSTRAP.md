# Bootstrap Stackit Terraform setup

## Prerequisites

- A **STACKIT organization** with your user account registered
- **Owner permissions** on the STACKIT organization
- **STACKIT CLI** installed ([Installation guide](https://github.com/stackitcloud/stackit-cli/blob/main/INSTALLATION.md))

## Bootstrap steps

### 1. Authenticate with STACKIT

Log in interactively via browser:

```bash
stackit auth login
```

### 2. Create a temporary bootstrap project

A short-lived project is needed to create the initial service account for Terraform authentication:

```bash
# get the organization id
stackit organization list

# create the project
stackit project create --name tmp-bootstrap --parent-id <ORGANIZATION_ID>
```

Note the `project_id` from the output.

### 3. Create a bootstrap service account

```bash
stackit service-account create --name bootstrap-sa --project-id <PROJECT_ID>

# Grant the service account owner permissions at the organization level so it can provision all resources:
stackit organization member add <SERVICE_ACCOUNT_EMAIL> --role organization.owner --organization-id <ORGANIZATION_ID>
```

### 4. Configure service account credentials

Create a service account key and configure it for the STACKIT Terraform provider:

```bash
export STACKIT_SERVICE_ACCOUNT_KEY="$(stackit service-account key create --email <SERVICE_ACCOUNT_EMAIL> --project-id <PROJECT_ID> -y --verbosity error)"
```
