#!/bin/sh
set -e

if [ -z "$MOSQUITTO_USERNAME" ] || [ -z "$MOSQUITTO_PASSWORD" ]; then
  echo "ERROR: MOSQUITTO_USERNAME and MOSQUITTO_PASSWORD must be defined."
  exit 1
fi

# Create password file
mosquitto_passwd -b -c /mosquitto/config/password_file "$MOSQUITTO_USERNAME" "$MOSQUITTO_PASSWORD"

# Permissions
chown mosquitto:mosquitto /mosquitto/config/password_file

# Start mosquitto
exec "$@"
