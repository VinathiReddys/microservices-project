
# Copyright 2020 Google LLC
# Licensed under the Apache License, Version 2.0

FROM python:3.10-slim-bookworm AS builder

WORKDIR /build

# Install C++ compiler required by google-cloud-profiler
RUN apt-get update \
    && apt-get install -y --no-install-recommends g++ \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
COPY requirements.txt .

RUN python -m pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

# Final application image
FROM python:3.10-slim-bookworm

ENV PYTHONUNBUFFERED=1

WORKDIR /recommendationservice

# Copy installed Python packages
COPY --from=builder /usr/local/lib/python3.10/ /usr/local/lib/python3.10/

# Copy application files
COPY . .

ENV PORT=8080

EXPOSE 8080

ENTRYPOINT ["python", "recommendation_server.py"]

