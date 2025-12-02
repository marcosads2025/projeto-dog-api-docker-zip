# Build stage
FROM node:18-alpine AS builder

WORKDIR /app

# Copy package files
COPY dog-api/package*.json ./

# Install ALL dependencies
RUN npm install

# Copy rest of the source code
COPY dog-api/ .

# Build the app
RUN npm run build


# Production stage
FROM node:18-alpine

WORKDIR /app

# Copy only needed package files
COPY dog-api/package*.json ./

# Install ONLY production dependencies
RUN npm install --omit=dev

# Copy build output
COPY --from=builder /app/dist ./dist

# Create uploads folder
RUN mkdir -p uploads

# Render will override PORT, but keep for local dev
ENV NODE_ENV=production
ENV PORT=3000

EXPOSE 3000

CMD ["node", "dist/index.js"]
