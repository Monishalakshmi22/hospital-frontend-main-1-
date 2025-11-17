# ------ Stage 1: Build ------
FROM node:18-alpine AS builder

WORKDIR /app

COPY package*.json ./
RUN npm install --production=false

COPY . .
RUN npm run build


# ------ Stage 2: Run ------
FROM nginx:alpine

# Remove default site config (optional)
RUN rm -rf /usr/share/nginx/html/*

# Copy build output
COPY --from=builder /app/dist /usr/share/nginx/html

# Expose port
EXPOSE 80

# Start server
CMD ["nginx", "-g", "daemon off;"]
