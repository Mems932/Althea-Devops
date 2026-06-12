resource "azurerm_application_gateway" "appgw" {
  name                = "agw-altheasystems"
  resource_group_name = var.rg_name
  location            = var.location

  sku {
    name     = "WAF_v2"
    tier     = "WAF_v2"
    capacity = 2
  }

  probe {
    name                = "health-probe"
    protocol            = "Https"
    path                = "/"
    interval            = 5
    timeout             = 5
    unhealthy_threshold = 3
    host                = "corporate.altheasystems.com"
  }

  waf_configuration {
    enabled          = true
    firewall_mode    = "Prevention"
    rule_set_version = "3.2"
  }
}
