FROM node:22.23.5

WORKDIR /app/fri-uniza-onpk-main/frontend/

COPY package.json ./

RUN npm install

COPY . .

ENV PORT=3000
ENV BACKEND_URL=http://localhost:8080
ENV APP_VERSION=0.0.0-dev
ENV INSTANCE_NAME=

EXPOSE 3000

USER node

CMD ["node", "server.js"]
