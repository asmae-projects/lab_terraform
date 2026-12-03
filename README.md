# Lab Terraform — Infrastructure AWS sur LocalStack

Mini-projet d'Infrastructure as Code (IaC) déployant une architecture réseau AWS complète en local via **Terraform** et **LocalStack**.

## Architecture déployée
- **1 VPC** (`10.0.0.0/16`)
- **3 sous-réseaux** (`public`, `private`, `db`) gérés dynamiquement via `for_each`
- **1 bucket S3**

## Commandes utilisées
```bash
docker run -d --name localstack -p 4566:4566 localstack/localstack:4.14
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform destroy
```
