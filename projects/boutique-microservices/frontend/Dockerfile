FROM node:22-alpine AS build
WORKDIR /app

COPY package.json package-lock.json ./
RUN --mount=type=cache,target=/root/.npm npm ci --include=dev --no-audit --no-fund
COPY public ./public
COPY src ./src
COPY tsconfig.json ./
ARG REACT_APP_API_URL=/api
RUN npm run build

FROM nginxinc/nginx-unprivileged:stable-alpine
COPY nginx.docker.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/build /usr/share/nginx/html
EXPOSE 3000
