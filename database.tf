resource "yandex_mdb_postgresql_cluster" "pg_cluster" {
  name        = "web-pg-cluster"
  environment = "PRODUCTION"
  network_id  = yandex_vpc_network.main.id
  folder_id   = var.yc_folder_id

  config {
    version = "15"
    resources {
      resource_preset_id = "s2.micro"
      disk_size          = 10
      disk_type_id       = "network-ssd"
    }
  }

  host {
    zone      = var.yc_zone
    subnet_id = yandex_vpc_subnet.main.id
  }
}

resource "yandex_mdb_postgresql_user" "db_user" {
  name       = var.db_user
  cluster_id = yandex_mdb_postgresql_cluster.pg_cluster.id
  password   = var.db_password
  conn_limit = 50
}

resource "yandex_mdb_postgresql_database" "db" {
  name       = var.db_name
  cluster_id = yandex_mdb_postgresql_cluster.pg_cluster.id
  owner      = yandex_mdb_postgresql_user.db_user.name
}
