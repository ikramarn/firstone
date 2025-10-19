terraform {
	required_providers {
		azurerm = {
			source  = "hashicorp/azurerm"
			version = ">= 3.0.0"
		}
		tls = {
			source  = "hashicorp/tls"
			version = ">= 4.0.0"
		}
	}
}

provider "azurerm" {
	features {}
	# Optional: you can set the subscription_id here or in terraform.tfvars
	# Example in terraform.tfvars:
	# subscription_id = "00000000-0000-0000-0000-000000000000"
	subscription_id = var.subscription_id != "" ? var.subscription_id : null
}

# Note: No backend is configured. Add an appropriate backend stanza if you want remote state storage.
