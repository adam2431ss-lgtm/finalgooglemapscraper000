
# Use Node.js LTS
FROM node:18-slim

# Install dependencies for Chromium
RUN apt-get update && apt-get install -y     chromium     chromium-sandbox     fonts-liberation     libappindicator3-1     libasound2     libatk-bridge2.0-0     libatk1.0-0     libcups2     libdbus-1-3     libdrm2     libgbm1     libnspr4     libnss3     libu2f-udev     libvulkan1     libx11-xcb1     libxcomposite1     libxdamage1     libxfixes3     libxrandr2     wget     xdg-utils     --no-install-recommends &&     rm -rf /var/lib/apt/lists/*

# Set Chrome path for Puppeteer
ENV CHROME_PATH=/usr/bin/chromium

# Create app directory
WORKDIR /app

# Install app dependencies
COPY package*.json ./
RUN npm install

# Bundle app source
COPY . .

# Run the web service on container startup
CMD [ "node", "server.js" ]
