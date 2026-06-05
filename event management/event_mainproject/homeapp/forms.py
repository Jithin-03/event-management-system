from django import forms
from django.core.exceptions import ValidationError
from django.contrib.auth.password_validation import validate_password
from .models import tbl_login, tbl_user
import re

class RegistrationForm(forms.Form):
    email = forms.EmailField(
        max_length=255,
        widget=forms.EmailInput(attrs={
            'class': 'form-control',
            'placeholder': 'Enter your email'
        })
    )
    
    password = forms.CharField(
        max_length=255,
        widget=forms.PasswordInput(attrs={
            'class': 'form-control',
            'placeholder': 'Enter password'
        })
    )
    
    confirm_password = forms.CharField(
        max_length=255,
        widget=forms.PasswordInput(attrs={
            'class': 'form-control',
            'placeholder': 'Confirm password'
        })
    )
    
    fname = forms.CharField(
        max_length=100,
        widget=forms.TextInput(attrs={
            'class': 'form-control',
            'placeholder': 'First name'
        })
    )
    
    lname = forms.CharField(
        max_length=100,
        widget=forms.TextInput(attrs={
            'class': 'form-control',
            'placeholder': 'Last name'
        })
    )
    
    phno = forms.CharField(
        max_length=15,
        widget=forms.TextInput(attrs={
            'class': 'form-control',
            'placeholder': 'Phone number (10 digits)'
        })
    )
    
    
    
    def clean_email(self):
        email = self.cleaned_data.get('email')
        
        # Check if email already exists
        if tbl_login.objects.filter(email=email).exists():
            raise ValidationError('This email is already registered.')
        
        return email
    
    def clean_fname(self):
        fname = self.cleaned_data.get('fname')
        
        # Validate alphabet and whitespace only
        if not re.match(r'^[A-Za-z\s]+$', fname):
            raise ValidationError('First name can only contain letters and spaces.')
        
        # Remove extra spaces
        fname = ' '.join(fname.split())
        
        return fname
    
    def clean_lname(self):
        lname = self.cleaned_data.get('lname')
        
        # Validate alphabet and whitespace only
        if not re.match(r'^[A-Za-z\s]+$', lname):
            raise ValidationError('Last name can only contain letters and spaces.')
        
        # Remove extra spaces
        lname = ' '.join(lname.split())
        
        return lname
    
    def clean_phno(self):
        phno = self.cleaned_data.get('phno')
        
        # Remove any non-digit characters
        phno_digits = re.sub(r'\D', '', phno)
        
        # Check if exactly 10 digits
        if len(phno_digits) != 10:
            raise ValidationError('Phone number must be exactly 10 digits.')
        
        # Check if all digits are numeric (just in case)
        if not phno_digits.isdigit():
            raise ValidationError('Phone number must contain only digits.')
        
        return phno_digits
    
    def clean_password(self):
        password = self.cleaned_data.get('password')
        
        # Validate password using Django's built-in validators
        try:
            validate_password(password)
        except ValidationError as e:
            raise ValidationError(e.messages)
        
        return password
    
    def clean(self):
        cleaned_data = super().clean()
        password = cleaned_data.get('password')
        confirm_password = cleaned_data.get('confirm_password')
        
        # Check if passwords match
        if password and confirm_password and password != confirm_password:
            raise ValidationError({
                'confirm_password': 'Passwords do not match.'
            })
        
        return cleaned_data
    
    
class LoginForm(forms.Form):
    email = forms.EmailField(
        max_length=255,
        widget=forms.EmailInput(attrs={
            'class': 'form-control',
            'placeholder': 'Enter your email'
        })
    )
    
    password = forms.CharField(
        max_length=255,
        widget=forms.PasswordInput(attrs={
            'class': 'form-control',
            'placeholder': 'Enter your password'
        })
    )
    
    def clean(self):
        cleaned_data = super().clean()
        email = cleaned_data.get('email')
        password = cleaned_data.get('password')
        
        if email and password:
            try:
                # Check if user exists
                user_login = tbl_login.objects.get(email=email)
                
                # Verify password
                # if not user_login.check_password(password):
                #     raise ValidationError('Invalid email or password')
                
                # Store user object for later use in view
                cleaned_data['user_login'] = user_login
                
            except tbl_login.DoesNotExist:
                raise ValidationError('Invalid email or password')
        
        return cleaned_data