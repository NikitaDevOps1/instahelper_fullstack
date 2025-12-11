resource "twc_floating_ip" "elk-floating-ip" {
	availability_zone = "msk-1"
}

resource "twc_server" "elk" {
	name = "ELK"
	project_id = 1841003
	os_id = 99
	availability_zone = "msk-1"
	is_root_password_required = true
	ssh_keys_ids = [323247]
	floating_ip_id = twc_floating_ip.elk-floating-ip.id

	configuration {
		configurator_id = 31
		disk = 25600
		cpu = 2
		ram = 6144
		gpu = 0
	}

	local_network {
	}
}