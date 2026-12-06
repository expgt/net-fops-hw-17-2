data "yandex_compute_image" "coi" {
  family = "container-optimized-image"
}

data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}

resource "yandex_compute_instance" "teamcity_server" {
  name        = "teamcity-server"
  hostname    = "teamcity-server"
  platform_id = "standard-v3"
  zone        = "ru-central1-d"

  resources {
    cores         = 4
    memory        = 4
    core_fraction = 20
  }

  scheduling_policy {
    preemptible = true
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.coi.id
      size     = 30
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.subnet.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.sg.id]
  }

  metadata = {
    user-data          = templatefile("./cloud-init.tftpl", {
    ubuntu_user          = var.ubuntu_user
    ssh_public_key       = var.ssh_public_key
    })
    docker-container-declaration = yamlencode({
      spec = {
        containers = [
          {
            name  = "teamcity-server"
            image = "jetbrains/teamcity-server"
          }
        ]
      }
    })
  }
}

resource "yandex_compute_instance" "teamcity_agent" {
  name        = "teamcity-agent"
  hostname    = "teamcity-agent"
  platform_id = "standard-v3"
  zone        = "ru-central1-d"

  resources {
    cores         = 2
    memory        = 4
    core_fraction = 20
  }

  scheduling_policy {
    preemptible = true
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.coi.id
      size     = 30
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.subnet.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.sg.id]
  }

  metadata = {
    user-data          = templatefile("./cloud-init.tftpl", {
    ubuntu_user          = var.ubuntu_user
    ssh_public_key       = var.ssh_public_key
    })
    docker-container-declaration = yamlencode({
      spec = {
        containers = [
          {
            name  = "teamcity-agent"
            image = "jetbrains/teamcity-agent"
            env = [
              {
                name  = "SERVER_URL"
                value = "http://${yandex_compute_instance.teamcity_server.network_interface[0].ip_address}:8111"
              }
            ]
          }
        ]
      }
    })
  }
}

resource "yandex_compute_instance" "nexus" {
  name        = "nexus"
  hostname    = "nexus"
  platform_id = "standard-v3"
  zone        = "ru-central1-d"

  resources {
    cores         = 2
    memory        = 4
    core_fraction = 20
  }

  scheduling_policy {
    preemptible = true
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 30
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.subnet.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.sg.id]
  }

  metadata = {
    user-data          = templatefile("./cloud-init.tftpl", {
    ubuntu_user          = var.ubuntu_user
    ssh_public_key       = var.ssh_public_key
    })
  }
}
