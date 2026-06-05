# clientapp/apps.py
from django.apps import AppConfig

class ClientappConfig(AppConfig):
    default_auto_field = 'django.db.models.BigAutoField'
    name = 'clientapp'
    
    def ready(self):
        # Import signals or other startup code here
        pass