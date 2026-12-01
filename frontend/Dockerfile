FROM node:22-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build
FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html
RUN rm -f /etc/nginx/conf.d/default.conf
COPY 15-resolver.sh /docker-entrypoint.d/15-resolver.sh
RUN sed -i 's/\r$//' /docker-entrypoint.d/15-resolver.sh && chmod +x /docker-entrypoint.d/15-resolver.sh
COPY nginx.conf /etc/nginx/templates/default.conf.template
EXPOSE 80
