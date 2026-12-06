# S3 Static Website Demo

## الهدف
تجربة إنشاء S3 bucket واستضافة موقع Static Website بسيط باستخدام Terraform.

## الملفات
- `s3.tf`: إعداد Terraform والـ providers، وإنشاء bucket وWebsite Configuration وPublic Access Block وBucket Policy ورفع ملفات الموقع.
- `index.html`: الصفحة الرئيسية للموقع.
- `fail.html`: صفحة الخطأ المستخدمة في إعداد Website Hosting.
- `.terraform.lock.hcl`: تثبيت إصدارات provider التي اختارها Terraform.

## تسلسل العمل
1. إنشاء S3 bucket باسم فريد.
2. ضبط إعدادات Static Website Hosting.
3. إعداد Public Access Block بما يتوافق مع تجربة الموقع العام.
4. إضافة Bucket Policy تسمح بقراءة كائنات الموقع.
5. رفع `index.html` و`fail.html` إلى bucket.

## أهم المفاهيم
- S3 bucket resources.
- Bucket policy وIAM policy JSON.
- Public access settings.
- S3 website endpoint.
- Terraform outputs و`filemd5()`.

## تنبيه
هذه التجربة تجعل محتوى الـ bucket قابلاً للقراءة العامة لغرض استضافة موقع ثابت. لا تضع فيها ملفات خاصة أو بيانات حساسة.

## أوامر مفيدة
```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
terraform destroy
```

> مجلد تعليمي؛ لا تستخدم إعدادات الوصول العام لتخزين بيانات خاصة.