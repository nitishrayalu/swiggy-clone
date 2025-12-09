# Swiggy Clone: AWS Native DevSecOps (ECS + Blue/Green)

This project demonstrates a production-grade **DevSecOps Reference Architecture** for deploying a **Cloud-Native Web Application (Swiggy Clone)** on **AWS ECS (Fargate)** using a fully automated **AWS CodePipeline**.

## 🚀 Architecture Highlights

*   **Application**: React.js Frontend (Containerized).
*   **Compute**: AWS ECS (Elastic Container Service) with Fargate (Serverless).
*   **CI/CD Pipeline**: AWS CodePipeline (End-To-End automation).
    *   **Source**: GitHub.
    *   **Build**: AWS CodeBuild (Docker Image creation + Trivy Security Scan).
    *   **Deploy**: AWS CodeDeploy (Blue/Green Deployment Strategy).
*   **Database**: N/A (Frontend Only).
*   **Security**: IAM Roles, **Amazon ECR Image Scanning (Scan-on-Push)**, and Trivy.
*   **Observability**: **CloudWatch Dashboard**, **Alarms (High CPU/Mem)**, & Logs.

## 🛠️ Tech Stack

| Component | Technology |
| :--- | :--- |
| **Frontend** | React.js |
| **Backend** | N/A (Frontend Only) |
| **Containerization** | Docker |
| **Orchestration** | AWS ECS (Fargate) |
| **CI/CD** | AWS CodePipeline, CodeBuild, CodeDeploy |
| **Registry** | **Amazon ECR** (Native) |
| **Security** | Trivy, ECR Scanning |

## ⚙️ Pipeline Workflow

1.  **Source Stage**: Code commit to GitHub triggers the pipeline.
2.  **Build Stage (CodeBuild)**:
    *   Installs dependencies.
    *   Runs Unit Tests.
    *   **Security Scan**: Scans files using Trivy for vulnerabilities.
    *   Builds Docker Image.
    *   Pushes Image to Container Registry.
    *   Generates `appspec.yaml` artifact.
3.  **Deploy Stage (CodeDeploy)**:
    *   Provisions new ECS Tasks (Green environment).
    *   Routes test traffic to Green tasks.
    *   **Blue/Green Switch**: Swaps Target Group traffic from Blue to Green after health checks pass.
    *   Terminates old Blue tasks.

## 📝 Configuration

### Buildspec (`buildspec.yaml`)
The build process handles dependency installation, security scanning (Trivy), ECR authentication, and Docker image building.
*   **ECR Config**: Uses `aws ecr get-login-password` for native authentication (No hardcoded credentials).

### AppSpec (`appspec.yaml`)
Defines the ECS Service and Task Definition to be updated during deployment.
*   **Task Definition**: placeholders are updated dynamically during the build.
*   **Load Balancer**: Configured to swap Target Groups for zero-downtime deployment.

## 🏃‍♂️ How to Run

1.  **Clone Repository**:
    ```bash
    git clone https://github.com/nitishrayalu/swiggy-clone.git
    cd swiggy-clone
    ```
2.  **AWS Setup**:
    *   Create an ECS Cluster & Service (Fargate).
    *   Create an Application Load Balancer (ALB) with two Target Groups (Blue & Green).
    *   Create a CodeDeploy Application & Deployment Group (Blue/Green).
3.  **Pipeline Setup**:
    *   Create a new Pipeline in AWS CodePipeline.
    *   Connect your GitHub repository.
    *   Select `buildspec.yaml` for Build.
    *   Select ECS (Blue/Green) for Deploy.

### 🚀 Provision with Terraform (One-Click Setup)

We have automated the **entire** infrastructure (VPC, ECS, ALB, ECR, Pipeline).

**Prerequisites:**
*   AWS CLI installed & configured (`aws configure`).
*   Terraform installed (`v1.0+`).
*   GitHub Personal Access Token (Repo scope).

**Steps:**
1.  **Initialize**:
    ```bash
    cd terraform
    terraform init
    ```
2.  **Apply** (Pass your GitHub details):
    ```bash
    terraform apply \
      -var="github_repo_owner=nitishrayalu" \
      -var="github_repo_name=swiggy-clone" \
      -var="github_token=YOUR_GITHUB_TOKEN"
    ```
3.  **Done!**
    *   Terraform will output the **ALB URL** (Visit this to see the app).
    *   The **Pipeline** will auto-trigger and push your code to ECS.
```
