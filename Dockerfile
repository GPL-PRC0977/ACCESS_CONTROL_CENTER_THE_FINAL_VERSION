# FROM python:3.10-slim

# WORKDIR /app

# RUN apt-get update && apt-get install -y --no-install-recommends \
#     git \
#     && rm -rf /var/lib/apt/lists/*

# COPY . /app

# # Install dependencies (now authenticated via Cloud Build + keyring)
# RUN pip install --no-cache-dir -r requirements.txt

# EXPOSE 8080

# ENV FLASK_APP=app.py

# CMD ["gunicorn", "--bind", "0.0.0.0:8080", "app:app"]


FROM python:3.13-slim

WORKDIR /app

# Install required auth dependencies
RUN pip install --upgrade pip
RUN pip install keyring keyrings.google-artifactregistry-auth

# Copy requirements first (for caching)
COPY requirements.txt .

# Install dependencies (NO manual keyring flags needed)
RUN pip install --no-cache-dir -r requirements.txt

# Copy app code
COPY . .

EXPOSE 8080

CMD ["gunicorn", "--bind", "0.0.0.0:8080", "app:app"]

