environment         = "dev"
spoke_address_space = ["10.1.0.0/16"]

spoke_subnets = {
  snet-appgw = {
    address_prefixes = ["10.1.0.0/24"]
  }
  snet-data = {
    address_prefixes = ["10.1.1.0/24"]
  }
  snet-aks = {
    address_prefixes = ["10.1.4.0/22"]
  }
}
