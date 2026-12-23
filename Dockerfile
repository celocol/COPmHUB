FROM node:22-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
ENV NEXT_PUBLIC_SITE_URL=https://digitalcop.shop
ENV OFFRAMP_ENABLED=true
ENV ONRAMP_ENABLED=true
ENV TUCOPRAMP_API_URL=https://api.ramp.tucop.xyz
ENV TUCOPRAMP_API_KEY=build-placeholder
ENV OFFRAMP_DATA_CONTROLLER="TuCOP Solutions S.A.S."
ENV OFFRAMP_PRIVACY_CONTACT=ramp@tucop.org
RUN npm run build

FROM node:22-alpine
WORKDIR /app
ENV NODE_ENV=production
COPY --from=builder /app/package*.json ./
RUN npm ci --omit=dev
COPY --from=builder /app/.next ./.next
COPY --from=builder /app/public ./public
COPY --from=builder /app/next.config.* ./
COPY --from=builder /app/src ./src
EXPOSE 3000
CMD ["npm", "run", "start"]
