# Use the official n8n base image (Alpine-based)
FROM n8nio/n8n:latest

# Switch to root to install packages
USER root

# Install Chromium + required dependencies on Alpine
RUN apk update && \
    apk add --no-cache \
      chromium \
      nss \
      freetype \
      harfbuzz \
      ca-certificates \
      ttf-freefont && \
    # Puppeteer expects Google Chrome binary name
    ln -s /usr/bin/chromium-browser /usr/bin/google-chrome-stable

# Switch back to node user for n8n
USER node

