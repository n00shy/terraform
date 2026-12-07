locals {
    math = 3 * 4
    booley = true || false
    maybe = 1 != 1
}
output "operations" {
    value = {
    math = local.math
    booley = local.booley
    maybe = local.maybe
    }
}