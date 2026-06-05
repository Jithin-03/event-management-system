from django.db import models


class tbl_login(models.Model):
    email = models.EmailField(max_length=255, unique=True)
    password = models.CharField(max_length=255)
    role = models.CharField(max_length=50)

    def __str__(self):
        return self.email
class tbl_user(models.Model):
    login = models.ForeignKey(
        'tbl_login',
        on_delete=models.CASCADE
    )
    fname = models.CharField(max_length=100)
    lname = models.CharField(max_length=100)
    phno = models.CharField(max_length=15)

    def __str__(self):
        return f"{self.fname} {self.lname}"
   