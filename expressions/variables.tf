variable "numbers" {
    type = list(string)
}
variable "people" {
    type = list(object({
        first_name = string
        last_name  = string
    }))
}