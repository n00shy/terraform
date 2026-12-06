resource "aws_instance" "example" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = var.instance_type
  root_block_device {
    volume_size = var.volume_config.size
    volume_type = var.volume_config.type
  }
}