FROM node:22-alpine

WORKDIR /app
COPY deployment/health.js ./health.js

EXPOSE 3000
CMD ["node", "health.js"]
