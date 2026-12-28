FROM node:22.23.5

WORKDIR /app

COPY ./fri-uniza-onpk-main/backend/package.json /app

RUN npm install --omit=dev

COPY . .

ENV PORT=
ENV MONGO_URL=
ENV MONGO_DB=
ENV APP_VERSION=
ENV INSTANCE_NAME=

EXPOSE 8080

USER node

CMD ["node", "server.js"]
