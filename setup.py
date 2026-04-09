# setup_migrations.py
import argparse
import os

parser = argparse.ArgumentParser(description="Set up a Django app with migrations.")
parser.add_argument("app_name", help="Name of the Django app to create")
args = parser.parse_args()
app = args.app_name

os.makedirs(f"{app}/migrations", exist_ok=True)

open(f"{app}/__init__.py", "w").close()
open(f"{app}/migrations/__init__.py", "w").close()

open(f"{app}/models.py", "w").write("from django.db import models\n")

open("settings.py", "w").write(f"""\
SECRET_KEY = "change-me"
INSTALLED_APPS = ["{app}"]
DATABASES = {{
    "default": {{
        "ENGINE": "django.db.backends.sqlite3",
        "NAME": "db.sqlite3",
    }}
}}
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
    f"Done. Edit {app}/models.py then run: python manage.py makemigrations && python manage.py migrate"
)
