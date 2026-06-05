from django.urls import path
from . import views

app_name = 'clientapp'

urlpatterns = [
    path('dashboard/', views.dashboard, name='dashboard'),
    path('services/', views.service_list, name='service_list'),
    path('categories/', views.category_list, name='category_list'),
    path('packages/<int:id>/', views.package_list, name='package_list'),
    path('book_event/', views.book_event, name='book_event'),
    path('add-feedback/', views.add_feedback, name='add_feedback'),
    path('direct-book/', views.direct_book, name='direct_book'),
    # New URLs
    path('my-bookings/', views.my_bookings, name='my_bookings'),
    path('pay-advance/<int:booking_id>/', views.pay_advance, name='pay_advance'),
    path('chat/<int:booking_id>/', views.chat, name='chat'),
    path('booking-details/<int:booking_id>/', views.booking_details, name='booking_details'),
    path('profile/', views.profile, name='profile'),
    path('change-password/', views.change_password, name='change_password'),
]
