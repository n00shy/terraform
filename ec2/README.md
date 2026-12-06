# EC2 + VPC Demo

## الهدف
تجربة إنشاء EC2 داخل VPC مخصصة باستخدام Terraform، مع ربطها بشبكة فرعية عامة وتثبيت Nginx تلقائياً عبر `user_data`.

## الملفات
- `ec2.tf`: تعريف VPC وPublic Subnet وInternet Gateway وRoute Table وربط الـ subnet بالـ route table.
- `ec.tf`: تعريف EC2 وSecurity Group وإعدادات الـ root volume وNginx.

## أهم المفاهيم
- Terraform resources and references.
- VPC, subnet, Internet Gateway, route table association.
- Security Groups وIngress/Egress rules.
- EC2 user_data وLinux package installation.
- Lifecycle meta-argument: `create_before_destroy`.

## ملاحظات للمراجعة
- الـ SSH rule مفتوح حالياً على `0.0.0.0/0` كتجربة؛ لا تستخدم هذا الإعداد في بيئة حقيقية.
- راجع صلاحية AMI ID حسب المنطقة قبل التشغيل.
- راجع موارد AWS الموجودة والتكلفة قبل تنفيذ `terraform apply`.

## أوامر مفيدة
```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform destroy
```

> مجلد تدريبي للتعلّم والتجربة، وليس إعداداً إنتاجياً.