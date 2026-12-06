resource "aws_instance" "example" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
  root_block_device {
    volume_size = 10
    volume_type = "gp2"
  }
  tags = local.tags
}
locals {
    manager = "alnoshy"
    team    = "devops"
    project = "terraform-training"
    cost    = "1000"
}
locals {
    tags = {
        Manager = local.manager
        Team    = local.team
        Project = local.project
        Cost    = local.cost
    }
}