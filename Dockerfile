# Builder Stage: Use a robust Node base image for building
FROM node:20-alpine AS builder

# Set the working directory
WORKDIR /app

# Copy package files and install dependencies
# This creates a layer that installs ALL dependencies (including dotenv)
COPY package*.json ./
RUN npm install

# Copy all source files
COPY . .

# Production Stage: Use a lean image for deployment
FROM node:20-alpine AS production

# Security: Create a non-root user and group
RUN addgroup -g 1001 nodejs && adduser -u 1001 -G nodejs -S muchtodo
ENV NODE_ENV production

# Set the working directory
WORKDIR /app

# Copy dependencies and application files from the builder stage
# This copies the node_modules directory, which contains dotenv
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/server.js .
COPY --from=builder /app/package.json .
COPY --from=builder /app/.env .

# Install necessary runtime dependencies (wget for healthcheck)
RUN apk update && \
    apk add --no-cache wget

# Set ownership to the non-root user
RUN chown -R muchtodo:nodejs /app
USER muchtodo

# Expose port and define startup command
EXPOSE 8080
CMD ["node", "server.js"]