# Stage 1 : Build

FROM node:20-alpine AS builder
WORKDIR /app

# Copy package files and install all dependencies(including TS)
COPY package*.json ./
RUN npm install

# Copy source and build(compiles TS to JS in /dist)
COPY . .
RUN npm run build:ts

# Stage 2 : Production

FROM node:20-alpine AS runtime
WORKDIR /app
ENV NODE_ENV=production

COPY package*.json ./
RUN npm install --omit=dev

COPY --from=builder /app/dist ./dist

# Fastify listens on port 3000 by default in most boilerplates
EXPOSE 3000

ENV FASTIFY_ADDRESS=0.0.0.0
CMD ["npm", "run", "serve"]
