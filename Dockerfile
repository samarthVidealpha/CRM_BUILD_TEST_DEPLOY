# Use the official Python image from the Docker Hub
FROM python:3.12.3-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set work directory
WORKDIR /app

# Install dependencies
COPY requirements.txt /app/
# RUN pip3 install --upgrade pip3
RUN pip3 install -r requirements.txt

# Copy project
COPY . /app/

# Expose the port your application runs on
EXPOSE 1587

CMD ["python", "server.py"]