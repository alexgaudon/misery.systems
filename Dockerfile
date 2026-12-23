# Node 22.24.0 fixes the December 2026 security releases (HTTP/2, TLS and
# crypto vulnerabilities). Node 22 is not affected by the critical 26.x
# JSON.parse bug (CVE-2026-143945).
# See https://nodejs.org/en/blog/vulnerability/december-2026-security-releases
FROM node:22.24.0-alpine AS base
WORKDIR /app

COPY package.json package-lock.json ./

FROM base AS prod-deps
RUN npm ci --omit=dev

FROM base AS build-deps
RUN npm ci

FROM build-deps AS build
COPY . .
RUN npm run build

FROM base AS runtime
COPY --from=prod-deps /app/node_modules ./node_modules
COPY --from=build /app/dist ./dist

ENV HOST=0.0.0.0
ENV PORT=4321
EXPOSE 4321
CMD ["node", "./dist/server/entry.mjs"]
