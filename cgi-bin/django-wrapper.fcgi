#!/usr/bin/python3
import sys
import os

# Добавляем путь к проекту
project_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if project_dir not in sys.path:
    sys.path.insert(0, project_dir)

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'helloproject.settings')

from django.core.wsgi import get_wsgi_application
application = get_wsgi_application()