terraform {
  backend "azurerm" {
    resource_group_name  = "project-rg"
    storage_account_name = "projectikram"                              # Can be passed via `-backend-config="storage_account_name=<storage account name>"` in the `init` command.
    container_name       = "projtfstate"                               # Can be passed via `-backend-config="container_name=<container name>"` in the `init` command.
    key                  = "prod.terraform.tfstate"                   # Can be passed via `-backend-config="key=<blob key name>"` in the `init` command.
  }
}
