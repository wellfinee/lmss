#!/usr/bin/env bash
set -euo pipefail

: "${DJANGO_SETTINGS_MODULE:=studiumx_main.settings.prod}"

python manage.py migrate --noinput

# collectstatic only when requested (so dev doesn't waste time)
if [[ "${COLLECTSTATIC:-1}" == "1" ]]; then
  python manage.py collectstatic --noinput
fi

exec gunicorn studiumx_main.wsgi:application   --bind 0.0.0.0:8000   --workers "${GUNICORN_WORKERS:-3}"   --threads "${GUNICORN_THREADS:-2}"   --timeout "${GUNICORN_TIMEOUT:-60}"   --access-logfile "-"   --error-logfile "-"
