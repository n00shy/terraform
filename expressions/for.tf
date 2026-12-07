locals {
    double_number = [
        for n in var.numbers : n * 2
    ]
    even_numbers = [
        for n in var.numbers : n if n % 2 == 0
    ]
    first_names = [
        for person in var.people : person.first_name
    ]
    full_names = [
        for person in var.people : "${person.first_name} ${person.last_name}"
    ]
}
output "for_loop_results" {
    value = {
        double_number = local.double_number
        even_numbers  = local.even_numbers
        first_names   = local.first_names
        full_names    = local.full_names
    }
}