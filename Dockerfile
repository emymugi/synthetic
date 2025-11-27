# Use Ubuntu 22.04 as the base image
FROM ubuntu:22.04

# Set environment variable to avoid interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Update the package list and install Python 3 and pip
RUN apt-get update && \
    apt-get install -y python3 python3-pip && \
    rm -rf /var/lib/apt/lists/*

# Set the working directory inside the container
WORKDIR /app

# Copy the Python application code into the container
COPY bin/clean_data.py .

# Install any Python dependencies (if you have a requirements.txt)
# RUN pip3 install -r requirements.txt

# Command to run when the container starts
CMD ["python3", "clean_data.py"]
