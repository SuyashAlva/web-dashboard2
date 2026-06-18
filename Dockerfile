# Single-image build for Railway / Fly.io / any container host.
FROM node:20-slim AS build
WORKDIR /app
COPY package*.json ./
COPY server/package*.json ./server/
COPY client/package*.json ./client/
RUN npm install
COPY . .
RUN npm run build

FROM node:20-slim
WORKDIR /app
ENV NODE_ENV=production
# Copy installed deps + built output from the build stage.
COPY --from=build /app ./
EXPOSE 8080
CMD ["npm", "start"]
