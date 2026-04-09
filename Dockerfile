# Use official Node.js image
FROM node:20-slim

# Set working directory
WORKDIR /app

# Copy package files and install dependencies
COPY package.json package-lock.json* ./
RUN npm install --production

# Copy app source code
COPY src/ ./src

# Expose port
EXPOSE 5000

# Command to run the app
CMD ["npm", "start"]