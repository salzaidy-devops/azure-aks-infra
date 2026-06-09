

resource "azurerm_resource_group" "rg" {
  name     = "${local.context.project}-${local.context.environment}-ResourceGroup"
  location = var.location

  // Apply tags to the resource group using the variable
  #   tags = var.resource_tags
  // Or you can set tags directly here using local values
  #   tags = local.context
  tags = local.resource_tags

  #   tags = {
  #     Environment = local.context.environment
  #     Team = local.context.owner
  #   }
}


# Create a virtual network
resource "azurerm_virtual_network" "vnet" {
  name                = "${local.context.project}-${local.context.environment}-Vnet"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  address_space       = var.vnet_address_space

  tags = local.resource_tags

}


resource "azurerm_subnet" "aks_subnet" {
  name                 = "${local.context.project}-${local.context.environment}-AKS-Subnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = var.aks_subnet_prefixes

}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "${local.context.project}-${local.context.environment}-AKS"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "${local.context.project}-${local.context.environment}-aks"

  #   sku_tier = "Free"

  default_node_pool {
    name           = "default"
    node_count     = var.aks_node_count
    vm_size        = var.aks_vm_size
    vnet_subnet_id = azurerm_subnet.aks_subnet.id

    max_pods = 30
  }

  network_profile {
    network_plugin = "azure"
    # network_plugin_mode = "overlay"

    # pod_cidr       = "10.244.0.0/16"
    service_cidr   = "172.16.0.0/16"
    dns_service_ip = "172.16.0.10"

    outbound_type = "loadBalancer"
  }



  identity {
    type = "SystemAssigned"
  }

  tags = local.resource_tags
}