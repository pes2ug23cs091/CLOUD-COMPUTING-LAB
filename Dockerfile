# Dockerfile for Spam Classifier Web App
# SRN: PES2UG23CS091

# 1. Base Image
FROM python:3.10-slim

# 2. Set working directory
WORKDIR /app

# 3. Copy requirements
COPY requirements.txt .

# 4. Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy entire application
COPY . .

# 6. Expose port (Flask default)
EXPOSE 5000

# 7. Start the Flask App
CMD ["python3", "app.py"]

