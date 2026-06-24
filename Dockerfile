# =============================================================================
# Frontend Despacho — React + Vite, servido por Nginx
# Multi-stage: build con Node -> runtime Nginx en :80
# =============================================================================

# ---- Stage 1: build ----
FROM node:20-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

# ---- Stage 2: runtime (Nginx) ----
FROM nginx:1.27-alpine
# Config con fallback SPA (react-router) en el puerto 80
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
