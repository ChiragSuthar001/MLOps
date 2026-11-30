# Terraform Lab (GCP)

This folder provisions the **baseline GCP resources** needed by the fine-tuning code using Terraform as Infrastructure as Code (IaC). The configuration manages the following:

- **Google Cloud APIs** — Vertex AI, Artifact Registry, Cloud Storage
- **Artifact Registry** — Docker repository for training images and storing images
- **GCS Bucket** — Storage for training data and model artifacts

## Objective
Learn the fundamentals of Terraform by creating, managing, and destroying a simple GCP infrastructure resource. By the end of this lab, students will:

- Understand the purpose of Terraform.
- Install and configure Terraform.
- Write and apply a basic Terraform configuration.
- Use Terraform commands to manage infrastructure.
- You can follow along step by step, or you can just run the commands using the code in `main.tf`.
- The video for the lab can be found [here](). # need to add a video link

## Prerequisites
- A GCP account with billing enabled.
- Google Cloud CLI installed and configured.
- A project set up in GCP with a linked billing account.
- Terraform installed on your local machine (https://developer.hashicorp.com/terraform/tutorials/gcp-get-started/install-cli).

---

## Prerequisites & Authentication

Terraform **does not store credentials in `.tf` files**. Authentication can be done using one of the following options:

**ADC (recommended):**

```bash
gcloud auth application-default login
```

**Service account key (not recommended for long-term use):**

```bash
export GOOGLE_APPLICATION_CREDENTIALS="/abs/path/to/key.json"
```

---

# Some of the Terraform commands to keep in mind

```bash
terraform init # helps with initialization, and download all the necessary providers and plugins
terraform plan # shows all the changes being applied based on terraform file changes
terraform apply # applies all the changes in the terraform files
terraform destroy # destroys all the resources mentioned in the terraform files
```


# Terraform Beginner Lab (GCP Version)


## 1: Initialize Terraform

![Initialize Terraform](screenshots/terraform_init.png)

On initialization of terraform we get a `.terraform` folder and a `.terraform.lock.hcl` file. The hcl lock file is created by terraform to lock the resources it creates and the processes to avoid duplicate runs or any errors caused my multiple parallel runs.

## 2: Project Files

| File | Purpose |
|------|---------|
| `main.tf` | This file contains resource definitions (APIs, Artifact Registry repo, GCS bucket) |
| `variables.tf` | Input variable declarations (project ID, region, bucket name, etc.) |
| `variables.tfvars` | This files is like .env file, but for terraform files. `variables.tfvars.example` shows the example |
| `outputs.tf` | Output values displayed after `apply` (bucket name, repo URL, etc.). This helps with understanding the changes, created resources, etc. |

## 3: Terraform plan

![Terraform Plan](screenshots/terraform_plan.png)

Terraform plan helps with checking the terraform files for any errors, generate a plan before we apply and changes and helps with visualizing the changes caused by changes in the terraform file.

One can also save a plan in a file using the `-out` flag. For example:

```bash
terraform plan -out=tfplan
```

This command here will create a file named `tfplan` which will have the plan details and running `terraform apply "tfplan"` will apply the plan to the GCP platform.

## 4: Terraform apply

![Terraform apply](screenshots/terraform_apply_creating_started.png)

On `terraform apply`, it will show a short summary as well as ask for a confirmation to apply the changed. Only `yes` is an accepted value here.

On successful terraform apply this is wat the output looks like

![Terraform apply success](screenshots/terraflorm_applied.png)

# 5: Terraform Destroy

```bash
terraform destroy
```

On running this command, terraform deletes all the resources spinned up as a result of `terraform apply`. This also asks for confirmation with `yes` as the only allowed value.

![](screenshots/terraform_destruction_complete.png)

# 6: Verify the resources created in GCP

Before Terraform apply:
![GCP Bucket initial](screenshots/initial_bucket.png)

After Terraform apply:
![GCP Bucket created](screenshots/bucket_created.png)

After Terraform destroy
![GCP Bucket destroy](screenshots/bucket_deleted.png)

In here as you can see, once we run the terraform destroy command it deletes the resources created as shown in the screenshots above.

---

## Terraform Lifecycle Summary

```
terraform init      →  Download providers, initialize backend
terraform plan      →  Preview changes (dry run), and then optionally save to a file
terraform apply     →  Provision infrastructure on cloud
terraform destroy   →  Destroy all managed resources from terraform
```

The key concept is that Terraform maintains a **state file** (`terraform.tfstate`) that maps your `.tf` configuration to real-world resources. Every command compares desired state (config) vs. actual state (cloud) vs. known state (state file) to determine what actions to take.

---

## Quick Start

```bash
cp terraform.tfvars.example terraform.tfvars
```

Change the `project-id` in the `terraform.tfvars` to match your GCP Project ID.

```bash
cd Labs/Terraform_Labs/GCP/Lab1_Beginner
gcloud auth application-default login # authenticate
terraform init # download initial providers
terraform plan # check the changes
terraform apply # provision resources
# make changes to terraform file, add or remove any resource. Or make changes to a resource. 
terraform destroy # Once testing is complete, clean up to free up resources and save cost.

