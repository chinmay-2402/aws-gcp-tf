🌐 Multi-Cloud Private Connectivity (GCP ↔ AWS)
Terraform Infrastructure as Code
📌 Overview

This repository provisions a secure, private, multi-cloud architecture that allows a GCP Cloud Run application to access AWS managed AI services (Bedrock and Transcribe) without using the public internet.

The entire infrastructure is defined using Terraform, following best practices for:

Security

Modularity

Environment isolation

Scalability

🎯 Use Case

Application: AI Search service (Python)

Runtime: GCP Cloud Run

AWS Services:

Bedrock (LLM inference)

Transcribe (audio → text)

Data sensitivity: PII

Requirement: End-to-end private connectivity

🏗️ Architecture Summary
High-level Design
Cloud Run (GCP)
 → Serverless VPC Connector
 → GCP VPC
 → HA VPN (BGP)
 → AWS VPC
 → Interface VPC Endpoints (PrivateLink)
 → Bedrock / Transcribe

Key Design Decisions

HA VPN + BGP for redundancy and dynamic routing

AWS PrivateLink to avoid public AWS endpoints

No Internet Gateways

No NAT Gateways

Private DNS only

🔐 Security Guarantees
Area	Status
Public ingress	❌ Disabled
Public egress	❌ Disabled
Encryption	✅ IPsec VPN
Routing	✅ BGP (dynamic)
AWS services	✅ PrivateLink
PII compliant	✅ Yes
📁 Repository Structure
infra/
├── modules/
│   ├── gcp-network        # GCP VPC & subnet
│   ├── gcp-ha-vpn         # HA VPN + Cloud Router + BGP
│   ├── gcp-cloudrun       # Cloud Run (private egress)
│   ├── aws-network        # AWS VPC & private subnets
│   ├── aws-vpn            # VGW + VPN + BGP
│   └── aws-privatelink    # Bedrock & Transcribe endpoints
│
└── envs/
    ├── dev                # Development environment
    ├── qa                 # QA environment
    └── prod               # Production environment

🧱 Module Responsibilities
🟦 GCP Modules
gcp-network

Creates custom VPC

Private subnet only

Internal firewall rules

Private Google Access

gcp-ha-vpn

HA VPN gateway

Cloud Router

BGP sessions

Active-active tunnels

gcp-cloudrun

Cloud Run v2 service

Serverless VPC Access connector

ALL_TRAFFIC egress enforced

Internal-only ingress

🟧 AWS Modules
aws-network

VPC

Private subnets

Route tables

VPN route propagation

aws-vpn

Virtual Private Gateway (VGW)

Customer Gateways (GCP)

BGP-enabled VPN connections

aws-privatelink

Interface VPC endpoints:

Bedrock

Transcribe

Private DNS enabled

Restricted security groups

🌱 Environment Design (envs/)

Each environment (dev, qa, prod) contains:

providers.tf → cloud providers

variables.tf → inputs

terraform.tfvars → env-specific values

main.tf → module wiring only

No infrastructure logic exists at the environment layer.

🔑 Prerequisites
Tools

Terraform >= 1.5

AWS CLI

Google Cloud SDK

Authentication
AWS
aws configure
aws sts get-caller-identity

GCP
gcloud auth login
gcloud auth application-default login
gcloud config set project <PROJECT_ID>

Required GCP APIs
gcloud services enable \
  compute.googleapis.com \
  run.googleapis.com \
  vpcaccess.googleapis.com

🚀 Deployment Instructions (Dev)
cd envs/dev
terraform init

First-time apply (important)
terraform apply -target=module.gcp_network
terraform apply -target=module.aws_network
terraform apply -target=module.aws_vpn
terraform apply

Subsequent applies
terraform apply

🧪 Validation Checklist

After deployment:

✅ VPN tunnels are UP

✅ BGP routes exchanged

✅ AWS Bedrock resolves to private IP

✅ Cloud Run cannot access public internet

✅ Tunnel failover works

Example check:

nslookup bedrock.<region>.amazonaws.com

🔄 Scaling to QA / Prod

Copy envs/dev → envs/qa

Update CIDRs, regions, project IDs

Apply independently

Each environment is fully isolated.

🔮 Future Enhancements

Replace VPN with Interconnect / Direct Connect

Migrate VGW → Transit Gateway

Add centralized logging

Add Terraform policy checks

Introduce Workload Identity

👥 Intended Audience

Cloud / Platform engineers

Security reviewers

Architects

On-call engineers

New team members