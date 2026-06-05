import json

from django.shortcuts import render, redirect, get_object_or_404
from .models import tbl_service
from .models import tbl_package
from .models import tbl_category
from .models import tbl_package_service, tbl_package, tbl_service
from django.contrib import messages
# Add these missing imports to the top with others
from django.http import JsonResponse
from decimal import Decimal  # You already have this
from clientapp.models import tbl_chat, tbl_message  # Add these if not already imported

import json
from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from django.db.models import Sum, Count
from django.db.models.functions import TruncMonth
from django.utils import timezone
from datetime import timedelta
from decimal import Decimal

# Import all required models
from .models import tbl_service, tbl_package, tbl_category, tbl_package_service
from homeapp.models import tbl_login, tbl_user
from clientapp.models import tbl_booking, tbl_feedback, tbl_payment, tbl_booking_selected_coustomization

from django.shortcuts import render, redirect
from django.contrib import messages
from django.db.models import Sum
from django.db.models.functions import TruncMonth
from django.utils import timezone
from datetime import timedelta
from decimal import Decimal
import json

from django.shortcuts import render, redirect
from django.contrib import messages
from django.db.models import Sum, Count
from django.db.models.functions import TruncMonth
from django.utils import timezone
from datetime import timedelta
from decimal import Decimal
import json

from .models import tbl_service, tbl_package, tbl_category
from homeapp.models import tbl_user
from clientapp.models import tbl_booking, tbl_feedback, tbl_payment

from functools import wraps
from django.shortcuts import redirect
from django.contrib import messages
from homeapp.models import tbl_login


# =====================================================
# ✅ ADMIN REQUIRED DECORATOR (LOCAL)
# =====================================================
def admin_required(view_func):

    @wraps(view_func)
    def wrapper(request, *args, **kwargs):

        login_id = request.session.get('login_id')

        # -------- Session Check --------
        if not login_id:
            messages.error(request, "Please login first")
            return redirect('login')

        try:
            login_obj = tbl_login.objects.get(pk=login_id)

            # -------- Role Check --------
            if login_obj.role != "Admin":
                messages.error(request, "Unauthorized access")
                return redirect('login')

        except tbl_login.DoesNotExist:
            request.session.flush()
            messages.error(request, "Session expired")
            return redirect('login')

        return view_func(request, *args, **kwargs)

    return wrapper

@admin_required
def admin_dashboard(request):

    # ================= LOGIN CHECK =================
    if 'login_id' not in request.session:
        messages.error(request, "Please login to access dashboard")
        return redirect('login')

    try:

        # =====================================================
        # ✅ TOTAL REVENUE
        # =====================================================
        total_revenue = (
            tbl_payment.objects.filter(
                booking__payment_status='verified'
            ).aggregate(total=Sum('amount'))['total']
            or Decimal('0.00')
        )

        # =====================================================
        # BOOKINGS COUNT
        # =====================================================
        total_bookings = tbl_booking.objects.count()
        pending_bookings = tbl_booking.objects.filter(status='pending').count()
        approved_bookings = tbl_booking.objects.filter(status='approved').count()
        rejected_bookings = tbl_booking.objects.filter(status='rejected').count()

        # =====================================================
        # MASTER COUNTS
        # =====================================================
        total_clients = tbl_user.objects.filter(
            login__role='Client'
        ).count()

        total_services = tbl_service.objects.filter(status='active').count()
        total_categories = tbl_category.objects.filter(status='active').count()
        total_packages = tbl_package.objects.filter(status='active').count()
        total_feedbacks = tbl_feedback.objects.count()

        # =====================================================
        # RECENT BOOKINGS
        # =====================================================
        recent_bookings = (
            tbl_booking.objects
            .select_related('user', 'category', 'package')
            .order_by('-booking_date')[:5]
        )

        # =====================================================
        # RECENT FEEDBACKS
        # =====================================================
        recent_feedbacks = (
            tbl_feedback.objects
            .select_related('user')
            .order_by('-created_at')[:5]
        )

        # =====================================================
        # ✅ MONTHLY REVENUE CHART
        # =====================================================
        end_date = timezone.localdate()
        start_date = end_date - timedelta(days=180)

        revenue_qs = (
            tbl_payment.objects.filter(
                booking__payment_status='verified',
                date__date__range=[start_date, end_date]
            )
            .annotate(month=TruncMonth('date'))
            .values('month')
            .annotate(total=Sum('amount'))
            .order_by('month')
        )

        revenue_dict = {}

        for item in revenue_qs:
            if item['month']:
                label = item['month'].strftime('%b %Y')
                revenue_dict[label] = float(item['total'] or 0)

        monthly_labels = []
        monthly_data = []

        for i in range(5, -1, -1):
            month_date = end_date - timedelta(days=30 * i)
            label = month_date.strftime('%b %Y')

            monthly_labels.append(label)
            monthly_data.append(revenue_dict.get(label, 0))

        # =====================================================
        # ✅ MOST BOOKED CATEGORY PIE CHART
        # =====================================================
        category_booking_qs = (
            tbl_booking.objects
            .filter(category__isnull=False)
            .values('category__name')
            .annotate(total=Count('id'))
            .order_by('-total')
        )

        category_labels = []
        category_data = []

        for item in category_booking_qs:
            category_labels.append(item['category__name'])
            category_data.append(item['total'])

        # =====================================================
        # ✅ MOST BOOKED PACKAGE BAR GRAPH
        # =====================================================
        package_booking_qs = (
            tbl_booking.objects
            .filter(package__isnull=False)
            .values('package__name')
            .annotate(total=Count('id'))
            .order_by('-total')
        )

        package_labels = []
        package_data = []

        for item in package_booking_qs:
            package_labels.append(item['package__name'])
            package_data.append(item['total'])

        # =====================================================
        # CONTEXT
        # =====================================================
        context = {
            "total_revenue": total_revenue,
            "total_bookings": total_bookings,
            "pending_bookings": pending_bookings,
            "approved_bookings": approved_bookings,
            "rejected_bookings": rejected_bookings,
            "total_clients": total_clients,
            "total_services": total_services,
            "total_categories": total_categories,
            "total_packages": total_packages,
            "total_feedbacks": total_feedbacks,
            "recent_bookings": recent_bookings,
            "recent_feedbacks": recent_feedbacks,

            # Revenue Line Chart
            "monthly_labels": json.dumps(monthly_labels),
            "monthly_revenue": json.dumps(monthly_data),

            # Category Pie Chart
            "category_labels": json.dumps(category_labels),
            "category_data": json.dumps(category_data),

            # Package Bar Graph
            "package_labels": json.dumps(package_labels),
            "package_data": json.dumps(package_data),
        }

        return render(request, "adminapp/admindashboard.html", context)

    except Exception as e:
        print("Dashboard Error:", e)

        return render(request, "adminapp/admindashboard.html", {
            "total_revenue": Decimal('0.00'),
            "total_bookings": 0,
            "pending_bookings": 0,
            "approved_bookings": 0,
            "rejected_bookings": 0,
            "total_clients": 0,
            "total_services": 0,
            "total_categories": 0,
            "total_packages": 0,
            "total_feedbacks": 0,
            "recent_bookings": [],
            "recent_feedbacks": [],
            "monthly_labels": json.dumps([]),
            "monthly_revenue": json.dumps([]),
            "category_labels": json.dumps([]),
            "category_data": json.dumps([]),
            "package_labels": json.dumps([]),
            "package_data": json.dumps([]),
        })

@admin_required    
def add_service(request):
    if request.method == 'POST':
        tbl_service.objects.create(
            name=request.POST.get('name'),
            description=request.POST.get('description'),
            price=request.POST.get('price'),
            image=request.FILES.get('image'),
            status=request.POST.get('status')
        )
        return redirect('adminapp:service_list')

    return render(request, 'adminapp/add_service.html')

@admin_required
def service_list(request):
    services = tbl_service.objects.all()
    return render(request, 'adminapp/service_list.html', {'services': services})

@admin_required
def edit_service(request, id):
    service = get_object_or_404(tbl_service, id=id)

    if request.method == 'POST':
        service.name = request.POST['name']
        service.description = request.POST['description']
        service.price = request.POST['price']
        service.status = request.POST['status']
        if 'image' in request.FILES:
            service.image = request.FILES['image']

        service.save()
        return redirect('adminapp:service_list')

    return render(request, 'adminapp/edit_service.html', {'service': service})

@admin_required
def delete_service(request, id):
    service = get_object_or_404(tbl_service, id=id)
    service.delete()
    return redirect('adminapp:service_list')

@admin_required
# List categories
def category_list(request):
    categories = tbl_category.objects.all()
    return render(request, 'adminapp/category_list.html', {'categories': categories})

@admin_required
def category_add(request):
    if request.method == 'POST':
        tbl_category.objects.create(
            name=request.POST['name'],
            description=request.POST['description'],
            status=request.POST.get('status', 'active'),
            image=request.FILES.get('image')  # ✅ THIS LINE FIXES IT
        )
        return redirect('adminapp:category_list')

    return render(request, 'adminapp/category_add.html')

def category_edit(request, id):
    category = get_object_or_404(tbl_category, category_id=id)

    if request.method == 'POST':
        category.name = request.POST['name']
        category.description = request.POST['description']
        category.status = request.POST.get('status', 'active')

        if request.FILES.get('image'):  # ✅ image update
            category.image = request.FILES['image']

        category.save()
        return redirect('adminapp:category_list')

    return render(request, 'adminapp/category_edit.html', {'category': category})

@admin_required
# Delete category
def category_delete(request, id):
    category = get_object_or_404(tbl_category, pk=id)
    category.delete()
    return redirect('adminapp:category_list')
def package_service_list(request):
    data = tbl_package_service.objects.select_related('package', 'service')
    return render(request, 'adminapp/package_service_list.html', {'data': data})


# ADD
@admin_required
def package_service_add(request):
    services = tbl_service.objects.filter(status='active')

    if request.method == "POST":
        package = tbl_package.objects.create(
            name=request.POST['name'],
            description=request.POST['description'],
            price=request.POST['price'],
            status=request.POST['status'],
            image=request.FILES.get('image')
        )

        selected_services = request.POST.getlist('services')
        print("Selected services:", selected_services)  # Debug print

        for s_id in selected_services:
            if s_id:  # Check if s_id is not empty
                try:
                    service_obj = tbl_service.objects.get(id=s_id)  # Using 'id' field
                    tbl_package_service.objects.create(
                        package=package,
                        service=service_obj
                    )
                except tbl_service.DoesNotExist:
                    messages.error(request, f"Service with ID {s_id} not found")
                    continue

        messages.success(request, "Package and services added successfully!")
        return redirect('adminapp:package_service_list')

    return render(request, 'adminapp/package_service_add.html', {
        'services': services
    })

@admin_required
def package_service_edit(request, pk):
    package = get_object_or_404(tbl_package, pk=pk)
    services = tbl_service.objects.filter(status='active')

    if request.method == "POST":
        package.name = request.POST['name']
        package.description = request.POST['description']
        package.price = request.POST['price']
        package.status = request.POST['status']

        if request.FILES.get('image'):
            package.image = request.FILES['image']

        package.save()

        # Update services
        selected_services = request.POST.getlist('services')
        tbl_package_service.objects.filter(package=package).delete()

        for s_id in selected_services:
            service_obj = tbl_service.objects.get(id=s_id)
            tbl_package_service.objects.create(
                package=package,
                service=service_obj
            )

        messages.success(request, "Package updated successfully!")
        return redirect('adminapp:package_service_list')

    selected_services = tbl_package_service.objects.filter(
        package=package
    ).values_list('service_id', flat=True)

    return render(request, 'adminapp/edit_package_service.html', {
        'package': package,
        'services': services,
        'selected_services': selected_services
    })

@admin_required
def package_service_delete(request, pk):
    package = get_object_or_404(tbl_package, pk=pk)

    if request.method == "POST":
        package.delete()
        messages.success(request, "Package deleted successfully!")
        return redirect('adminapp:package_service_list')

    return render(request, 'adminapp/delete_package_service.html', {
        'package': package
    })

from homeapp.models import tbl_login, tbl_user
from django.contrib import messages

@admin_required
def client_list(request):
    # Get all logins with role Client
    client_logins = tbl_login.objects.filter(role='Client')

    # Get corresponding users
    clients = tbl_user.objects.filter(login__in=client_logins)

    return render(request, 'adminapp/client_list.html', {
        'clients': clients
    })

@admin_required
def blacklist_client(request, id):
    user = get_object_or_404(tbl_user, id=id)

    # Change role to Blocked
    user.login.role = "Blocked"
    user.login.save()

    messages.success(request, "Client blacklisted successfully!")
    return redirect('adminapp:client_list')
from django.shortcuts import render
from clientapp.models import tbl_booking, tbl_feedback   # adjust import path

def feedback_list(request):
    feedbacks = tbl_feedback.objects.all().order_by('-created_at')
    return render(request, 'adminapp/feedback_list.html', {
        'feedbacks': feedbacks
    })
def delete_feedback(request, id):
    feedback = get_object_or_404(tbl_feedback, id=id)
    feedback.delete()
    return redirect('adminapp:feedback_list')

from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from clientapp.models import tbl_booking, tbl_payment, tbl_chat, tbl_message
from homeapp.models import tbl_login

# ... (keep existing views up to booking_list) ...

@admin_required
def booking_list(request):
    bookings = tbl_booking.objects.select_related(
        'user',
        'category',
        'package'
    ).order_by('-booking_date')
    
    # Simple filter
    filter_param = request.GET.get('filter')
    if filter_param:
        if filter_param in ['pending', 'approved', 'rejected']:
            bookings = bookings.filter(status=filter_param)
        elif filter_param == 'paid':
            bookings = bookings.filter(payment_status='paid')
        elif filter_param == 'verified':
            bookings = bookings.filter(payment_status='verified')
    
    return render(
        request,
        'adminapp/booking_list.html',
        {'bookings': bookings}
    )

@admin_required
def approve_booking(request, id):
    booking = get_object_or_404(tbl_booking, id=id)
    
    booking.status = 'approved'
    booking.save()
    
    # Calculate advance amount (10% of total)
    from decimal import Decimal
    booking.advance_amount = booking.total_amount * Decimal('0.10')
    booking.save()
    
    messages.success(request, "Booking Approved!")
    return redirect('adminapp:booking_list')

@admin_required
def reject_booking(request, id):
    booking = get_object_or_404(tbl_booking, id=id)
    
    booking.status = 'rejected'
    booking.save()
    
    messages.error(request, "Booking Rejected!")
    return redirect('adminapp:booking_list')

def verify_payment(request, booking_id):
    booking = get_object_or_404(tbl_booking, id=booking_id)
    
    # Get admin's login object from session
    login_id = request.session.get('login_id')
    if not login_id:
        messages.error(request, "Admin not logged in.")
        return redirect('adminapp:booking_list')
    
    admin_login = get_object_or_404(tbl_login, pk=login_id)
    
    if request.method == 'POST':
        if booking.payment_status == 'paid':
            booking.payment_status = 'verified'
            booking.save()
            
            # Create a chat room for this booking if not exists
            chat, created = tbl_chat.objects.get_or_create(
                booking=booking,
                customer=booking.user,
                defaults={'admin': admin_login}  # Use admin_login object here
            )
            
            messages.success(request, "Payment verified successfully!")
        else:
            messages.error(request, "This booking is not in 'paid' status.")
        
        return redirect('adminapp:booking_list')
    
    return render(request, 'adminapp/verify_payment.html', {'booking': booking})

@admin_required
def admin_chat(request, booking_id):
    booking = get_object_or_404(tbl_booking, id=booking_id)
    
    # Check if payment is verified
    if booking.payment_status != 'verified':
        messages.error(request, "You can only chat after the payment is verified.")
        return redirect('adminapp:booking_list')
    
    # Get admin's login object from session
    login_id = request.session.get('login_id')
    if not login_id:
        messages.error(request, "Admin not logged in.")
        return redirect('adminapp:booking_list')
    
    admin_login = get_object_or_404(tbl_login, pk=login_id)
    
    # Get or create the chat for this booking
    chat, created = tbl_chat.objects.get_or_create(
        booking=booking,
        defaults={
            'customer': booking.user,
            'admin': admin_login
        }
    )
    
    # Get all messages for this chat
    messagess = tbl_message.objects.filter(chat=chat).order_by('timestamp')
    
    # If it's a POST request, add a new message
    if request.method == 'POST':
        message = tbl_message.objects.create(
            chat=chat,
            sender=admin_login,  # Now using tbl_login object
            content=request.POST.get('message')
        )
        return redirect('adminapp:admin_chat', booking_id=booking_id)
    
    return render(request, 'adminapp/admin_chat.html', {'chat': chat, 'messagess': messagess})

from django.http import JsonResponse
from clientapp.models import tbl_booking_selected_coustomization

from django.http import JsonResponse
from clientapp.models import tbl_booking_selected_coustomization
from decimal import Decimal

@admin_required
def get_booking_details(request, booking_id):
    try:
        booking = get_object_or_404(tbl_booking, id=booking_id)
        
        # Get selected services
        selected_services = tbl_booking_selected_coustomization.objects.filter(booking=booking)
        
        # Calculate services subtotal (excluding package price)
        services_subtotal = sum(service.service_price for service in selected_services)
        
        # Prepare services data
        services_data = []
        for service in selected_services:
            services_data.append({
                'name': service.service.name if service.service else 'Unknown Service',
                'price': float(service.service_price) if service.service_price else 0
            })
        
        # Safely get package price with None check
        package_price = 0
        if booking.package and booking.package.price:
            package_price = float(booking.package.price)
        
        # Safely get advance amount with None check
        advance_amount = 0
        if booking.advance_amount:
            advance_amount = float(booking.advance_amount)
        
        # Safely get total amount with None check
        total_amount = 0
        if booking.total_amount:
            total_amount = float(booking.total_amount)
        
        # Prepare response data with all None checks
        data = {
            'success': True,
            'booking': {
                'id': booking.id,
                'client_name': f"{booking.user.fname} {booking.user.lname}" if booking.user else 'N/A',
                'client_email': booking.user.login.email if booking.user and booking.user.login else 'N/A',
                'client_phone': booking.user.phno if booking.user else 'N/A',
                'category': booking.category.name if booking.category else 'Not Selected',
                'package': booking.package.name if booking.package else 'Not Selected',
                'package_price': package_price,
                'event_date': booking.event_date.strftime('%d %b %Y') if booking.event_date else 'N/A',
                'is_custom': booking.is_custom_plan if booking.is_custom_plan else False,
                'status': booking.status if booking.status else 'pending',
                'payment_status': booking.payment_status if booking.payment_status else 'pending',
                'services': services_data,
                'services_subtotal': float(services_subtotal) if services_subtotal else 0,
                'advance_amount': advance_amount,
                'total_amount': total_amount,
            }
        }
        return JsonResponse(data)
    except Exception as e:
        return JsonResponse({'success': False, 'error': str(e)})    