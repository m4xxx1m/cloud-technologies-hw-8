resource "yandex_vpc_network" "main" {
  name = local.network_name
}

resource "yandex_vpc_subnet" "main" {
  name           = local.subnet_name
  zone           = var.yc_zone
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = ["10.0.1.0/24"]
}
