from django.db import models
from homeapp.models import tbl_user
from adminapp.models import tbl_service
from decimal import Decimal


# ---------------- BOOKING ----------------
class tbl_booking(models.Model):

    STATUS_CHOICES = (
        ('pending', 'Pending'),
        ('approved', 'Approved'),
        ('rejected', 'Rejected'),
    )

    user = models.ForeignKey(tbl_user, on_delete=models.CASCADE)

    category = models.ForeignKey(
        'adminapp.tbl_category',
        on_delete=models.SET_NULL,
        null=True,
        blank=True
    )

    package = models.ForeignKey(
        'adminapp.tbl_package',
        on_delete=models.SET_NULL,
        null=True,
        blank=True
    )

    booking_date = models.DateTimeField(auto_now_add=True)
    event_date = models.DateField()

    total_amount = models.DecimalField(max_digits=10, decimal_places=2)

    status = models.CharField(
        max_length=20,
        choices=STATUS_CHOICES,
        default='pending'
    )

    advance_amount = models.DecimalField(
        max_digits=10,
        decimal_places=2,
        null=True,
        blank=True
    )
    is_custom_plan = models.BooleanField(default=True)
    payment = models.OneToOneField(
        'tbl_payment',
        on_delete=models.SET_NULL,
        null=True,
        blank=True
    )

    payment_status = models.CharField(
        max_length=20,
        choices=(
            ('pending', 'Pending'),
            ('paid', 'Paid'),
            ('verified', 'Verified'),
        ),
        default='pending'
    )

    def save(self, *args, **kwargs):
        if self.status == "approved":
            self.advance_amount = self.total_amount * Decimal('0.10')
        super().save(*args, **kwargs)


# ---------------- CUSTOMIZATION ----------------
class tbl_booking_selected_coustomization(models.Model):
    booking = models.ForeignKey(tbl_booking, on_delete=models.CASCADE)
    service = models.ForeignKey(tbl_service, on_delete=models.CASCADE)
    service_price = models.DecimalField(max_digits=10, decimal_places=2)

    def __str__(self):
        return str(self.booking)


# ---------------- PAYMENT ----------------
class tbl_payment(models.Model):

    PAYMENT_STATUS_CHOICES = (
        ('pending', 'Pending'),
        ('paid', 'Paid'),
        ('verified', 'Verified'),
    )

    booking = models.ForeignKey(tbl_booking, on_delete=models.CASCADE)
    amount = models.DecimalField(max_digits=10, decimal_places=2)
    date = models.DateTimeField(auto_now_add=True)
    mode_of_payment = models.CharField(max_length=50)

    status = models.CharField(
        max_length=20,
        choices=PAYMENT_STATUS_CHOICES,
        default='pending'
    )

    def __str__(self):
        return f"Payment {self.id}"


# ---------------- CHAT ----------------
class tbl_chat(models.Model):
    booking = models.ForeignKey(tbl_booking, on_delete=models.CASCADE)
    customer = models.ForeignKey(tbl_user, on_delete=models.CASCADE)
    admin = models.ForeignKey(
        'homeapp.tbl_login',
        on_delete=models.CASCADE,
        null=True,
        blank=True
    )
    created_at = models.DateTimeField(auto_now_add=True)
    is_active = models.BooleanField(default=True)


from django.db import models
from homeapp.models import tbl_login, tbl_user

class tbl_message(models.Model):
    chat = models.ForeignKey(tbl_chat, on_delete=models.CASCADE)
    sender = models.ForeignKey(tbl_login, on_delete=models.CASCADE)  # Changed to tbl_login
    content = models.TextField()
    timestamp = models.DateTimeField(auto_now_add=True)
    is_read = models.BooleanField(default=False)
    
    def __str__(self):
        return f"Message {self.message_id} in Chat {self.chat.chat_id}"


# ---------------- FEEDBACK ----------------
class tbl_feedback(models.Model):

    TYPE_CHOICES = (
        ('feedback', 'Feedback'),
        ('complaint', 'Complaint'),
    )

    user = models.ForeignKey(tbl_user, on_delete=models.CASCADE)
    booking = models.ForeignKey(
        tbl_booking,
        on_delete=models.CASCADE,
        null=True,
        blank=True
    )

    rating = models.IntegerField(null=True, blank=True)
    review = models.TextField()

    type = models.CharField(max_length=20, choices=TYPE_CHOICES)
    created_at = models.DateTimeField(auto_now_add=True)