#!/usr/bin/env bash 
# exit on error
set -o errexit 

pip install -r requirements.txt
python manage.py collectstatic --no-input
python manage.py migrate
python manage.py shell -c '
import os
from django.contrib.auth import get_user_model

User = get_user_model()

usuario, creado = User.objects.get_or_create(
    username=os.environ["DJANGO_SUPERUSER_USERNAME"]
)

usuario.email = os.environ.get("DJANGO_SUPERUSER_EMAIL", "")
usuario.is_staff = True
usuario.is_superuser = True
usuario.set_password(os.environ["DJANGO_SUPERUSER_PASSWORD"])
usuario.save()

print("Superusuario aide creado o actualizado correctamente")
'
