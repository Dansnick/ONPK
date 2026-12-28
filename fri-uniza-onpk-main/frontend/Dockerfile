FROM node:22.23.5

WORKDIR /app

COPY ./fri-uniza-onpk-main/frontend/package.json /app

RUN npm install --omit=dev

COPY . .

ENV PORT=
ENV BACKEND_URL=
ENV APP_VERSION=
ENV INSTANCE_NAME=

EXPOSE 3000

USER node

CMD ["node", "server.js"]
