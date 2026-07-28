provider "aws" {
    region = var.aws_default_region
}

resource "aws_key_pair" "ben_keypair" {
      key_name = "ben_keypair"
        public_key = file("~/.ssh/ansible-key.pub")
}

resource "aws_instance" "ben_webserver" {
    subnet_id = var.default_public_subnet_id
    ami = var.default_ubuntu_ami
    instance_type = var.default_instance_type
    vpc_security_group_ids = [ var.default_vpc_id ]
}