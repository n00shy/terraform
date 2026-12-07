# Terraform Core Practice

## الهدف
هذا المجلد يجمع تجارب متفرقة للتدرّب على Terraform وAWS، مثل VPC وS3 وProviders وBackend وRandom resources. كل مجلد فرعي configuration مستقل ويجب تشغيل أوامر Terraform من داخله.

## المحتويات
- `vpc.tf`: تجربة إنشاء VPC وPublic/Private Subnets وInternet Gateway وPublic Route Table.
- `provider/`: تجربة إعداد AWS provider بأكثر من alias والتعامل مع موارد S3.
- `terr/`: تجربة Random String وإنشاء S3 bucket واستخدام tags وoutputs.
- `tf/`: تجربة S3 bucket وRandom String مع إعداد S3 backend لحفظ Terraform state عن بُعد.

## مفاهيم للمراجعة
- Provider requirements وversion constraints.
- Provider aliases واختيار provider لمورد محدد.
- Terraform backend ومفهوم remote state.
- Random provider.
- VPC وSubnets وInternet Gateway وRoute Tables.
- Outputs وresource references.

## تذكير مهم عن Backend
تجربة `tf/` تشير إلى S3 bucket باسم `my-terraform-state-n00shy`. يجب أن يكون الـ bucket موجوداً ومجهزاً قبل تهيئة الـ backend. لا تشارك state files لأنها قد تحتوي قيماً حساسة.

## طريقة التشغيل
ادخل إلى مجلد التجربة المقصود أولاً، ثم شغّل:
```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

نفّذ `terraform apply` أو `terraform destroy` فقط بعد مراجعة الخطة والموارد المستهدفة.

> هذه أمثلة دراسة منفصلة وليست مشروعاً موحداً أو إعداداً Production-ready.