# 🌐 Static Website Hosting on AWS S3 using Terraform

A production-ready Terraform project to deploy a **public static website on AWS S3** with
secure bucket configuration, public access policies, and automatic file uploads.

This project demonstrates **Infrastructure as Code (IaC)** best practices using Terraform.

---

## 🚀 Features

- ✅ AWS S3 static website hosting
- ✅ Globally unique bucket name using `random_id`
- ✅ Public read access using IAM bucket policy
- ✅ Ownership controls (AWS latest S3 standards)
- ✅ Static assets upload (`index.html`, `style.css`)
- ✅ Clean, professional Terraform structure
- ✅ Ready for CloudFront & custom domain integration

---

## 🛠️ Tech Stack

| Tool | Purpose |
|----|----|
| **Terraform** | Infrastructure as Code |
| **AWS S3** | Static Website Hosting |
| **IAM Policy** | Public Read Access |
| **HTML / CSS** | Website Content |

---

## 📂 Project Structure

.
├── main.tf
├── index.html
├── style.css
└── README.md

---

## ⚙️ Prerequisites

Before running this project, ensure you have:

- AWS Account
- AWS CLI configured  
  ```bash
  aws configure
Terraform installed
👉 https://developer.hashicorp.com/terraform/downloads
