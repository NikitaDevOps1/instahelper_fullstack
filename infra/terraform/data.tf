data "twc_configurator" "configurator" {
    location    = "ru-1"
    preset_type = "premium"
}

data "twc_os" "os" {
    name        = "ubuntu"
    version     = "24.04"
}

locals {
    backup_time = timestamp()
}