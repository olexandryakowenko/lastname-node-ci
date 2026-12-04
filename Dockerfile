FROM node:lts

WORKDIR /app

# Copy package manifests first to keep dependency installation cached.
COPY package*.json ./
RUN npm install --omit=dev

COPY . .

EXPOSE 3000
CMD ["node", "index.js"]
