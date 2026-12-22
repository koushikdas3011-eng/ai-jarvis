FROM node:22-slim
RUN apt-get update && apt-get install -y chromium ca-certificates fonts-noto-core
ENV CHROME_PATH=/usr/bin/chromium
ENV PUPPETEER_SKIP_DOWNLOAD=true
WORKDIR /app
COPY package*.json ./
RUN npm install --omit=dev
COPY . .
CMD ["npm", "start"]
