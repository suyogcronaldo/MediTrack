#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# build.sh — Render build script
#
# Render runs this script automatically during each deploy.
# It installs Python dependencies, applies database migrations,
# and collects static files so WhiteNoise can serve them.
#
# Render Build Command: ./build.sh
# Render Start Command: gunicorn meditrack.wsgi
# ---------------------------------------------------------------------------

set -o errexit   # Exit immediately if any command fails

# 1. Install / upgrade Python dependencies from requirements.txt
pip install -r requirements.txt

# 2. Apply any pending database migrations
python manage.py migrate --no-input

# 3. Collect static files into STATIC_ROOT (staticfiles/)
#    WhiteNoise will serve these files directly in production.
python manage.py collectstatic --no-input --clear
