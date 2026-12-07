# Terraform Input Variables Demo

## الهدف
التدرّب على تمرير الإعدادات إلى Terraform باستخدام Input Variables بدلاً من كتابة القيم مباشرة داخل الموارد.

## الملفات
- `providers.tf`: إصدار Terraform وAWS provider والمنطقة المأخوذة من variable.
- `ec2.tf`: تعريف EC2 مع استخدام `var.instance_type` وحقول `var.volume_config`.
- `var.tf`: تعريف المتغيرات وأنواعها ووصفها وشرط التحقق.
- `terraform.tfvars`: قيم المتغيرات المستخدمة محلياً في التجربة.

## أهم المفاهيم
- Input variables.
- Types: string, number, object.
- Variable validation باستخدام `startswith()`.
- Nested object attributes.
- فصل configuration عن القيم المدخلة.

## مثال على الاستخدام
```hcl
variable "volume_config" {
  type = object({
    size = number
    type = string
  })
}
```

تُقرأ القيم من `terraform.tfvars` تلقائياً عند تشغيل Terraform داخل هذا المجلد.

## تنبيه
لا ترفع قيم حقيقية أو أسراراً داخل `terraform.tfvars`. احتفظ بالقيم الحساسة محلياً، واستخدم ملف مثال مثل `terraform.tfvars.example` إذا احتجت توثيق شكل المتغيرات.

## أوامر مفيدة
```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform destroy
```

> مجلد تدريبي لفهم Input Variables والتحقق من القيم.