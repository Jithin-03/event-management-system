from django.db import models

class tbl_service(models.Model):
    name = models.CharField(max_length=150)
    description = models.TextField()
    price = models.DecimalField(max_digits=10, decimal_places=2)
    image = models.ImageField(upload_to='services/', null=True, blank=True)
    status = models.CharField(
        max_length=20,
        choices=(
            ('active', 'Active'),
            ('inactive', 'Inactive'),
        ),
        default='active'
    )

    def __str__(self):
        return self.name
    
class tbl_category(models.Model):
    category_id = models.AutoField(primary_key=True)
    name = models.CharField(max_length=150)
    description = models.TextField()
    status = models.CharField(
        max_length=20,
        choices=(('active', 'Active'), ('inactive', 'Inactive')),
        default='active'
    )
    image = models.ImageField(upload_to='category_images/', null=True, blank=True)  # <--- add this

    def __str__(self):
        return self.name


class tbl_package(models.Model):
    package_id = models.AutoField(primary_key=True)
    name = models.CharField(max_length=150)
    description = models.TextField()
    image = models.ImageField(upload_to='packages/', null=True, blank=True)
    price = models.DecimalField(max_digits=10, decimal_places=2)
    status = models.CharField(
        max_length=20,
        choices=(
            ('active', 'Active'),
            ('inactive', 'Inactive'),
        ),
        default='active'
    )

    def __str__(self):
        return self.name


class tbl_package_service(models.Model):
    pkg_service_id = models.AutoField(primary_key=True)
    package = models.ForeignKey(
        'tbl_package',
        on_delete=models.CASCADE
    )
    service = models.ForeignKey(
        'tbl_service',
        on_delete=models.CASCADE
    )

    def __str__(self):
        return f"{self.package} - {self.service}"

