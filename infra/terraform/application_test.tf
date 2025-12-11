resource "twc_floating_ip" "application-test-server-floating-ip" {
	availability_zone = "msk-1"
	ddos_guard = false
}

resource "twc_server" "application-test-server" {
	name = "Application test server"
	preset_id = 2447
	project_id = 1841003
	os_id = 99
	availability_zone = "msk-1"
	is_root_password_required = true
	ssh_keys_ids = [323247]
	floating_ip_id = twc_floating_ip.application-test-server-floating-ip.id
}
