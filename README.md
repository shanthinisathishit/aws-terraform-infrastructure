# AWS Terraform Infrastructure

Sample Terraform project demonstrating Infrastructure as Code on AWS: VPC, EC2, S3 and IAM modules with variables and outputs.

> Portfolio/sample code — not production infrastructure. Review, adapt and test in your own AWS account before use. No credentials are included; configure AWS credentials via environment variables / IAM roles, never in code.

## Architecture
```
Internet
   |
[ Internet Gateway ]
   |
[ VPC 10.0.0.0/16 ]
   |-- Public subnet  (10.0.1.0/24) -- EC2 instance (security group: SSH from allowed CIDR only)
   |-- Private subnet (10.0.2.0/24)
   |
[ S3 bucket ]  (versioning + server-side encryption, public access blocked)
[ IAM role ]   (EC2 instance profile, least-privilege S3 read policy example)
```

## Structure
```
.
├── main.tf            # root module wiring
├── variables.tf
├── outputs.tf
├── versions.tf
├── terraform.tfvars.example
└── modules/
    ├── vpc/
    ├── ec2/
    ├── s3/
    └── iam/
```

## Usage
```bash
cp terraform.tfvars.example terraform.tfvars   # edit values
export AWS_PROFILE=your-profile                # or use IAM role / SSO
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply   # creates billable AWS resources — destroy when done
terraform destroy
```

## Skills demonstrated
Terraform modules, variables/outputs, AWS VPC networking, EC2, S3 security defaults, IAM least privilege.
