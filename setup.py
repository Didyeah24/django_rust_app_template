# setup_migrations.py
import os

os.makedirs("myapp/migrations", exist_ok=True)

open("myapp/__init__.py", "w").close()
open("myapp/migrations/__init__.py", "w").close()

open("myapp/models.py", "w").write("from django.db import models\n")

open("settings.py", "w").write("""\
SECRET_KEY = "change-me"
INSTALLED_APPS = ["myapp"]
DATABASES = {
    "default": {
        "ENGINE": "django.db.backends.sqlite3",
        "NAME": "db.sqlite3",
    }
}
""")

open("manage.py", "w").write("""\
import os, sys

def main():
    os.environ.setdefault("DJANGO_SETTINGS_MODULE", "settings")
    from django.core.management import execute_from_command_line
    execute_from_command_line(sys.argv)

if __name__ == "__main__":
    main()
""")

print(
    "Done. Edit myapp/models.py then run: python manage.py makemigrations && python manage.py migrate"
)
