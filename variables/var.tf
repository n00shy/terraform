variable "instance_type" {
    type = string
    description = "The instance type for the EC2 instance"

    validation {
    condition     = startswith(var.instance_type, "t2")
    error_message = "The instance type must start with 't2'."
  }
}
variable "volume_config" {
    type = object({
        size = number
        type = string
    })
    description = "The size and type of the root block device volume"
    }
variable "region" {
    type = string
    description = "The AWS region to deploy the EC2 instance"
}