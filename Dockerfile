# Use Python base image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy requirements files
COPY requirements.txt .

# Install Flask and mysql connector
RUN pip install --no-cache-dir -r requirements.txt

# Copy application files
COPY . .

# Expose Flask port
EXPOSE 500

# Run the application
CMD ["python", "app.py"]