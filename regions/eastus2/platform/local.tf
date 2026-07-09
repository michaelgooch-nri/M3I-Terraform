# M3I Platform Hub - EastUS2
# Azure Provider Versioning and Remote State Backend Configuration

locals {
  # Organization and naming conventions
  org           = "m3i"
  admin_domain  = "hub"
  env           = "prod"
  location_abbr = "eus2"  # East US 2 abbreviation
  
  # Resource Group Names
  rgs = {
    hub_vnet_rg   = { name = "${local.org}-${local.admin_domain}-${local.env}-${local.location_abbr}-rg-vnet" }
    hub_vm_rg     = { name = "${local.org}-${local.admin_domain}-${local.env}-${local.location_abbr}-rg-vm" }
    hub_kv_rg     = { name = "${local.org}-${local.admin_domain}-${local.env}-${local.location_abbr}-rg-kv" }
    hub_fw_rg     = { name = "${local.org}-${local.admin_domain}-${local.env}-${local.location_abbr}-rg-fw" }
    hub_laws_rg   = { name = "${local.org}-${local.admin_domain}-${local.env}-${local.location_abbr}-rg-laws" }
    hub_rsv_rg    = { name = "${local.org}-${local.admin_domain}-${local.env}-${local.location_abbr}-rg-rsv" }
  }

  # VNet Naming
  hub_vnet_name = "m3i-hub-prod-eus2-vnet-01"

  # Spoke VNet references (used for cross-subscription peering)
  spoke_prod_vnet_name      = "m3i-lz-prod-eus2-vnet-01"
  spoke_prod_vnet_rg        = "m3i-lz-prod-eus2-rg-vnet"
  spoke_nonprod_vnet_name   = "m3i-lz-nonprod-eus2-vnet-01"
  spoke_nonprod_vnet_rg     = "m3i-lz-nonprod-eus2-rg-vnet"
  spoke_prod_vnet_id        = "/subscriptions/${var.spoke_prod_subscription_id}/resourceGroups/${local.spoke_prod_vnet_rg}/providers/Microsoft.Network/virtualNetworks/${local.spoke_prod_vnet_name}"
  spoke_nonprod_vnet_id     = "/subscriptions/${var.spoke_nonprod_subscription_id}/resourceGroups/${local.spoke_nonprod_vnet_rg}/providers/Microsoft.Network/virtualNetworks/${local.spoke_nonprod_vnet_name}"
  other_region_hub_vnet_id  = "/subscriptions/${var.other_region_hub_subscription_id}/resourceGroups/${var.other_region_hub_resource_group}/providers/Microsoft.Network/virtualNetworks/${var.other_region_hub_vnet_name}"

  # Cato SD-WAN Routing
  hub_cato_private_ip_effective = var.hub_cato_private_ip != "" ? var.hub_cato_private_ip : cidrhost(var.subnets.cato_lan.address_prefixes[0], 6)

  # Firewall Naming
  hub_fw_name        = "${local.org}-${local.admin_domain}-${local.env}-fw-${local.location_abbr}"
  hub_fw_pip_name    = "${local.org}-${local.admin_domain}-${local.env}-pip-fw-${local.location_abbr}"
  hub_fw_policy_name = "${local.org}-${local.admin_domain}-${local.env}-fw-policy-${local.location_abbr}"

  # NAT Gateway Naming
  hub_natgw_name     = "${local.org}-${local.admin_domain}-${local.env}-natgw-${local.location_abbr}"
  hub_natgw_pip_name = "${local.org}-${local.admin_domain}-${local.env}-pip-natgw-${local.location_abbr}"

  # Log Analytics Workspace
  hub_laws_name = "${local.org}-${local.admin_domain}-${local.env}-laws-${local.location_abbr}"
  hub_dcr_name  = "${local.org}-${local.admin_domain}-${local.env}-dcr-windows-${local.location_abbr}"

  # Recovery Services Vault
  hub_rsv_name              = "${local.org}-${local.admin_domain}-${local.env}-rsv-${local.location_abbr}"
  hub_rsv_backup_policy_name = "${local.org}-${local.admin_domain}-${local.env}-rsv-bp-daily-${local.location_abbr}"

  # Tags applied only to resource groups
  rg_tags = {
    Application        = "TBD"
    Environment        = "PROD"
    Region             = "EUS2"
    Owner              = "TBD"
    CostCenter         = "TBD"
    ManagedBy          = "TBD"
    DataClassification = "TBD"
  }
}

