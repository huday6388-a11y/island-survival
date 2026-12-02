# Island Survival — static production image (used by Coolify's Dockerfile
# build pack, or any container host). The game is a fully static site:
# build with Vite, serve dist/ with nginx. No runtime env vars needed yet;
# when Supabase lands (Phase 4), VITE_SUPABASE_URL / VITE_SUPABASE_ANON_KEY
# become build-time args here.

FROM node:22-alpine AS build
WORKDIR /app
RUN npm install -g pnpm@10
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN pnpm install --frozen-lockfile
COPY . .
RUN pnpm run build

FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
