FROM node:22-alpine
WORKDIR /app
COPY backend/package*.json ./backend/
RUN cd backend && npm install --omit=dev
COPY backend ./backend
COPY frontend ./frontend
ENV PORT=5000
EXPOSE 5000
CMD ["node", "backend/server.js"]
