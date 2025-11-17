#!/bin/bash
echo "🚀 Деплой простого Django приложения"

# Создаем необходимые папки
mkdir -p cgi-bin
mkdir -p static

# Настраиваем права
chmod 755 cgi-bin
chmod 755 static
chmod 755 cgi-bin/django-wrapper.fcgi

# Активируем venv
source venv/bin/activate

# Настраиваем Django
python manage.py migrate
python manage.py collectstatic --noinput

deactivate

echo "✅ Деплой завершен!"