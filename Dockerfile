FROM node:20-alpine

WORKDIR /app

ENV NODE_ENV=production
ENV PORT=3000

COPY package.json yarn.lock ./
RUN yarn install --production --frozen-lockfile

COPY src ./src
COPY data ./data

USER node

EXPOSE 3000

CMD ["node", "src/index.js"]
