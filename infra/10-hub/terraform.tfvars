hub_address_space = ["10.0.0.0/16"]

hub_subnets = {
  AzureFirewallSubnet = {
    address_prefixes = ["10.0.0.0/26"]
  }
  AzureFirewallManagementSubnet = {
    address_prefixes = ["10.0.0.64/26"]
  }
}
