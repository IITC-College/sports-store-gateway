# Build context is this repo's own root (sports-store-gateway). The frontend
# source lives in a sibling repo (sports-store-frontend) and is supplied as a
# second, named build context called "frontend" — see the `additional_contexts`
# entry for the `gateway` service in sports-store-local/docker-compose.yml.
#
# This image has two stages:
#   1. Build the React frontend into static files.
#   2. Serve those static files with NGINX, and proxy /api/* to the
#      backend services.

# ---------------------------------------------------------------------
# Stage 1: build the frontend
# ---------------------------------------------------------------------
FROM node:20-alpine AS frontend-build

WORKDIR /app

COPY --from=frontend package.json package-lock.json ./
RUN npm ci

COPY --from=frontend . .
RUN npm run build

# ---------------------------------------------------------------------
# Stage 2: serve with NGINX
# ---------------------------------------------------------------------
FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY proxy_params.conf /etc/nginx/proxy_params.conf
COPY --from=frontend-build /app/dist /usr/share/nginx/html

EXPOSE 80
