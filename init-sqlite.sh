#!/bin/bash
# Exit on error, unset variable is error, pipeline failure is error
set -euo pipefail

# Create the folder for the database (no error if it already exists)
mkdir -p ./data

# Create the database
sqlite3 ./data/users.sqlite3 < ./sqlite/schema.sql

# Seed the database
if [ -f ./sqlite/seed.sql ]; then
    sqlite3 ./data/users.sqlite3 < ./sqlite/seed.sql
    echo "SQLite database initialized and seeded."
else
    echo "SQLite database initialized but NOT seeded (seed.sql not found)."
fi
