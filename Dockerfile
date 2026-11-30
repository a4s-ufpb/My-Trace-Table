FROM node:20.12.2-alpine AS build

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

# Placeholder substituído em runtime pelo entrypoint
ENV VITE_API_URL=__VITE_API_URL__

RUN npm run build

FROM nginx:alpine

COPY --from=build /app/dist/ /usr/share/nginx/html

COPY nginx.conf /etc/nginx/nginx.conf

# Scripts em /docker-entrypoint.d são executados pela imagem do nginx antes de iniciar
COPY docker-entrypoint-env.sh /docker-entrypoint.d/40-replace-env.sh
RUN chmod +x /docker-entrypoint.d/40-replace-env.sh

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]