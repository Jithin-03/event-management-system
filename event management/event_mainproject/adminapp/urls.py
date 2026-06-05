# adminapp/urls.py
from django.urls import path
from . import views

app_name = 'adminapp'  # This creates a namespace for adminapp

urlpatterns = [
    path('dashboard/', views.admin_dashboard, name='admin_dashboard'),
    path('add-service/', views.add_service, name='add_service'),
    path('service-list/', views.service_list, name='service_list'),
    path('edit-service/<int:id>/', views.edit_service, name='edit_service'),
    path('delete-service/<int:id>/', views.delete_service, name='delete_service'),
    path('category/', views.category_list, name='category_list'),
    path('category/add/', views.category_add, name='category_add'),
    path('category/edit/<int:id>/', views.category_edit, name='category_edit'),
    path('category/delete/<int:id>/', views.category_delete, name='category_delete'),
    path('package-services/', views.package_service_list, name='package_service_list'),
    path('package-services/add/', views.package_service_add, name='package_service_add'),
    path('package_service/edit/<int:pk>/', views.package_service_edit, name='package_service_edit'),
    path('package-services/delete/<int:pk>/', views.package_service_delete, name='package_service_delete'),
    path('clients/', views.client_list, name='client_list'),
    path('clients/blacklist/<int:id>/', views.blacklist_client, name='blacklist_client'), 
    path('feedbacks/', views.feedback_list, name='feedback_list'), path('feedback/delete/<int:id>/', views.delete_feedback, name='delete_feedback'),
    path('bookings/', views.booking_list, name='booking_list'),
    path('booking/approve/<int:id>/', views.approve_booking, name='approve_booking'),
    path('booking/reject/<int:id>/', views.reject_booking, name='reject_booking'),
    path('booking/<int:booking_id>/verify-payment/', views.verify_payment, name='verify_payment'),
    # path('chat/<int:chat_id>/', views.chat_view, name='chat_view'), 
    # path('chat/<int:chat_id>/send/', views.send_message, name='send_message'),
    # ... existing URLs ...
    path('booking/verify/<int:booking_id>/', views.verify_payment, name='verify_payment'),
    path('chat/<int:booking_id>/', views.admin_chat, name='admin_chat'),
    path('get-booking-details/<int:booking_id>/', views.get_booking_details, name='get_booking_details'),
]
