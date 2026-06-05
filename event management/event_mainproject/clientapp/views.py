from django.shortcuts import render, redirect
from django.contrib import messages
from homeapp.models import tbl_login, tbl_user

from adminapp.models import (
    tbl_category,
    tbl_package,
    tbl_package_service,
    tbl_service
)

from homeapp.models import tbl_user

from .models import (
    tbl_feedback,
    tbl_booking,
    tbl_booking_selected_coustomization
)


# ================= DASHBOARD =================
def dashboard(request):
    # login check
    if 'customer_id' not in request.session:
        messages.error(request, "Login required")
        return redirect('login')
    return render(request, 'clientapp/dashboard.html')


# ================= SERVICE LIST =================
def service_list(request):
    # login check
    if 'customer_id' not in request.session:
        messages.error(request, "Login required")
        return redirect('login')

    service_data = tbl_service.objects.filter(status='active')

    return render(
        request,
        'clientapp/cilent_service.html',
        {'services': service_data}
    )


# ================= CATEGORY LIST =================
def category_list(request):
    # login check
    if 'customer_id' not in request.session:
        messages.error(request, "Login required")
        return redirect('login')

    categories = tbl_category.objects.filter(status='active')

    return render(
        request,
        'clientapp/category_list.html',
        {'categories': categories}
    )


# ================= PACKAGE LIST =================
# ================= PACKAGE LIST =================
def package_list(request, id):
    # login check
    if 'customer_id' not in request.session:
        messages.error(request, "Login required")
        return redirect('login')

    # category only for display
    category = tbl_category.objects.get(category_id=id)

    packages = tbl_package.objects.filter(status='active')

    package_data = []

    for pkg in packages:
        services = tbl_package_service.objects.filter(package=pkg)

        # Get full service details for each service in the package
        service_details = []
        for ps in services:
            service = ps.service
            service_details.append({
                'service': service,
                'package_service': ps  # This contains the relationship data if needed
            })

        package_data.append({
            'package': pkg,
            'services': service_details
        })

    context = {
        'category': category,
        'package_data': package_data
    }

    return render(
        request,
        'clientapp/package_list.html',
        context
    )
# ================= BOOK EVENT =================
def book_event(request):

    # login check
    if 'customer_id' not in request.session:
        messages.error(request, "Login required")
        return redirect('login')

    services = tbl_service.objects.filter(status='active')

    package = None
    category = None
    pre_selected_services = []

    # ========= GET DATA FROM URL =========
    package_id = request.GET.get('package')
    category_id = request.GET.get('category')

    if package_id:
        package = tbl_package.objects.get(package_id=package_id)

        # get package included services
        pkg_services = tbl_package_service.objects.filter(package=package)
        pre_selected_services = [ps.service for ps in pkg_services]

    if category_id:
        category = tbl_category.objects.get(category_id=category_id)

    # ================= POST =================
    if request.method == "POST":

        event_date = request.POST.get('event_date')

        # ✅ remove duplicate selections
        selected_services = list(set(request.POST.getlist('service')))

        category_id = request.POST.get('category')
        package_id = request.POST.get('package')

        user = tbl_user.objects.get(
            id=request.session['customer_id']
        )

        # assign category
        category = None
        if category_id:
            category = tbl_category.objects.get(category_id=category_id)

        # assign package
        package = None
        if package_id:
            package = tbl_package.objects.get(package_id=package_id)

        # ✅ FORCE PACKAGE SERVICES
        if package:
            pkg_services = tbl_package_service.objects.filter(package=package)

            for ps in pkg_services:
                if str(ps.service.id) not in selected_services:
                    selected_services.append(str(ps.service.id))

        if not selected_services:
            messages.error(request, "Please select services")
            return redirect('clientapp:book_event')

        # ✅ START TOTAL WITH PACKAGE PRICE
        total_amount = package.price if package else 0

        booking = tbl_booking.objects.create(
            user=user,
            category=category,
            package=package,
            event_date=event_date,
            total_amount=0
        )

        # save services + calculate total
        for sid in selected_services:

            service = tbl_service.objects.get(id=sid)

            total_amount += service.price

            tbl_booking_selected_coustomization.objects.create(
                booking=booking,
                service=service,
                service_price=service.price
            )

        booking.total_amount = total_amount
        booking.save()

        messages.success(request, "Booking Successful")
        return redirect('clientapp:dashboard')

    return render(
        request,
        'clientapp/book_event.html',
        {
            'services': services,
            'package': package,
            'category': category,
            'pre_selected_services': pre_selected_services
        }
    )


# ================= FEEDBACK =================
def add_feedback(request):

    if 'customer_id' not in request.session:
        messages.error(request, "Login required")
        return redirect('login')

    user = tbl_user.objects.get(
        id=request.session['customer_id']
    )

    bookings = tbl_booking.objects.filter(user=user)

    if request.method == "POST":

        booking_id = request.POST.get('booking_id')
        rating = request.POST.get('rating')
        review = request.POST.get('review')
        feedback_type = request.POST.get('type')

        booking_obj = None

        if booking_id:
            booking_obj = tbl_booking.objects.get(
                id=booking_id,
                user=user
            )

        tbl_feedback.objects.create(
            user=user,
            booking=booking_obj,
            rating=rating if rating else None,
            review=review,
            type=feedback_type
        )

        messages.success(request, "Thank you for your response!")
        return redirect('clientapp:add_feedback')

    return render(
        request,
        'clientapp/add_feedback.html',
        {'bookings': bookings}
    )

# ================= DIRECT BOOKING =================
def direct_book(request):

    if 'customer_id' not in request.session:
        messages.error(request, "Login required")
        return redirect('login')

    category_id = request.GET.get('category')
    package_id = request.GET.get('package')

    category = tbl_category.objects.get(category_id=category_id)
    package = tbl_package.objects.get(package_id=package_id)

    user = tbl_user.objects.get(
        id=request.session['customer_id']
    )

    # ✅ SAVE ONLY AFTER DATE SUBMIT
    if request.method == "POST":

        event_date = request.POST.get('event_date')

        booking = tbl_booking.objects.create(
            user=user,
            category=category,
            package=package,
            event_date=event_date,
            total_amount=package.price,
            is_custom_plan=False
        )

        messages.success(request, "Package Booked Successfully!")
        return redirect('clientapp:dashboard')

    return render(
        request,
        'clientapp/direct_booking_confirm.html',
        {
            'category': category,
            'package': package
        }
    )

from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from .models import tbl_booking, tbl_payment, tbl_chat, tbl_message
from homeapp.models import tbl_user

# My Bookings View
def my_bookings(request):
    if 'customer_id' not in request.session:
        messages.error(request, "Login required")
        return redirect('login')
    
    user = tbl_user.objects.get(id=request.session['customer_id'])
    bookings = tbl_booking.objects.filter(user=user).order_by('-booking_date')
    
    return render(request, 'clientapp/my_bookings.html', {'bookings': bookings})

# Pay Advance View
def pay_advance(request, booking_id):
    if 'customer_id' not in request.session:
        return redirect('login')
    
    booking = get_object_or_404(tbl_booking, id=booking_id, user__id=request.session['customer_id'])
    
    # Only allow payment if booking is approved and payment is pending
    if booking.status != 'approved' or booking.payment_status != 'pending':
        messages.error(request, "This booking is not eligible for advance payment.")
        return redirect('clientapp:my_bookings')
    
    if request.method == 'POST':
        # Create a payment record
        payment = tbl_payment.objects.create(
            booking=booking,
            amount=booking.advance_amount,
            mode_of_payment=request.POST.get('mode_of_payment', 'Online')
        )
        
        # Update booking payment status to 'paid'
        booking.payment_status = 'paid'
        booking.save()
        
        messages.success(request, "Advance payment submitted successfully!")
        return redirect('clientapp:my_bookings')
    
    return render(request, 'clientapp/pay_advance.html', {'booking': booking})

# Chat View
# clientapp/views.py - Add this chat view

# clientapp/views.py
# clientapp/views.py
def chat(request, booking_id):
    if 'customer_id' not in request.session:
        messages.error(request, "Login required")
        return redirect('login')
    
    user = tbl_user.objects.get(id=request.session['customer_id'])
    user_login = user.login  # Get the associated login record
    
    booking = get_object_or_404(tbl_booking, id=booking_id, user=user)
    
    # Get or create chat for this booking
    chat_obj, created = tbl_chat.objects.get_or_create(
        booking=booking,
        customer=user,
        defaults={'is_active': True}
    )
    
    # Mark admin messages as read when client views the chat
    admin_messages = tbl_message.objects.filter(
        chat=chat_obj,
        sender__role='admin',
        is_read=False
    )
    admin_messages.update(is_read=True)
    
    # Handle sending new messages
    if request.method == 'POST':
        content = request.POST.get('message')
        if content:
            # Create new message with client's login record
            tbl_message.objects.create(
                chat=chat_obj,
                sender=user_login,
                content=content
            )
            return redirect('clientapp:chat', booking_id=booking_id)
    
    # Get all messages ordered by timestamp
    chat_messages = tbl_message.objects.filter(chat=chat_obj).order_by('timestamp')
    
    return render(request, 'clientapp/chat.html', {
        'booking': booking,
        'chat': chat_obj,
        'chat_messages': chat_messages
    })

def booking_details(request, booking_id):
    if 'customer_id' not in request.session:
        messages.error(request, "Login required")
        return redirect('login')
    
    user = tbl_user.objects.get(id=request.session['customer_id'])
    booking = get_object_or_404(tbl_booking, id=booking_id, user=user)
    
    # Get selected services
    selected_services = tbl_booking_selected_coustomization.objects.filter(booking=booking)
    
    # Get package services if it's a package booking
    package_services = []
    if booking.package:
        package_services = tbl_package_service.objects.filter(package=booking.package)
    
    # Determine additional services (services that are selected but not in the package)
    additional_services = []
    package_service_ids = [ps.service.id for ps in package_services]
    
    for service in selected_services:
        if service.service.id not in package_service_ids:
            additional_services.append(service)
    
    context = {
        'booking': booking,
        'selected_services': selected_services,
        'package_services': package_services,
        'additional_services': additional_services,
    }
    
    return render(request, 'clientapp/booking_details.html', context)

# clientapp/views.py

# Add these views to the existing views.py file

# ================= PROFILE MANAGEMENT =================
def profile(request):
    if 'customer_id' not in request.session:
        messages.error(request, "Login required")
        return redirect('login')
    
    user = tbl_user.objects.get(id=request.session['customer_id'])
    login_info = user.login
    
    if request.method == "POST":
        # Update profile information
        user.fname = request.POST.get('fname')
        user.lname = request.POST.get('lname')
        user.phno = request.POST.get('phno')
        # login_info.email = request.POST.get('email')
        
        user.save()
        login_info.save()
        
        messages.success(request, "Profile updated successfully!")
        return redirect('clientapp:profile')
    
    return render(request, 'clientapp/profile.html', {
        'user': user,
        'login_info': login_info
    })

def change_password(request):
    if 'customer_id' not in request.session:
        messages.error(request, "Login required")
        return redirect('login')
    
    user = tbl_user.objects.get(id=request.session['customer_id'])
    login_info = user.login
    
    if request.method == "POST":
        current_password = request.POST.get('current_password')
        new_password = request.POST.get('new_password')
        confirm_password = request.POST.get('confirm_password')
        
        # Check if current password matches
        if login_info.password != current_password:
            messages.error(request, "Current password is incorrect")
            return redirect('clientapp:change_password')
        
        # Check if new passwords match
        if new_password != confirm_password:
            messages.error(request, "New passwords do not match")
            return redirect('clientapp:change_password')
        
        # Update password
        login_info.password = new_password
        login_info.save()
        
        messages.success(request, "Password changed successfully!")
        return redirect('clientapp:profile')
    
    return render(request, 'clientapp/change_password.html')