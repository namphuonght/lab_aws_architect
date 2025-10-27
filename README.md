### 1. Prerequisites

- Terraform >= 1.0
- AWS CLI configured with credentials
- SSH key pair (for EC2 access)

### 2. Configure AWS Credentials

```bash
mkdir -p ~/.aws

cat > ~/.aws/credentials <<EOF
[default]
aws_access_key_id = YOUR_ACCESS_KEY
aws_secret_access_key = YOUR_SECRET_KEY
EOF

cat > ~/.aws/config <<EOF
[default]
region = us-east-1
EOF
```

### 3. Create SSH Key

```bash
ssh-keygen -t rsa -b 2048 -f ~/.ssh/lab
```


### 4. Run Terraform

```bash
# Initialize Terraform
terraform init

# View execution plan
terraform plan

# Apply infrastructure changes
terraform apply

# Confirm with: yes
```

### 5. View Outputs

```bash
# View all outputs
terraform output

# Specific outputs
terraform output lab1_alb_url
terraform output lab1_website_url
terraform output lab1_instance_public_ip_1
```

### 6. Destroy Infrastructure

```bash
# Destroy all resources
terraform destroy

# Confirm with: yes
```
