
from django.shortcuts import render, redirect
from django.contrib import messages
from .forms import RegistrationForm, LoginForm
from .models import tbl_login, tbl_user
# Create your views here.
def index(request):
    return render(request, 'index.html')


def register(request):
    if request.method == 'POST':
        form = RegistrationForm(request.POST)
        
        if form.is_valid():
            # Create login record
            login = tbl_login.objects.create(
                email=form.cleaned_data['email'],
                password=form.cleaned_data['password'],  # Note: In production, hash this!
                role='Client'
            )
            
            # Create user record
            
            user = tbl_user.objects.create(
                login=login,
                fname=form.cleaned_data['fname'],
                lname=form.cleaned_data['lname'],
                phno=form.cleaned_data['phno']
            )
            
            messages.success(request, 'Registration successful!')
            return redirect('login')  # Redirect to login page or home page
            
        # If form is invalid, it will be re-rendered with error messages
    
    else:
        form = RegistrationForm()
    
    return render(request, 'client_registration.html', {'form': form})



def login_view(request):
    if request.method == 'POST':
        form = LoginForm(request.POST)

        if form.is_valid():
            user_login = form.cleaned_data['user_login']

            # Common session for all roles
            request.session['login_id'] = user_login.id
            request.session['email'] = user_login.email
            request.session['role'] = user_login.role

            if user_login.role == 'Client':

                try:
                    user_profile = tbl_user.objects.get(login=user_login)

                    # Client specific session
                    request.session['customer_id'] = user_profile.id
                    request.session['fname'] = user_profile.fname
                    request.session['lname'] = user_profile.lname

                    messages.success(request, 'Welcome Client!')
                    return redirect('clientapp:dashboard')

                except tbl_user.DoesNotExist:
                    messages.error(request, "Client profile not found.")
                    return redirect('login')

            elif user_login.role == 'Admin':

                # Admin has no tbl_user
                messages.success(request, 'Welcome Admin!')
                return redirect('adminapp:admin_dashboard')

    else:
        form = LoginForm()

    return render(request, 'login.html', {'form': form})

def logout_view(request):
    # Clear the session
    request.session.flush()
    messages.success(request, 'You have been logged out successfully.')
    return redirect('login')
