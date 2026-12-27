# FROM node:22-alpine

# WORKDIR /app

# COPY package*.json ./

# RUN npm install

# COPY . .

# RUN npm run build

# EXPOSE 3000

# CMD ["node", "dist/main.js"]

FROM node:22-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci

# Copy application source
COPY . .

# Build NestJS
RUN npm run build

# Install PM2
RUN npm install -g pm2

# Application port
EXPOSE 3000

# Start NestJS using PM2 Runtime
CMD ["pm2-runtime", "dist/main.js", "--name", "nestjs-app"]
