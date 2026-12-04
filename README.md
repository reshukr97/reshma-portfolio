## Project Overview

Designed and deployed a personal portfolio website on AWS S3 using Terraform, implementing a CI/CD workflow with GitHub Actions and Jenkins.
The project demonstrates Infrastructure as Code (IaC), cloud hosting, automated build validation, and continuous deployment. Website changes pushed to GitHub are automatically detected by Jenkins and deployed to the live S3-hosted website.

## Tech Stack
- Frontend: HTML, CSS, JavaScript
- Cloud Platform: AWS S3
- Infrastructure as Code: Terraform
- Version Control: Git & GitHub
- CI: GitHub Actions
- CD: Jenkins
- Compute: AWS EC2 (Jenkins Server)
- Access Management: AWS IAM Roles and Policies
  
## Architecture & Workflow
1. Created AWS S3 infrastructure using Terraform.
2. Configured S3 static website hosting.
3. Stored application source code in GitHub.
4. Implemented GitHub Actions for automated code validation.
5. Provisioned an EC2 instance and installed Jenkins.
6. Configured an IAM role to allow Jenkins to upload website files to S3 securely.
7. Configured Jenkins Pipeline with GitHub polling to detect new commits.
8. Automated deployment of website files to the S3 bucket.
9. Verified updates through the live portfolio website.

## Key DevOps Practices
- Infrastructure provisioning using Terraform.
- CI/CD pipeline implementation.
- Automated deployment to AWS S3.
- IAM role-based access instead of hardcoded AWS credentials.
- Git version control and repository management.
- Terraform state and generated files excluded from Git tracking.

## Deployment
The portfolio is hosted using AWS S3 static website hosting.

## Project Outcome

Successfully implemented an end-to-end deployment workflow connecting GitHub, GitHub Actions, Jenkins, and AWS S3, reducing manual deployment effort and enabling automated website updates after code changes.


## System Architecture

The following diagram illustrates the end-to-end CI/CD workflow, from code development and GitHub integration to automated deployment on AWS S3.

## System Architecture

```mermaid
flowchart TD
    A["Developer - VS Code"] --> B["Git Push"]
    B --> C["GitHub Repository"]

    C --> D["GitHub Actions - CI"]
    C --> E["Jenkins - Poll SCM"]

    E --> F["Checkout Code"]
    F --> G["AWS CLI Deployment"]
    G --> H["AWS S3 Bucket"]

    I["Terraform"] --> J["AWS EC2 - Jenkins"]
    I --> H
    K["IAM Role"] --> J
    J --> G

    H --> L["Live Portfolio Website"]
```


