FROM node:22-bookworm-slim

WORKDIR /app

COPY package.json ./
RUN npm install --omit=dev --no-audit --no-fund

COPY web/package.json ./web/package.json
RUN npm --prefix web install --no-audit --no-fund

COPY . .
RUN npm --prefix web run build

ENV NODE_ENV=production
ENV PORT=3333

EXPOSE 3333

CMD ["sh", "-eu", "-c", "SESSION_SECRET=\"$(cat /run/secrets/session_secret)\"; export SESSION_SECRET; exec node app.js"]
