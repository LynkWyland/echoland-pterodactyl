# Use the official Bun image
FROM oven/bun:latest

# Set working directory
WORKDIR /home/container

# Install dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl unzip ca-certificates caddy \
    && rm -rf /var/lib/apt/lists/*

# Copy server files into container
COPY . /home/container

# Make sure startup script exists and is executable
RUN chmod +x .ptero_start.sh

# Expose the ports used
EXPOSE 8000 8001 8002 8003

# Set environment variables defaults
ENV HOST=0.0.0.0 \
    PORT_API=8000 \
    PORT_CDN_THINGDEFS=8001 \
    PORT_CDN_AREABUNDLES=8002 \
    PORT_CDN_UGCIMAGES=8003

# Set entrypoint to Pterodactyl startup script
ENTRYPOINT ["/bin/bash", ".ptero_start.sh"]
