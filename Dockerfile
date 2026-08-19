FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy package files first for better Docker layer caching
COPY package*.json ./

# Install production dependencies
RUN npm ci --omit=dev

# Copy application source
COPY . .

# Create required images directory
RUN mkdir -p images

# Application listens on port 3000 by default
EXPOSE 3000

# Start the application
CMD ["node", "app.js"]

