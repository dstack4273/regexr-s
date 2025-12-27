# FROM node:18-alpine
#use npm
FROM node:12.18.1

RUN npm install --global gulp-cli

WORKDIR /app

COPY package.json package.json
COPY package-lock.json package-lock.json

RUN npm install

COPY . .

CMD ["gulp"]