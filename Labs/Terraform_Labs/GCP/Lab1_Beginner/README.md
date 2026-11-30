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


