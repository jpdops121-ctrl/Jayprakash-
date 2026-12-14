#!/bin/bash

set -e

echo "Starting CI tests..."

# Check required files
for file in index.html style.css script.js Dockerfile nginx.conf; do
    if [ ! -s "$file" ]; then
        echo "FAIL: $file is missing or empty"
        exit 1
    fi
    echo "PASS: $file exists"
done

# Check HTML title
grep -q "<title>Jayprakash" index.html
echo "PASS: HTML title verified"

# Check CSS reference
grep -q 'href="style.css"' index.html
echo "PASS: CSS linked"

# Check JavaScript reference
grep -q 'src="script.js"' index.html
echo "PASS: JavaScript linked"

# Check Docker configuration
grep -q "FROM nginx:alpine" Dockerfile
echo "PASS: Docker base image verified"

# Check Nginx configuration
grep -q "listen 80" nginx.conf
echo "PASS: Nginx configuration verified"

echo "All CI tests passed!"
