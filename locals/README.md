# Terraform Locals Demo

## الهدف
التدرّب على تعريف القيم المحلية باستخدام `locals` وإعادة استخدامها في أكثر من Resource، خصوصاً في إعداد Tags موحّدة.

## الملفات
- `providers.tf`: إصدار Terraform والـ AWS وRandom providers وإعداد AWS region.
- `ec2.tf`: EC2 تستخدم مجموعة Tags معرفة داخل locals.
- `s3.tf`: إنشاء Random ID واستخدامه لجعل اسم S3 bucket فريداً.

## أهم المفاهيم
- Local values.
- Object values وتجميع Tags.
- إعادة استخدام القيم مثل Manager وTeam وProject وCost.
- Interpolation ومراجع الموارد.
- Random provider.

## تذكير
القيمة المحلية تُعرّف داخل كتلة `locals` وتُستخدم بصيغة `local.<name>`. وهي مناسبة للقيم المحسوبة أو المشتركة داخل نفس configuration.

## أوامر مفيدة
```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform destroy
```

> مجلد تدريبي مستقل؛ راجع الـ AMI والـ region والتكلفة قبل التطبيق.