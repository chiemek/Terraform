# Terraform EC2 Example

Minimal Terraform configuration to create an EC2 instance with an SSH key and a security group.

## Files
- [main.tf](main.tf) — main resources and data sources (e.g. [`data.aws_ami.amazon_linux`](main.tf), [`aws_instance.web`](main.tf), [`aws_key_pair.deployer`](main.tf), [`aws_security_group.ssh`](main.tf))
- [provider.tf](provider.tf) — AWS provider configuration (uses [`var.aws_region`](variables.tf))
- [variables.tf](variables.tf) — input variables (see [`var.aws_region`](variables.tf), [`var.instance_type`](variables.tf), [`var.ssh_cidr`](variables.tf), [`var.public_key_path`](variables.tf), [`var.key_name`](variables.tf), [`var.name`](variables.tf))
- [outputs.tf](outputs.tf) — exported values (see [`output "instance_id"`](outputs.tf), [`output "public_ip"`](outputs.tf))

## Prerequisites
- Terraform >= 1.0.0
- AWS CLI configured or environment variables set (AWS_ACCESS_KEY_ID / AWS_SECRET_ACCESS_KEY)
- A public SSH key file reachable by the path in [`var.public_key_path`](variables.tf) (default `~/.ssh/id_rsa.pub`)

## Quick usage
```bash
terraform init
terraform plan -out=tfplan
terraform apply tfplan
# or directly
terraform apply
```

## Override variables
- Use `-var`:
  ```bash
  terraform apply -var="aws_region=us-west-2" -var="instance_type=t3.small"
  ```
- Or create a `terraform.tfvars` with values for [`var.*`](variables.tf).

## Outputs
- After apply, view outputs:
  ```bash
  terraform output instance_id   # from [outputs.tf](outputs.tf)
  terraform output public_ip     # from [outputs.tf](outputs.tf)
  ```

## Cleanup
- Destroy created resources:
  ```bash
  terraform destroy
  ```

## Security note
- The default [`var.ssh_cidr`](variables.tf) is `0.0.0.0/0`. Restrict this to your IP (e.g., `203.0.113.5/32`) for production.

## References
- main resources: [`aws_instance.web`](main.tf)
- AMI lookup: [`data.aws_ami.amazon_linux`](main.tf)
- Provider config: [provider.tf](provider.tf)
- Variable definitions: [variables.tf](variables.tf)
- Outputs: [outputs.tf](outputs.tf)