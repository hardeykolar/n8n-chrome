# Start from official n8n image
FROM n8nio/n8n:latest

# Install dependencies required for Chromium
USER root

RUN apt-get update && \
    apt-get install -y wget gnupg ca-certificates fonts-liberation \
    libappindicator3-1 libasound2 libatk-bridge2.0-0 libatk1.0-0 \
    libcups2 libdbus-1-3 libgdk-pixbuf2.0-0 libnspr4 libnss3 \
    libx11-xcb1 libxcomposite1 libxdamage1 libxrandr2 xdg-utils \
    chromium && \
    rm -rf /var/lib/apt/lists/*

# Puppeteer expects "google-chrome-stable", so symlink it
RUN ln -s /usr/bin/chromium /usr/bin/google-chrome-stable

# Switch back to node user
USER node
