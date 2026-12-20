FROM node:20-bookworm
WORKDIR /app
ENV NODE_ENV=production
ENV PORT=7860
ENV HOST=0.0.0.0
ENV MODE=fixed
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY . .
EXPOSE 7860
CMD ["node", "server.js"]
