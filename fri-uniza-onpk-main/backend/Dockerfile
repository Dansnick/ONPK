FROM node:22.23.5

COPY ./fri-uniza-onpk-main/backend/package.json ./

RUN npm install

COPY . .

ENV PORT=8080
ENV MONGO_URL=mongodb://localhost:27017
ENV MONGO_DB=todos
ENV APP_VERSION=0.0.0-dev
ENV INSTANCE_NAME=

EXPOSE 8080

USER node

CMD ["node", "server.js"]
