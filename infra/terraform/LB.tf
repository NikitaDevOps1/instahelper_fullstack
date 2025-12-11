resource "twc_floating_ip" "lb-floating-ip" {
	availability_zone = "msk-1"
	ddos_guard = false
}

resource "twc_lb" "lb-lb" {
	name = "LB"
	preset_id = 1115
	maxconn = 10000
	client_timeout = 20000
	connect_timeout = 20000
	server_timeout = 20000
	httprequest_timeout = 20000
	algo = "roundrobin"
	availability_zone = "msk-1"
	is_keepalive = false
	is_ssl = false
	is_sticky = false
	is_use_proxy = false
	project_id = 1841003
	ips = [twc_floating_ip.application-server-floating-ip.ip]
	floating_ip_id = twc_floating_ip.lb-floating-ip.id

	health_check {
		fall = 3
		inter = 10
		path = "/healthcheck_twc"
		port = 80
		proto = "tcp"
		rise = 2
		timeout = 5
	}
}

resource "twc_lb_rule" "lb-lb-rule" {
	lb_id = twc_lb.lb-lb.id
	balancer_proto = "http"
	balancer_port = 80
	server_proto = "http"
	server_port = 8080
}
