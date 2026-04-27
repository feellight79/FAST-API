# Dockerfile

# Use a slim Python 3.12 base image for a smaller footprint
FROM python:3.12-slim

# Set an environment variable to ensure Python output is sent directly to the terminal
ENV PYTHONUNBUFFERED=1

# Set the working directory inside the container
WORKDIR /app

# Install system dependencies required for psycopg2 (the PostgreSQL adapter)
RUN apt-get update && \
    apt-get install -y --no-install-recommends gcc libpq-dev && \
    rm -rf /var/lib/apt/lists/*

# Copy the requirements file and install Python dependencies
# This layer is cached unless requirements.txt changes, speeding up builds
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of your application code into the container
COPY . .

# Create a non-root user to run the app for better security
RUN useradd -m appuser
USER appuser

# Expose the port your FastAPI app will run on
EXPOSE 8000

# Command to run the FastAPI app with Uvicorn
# Use 0.0.0.0 to listen on all network interfaces inside the container
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]