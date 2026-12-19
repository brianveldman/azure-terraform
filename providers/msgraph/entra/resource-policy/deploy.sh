#Initializing the Terraform configuration
terraform init -upgrade

#Planning out main.tfplan
terraform plan -out main.tfplan

#Apply our configuration
terraform apply main.tfplan
