FROM node:22-alpine
WORKDIR /app

# Railway variables must be declared as build args so Vite can embed them
# into the client bundle during npm run build.
ARG VITE_SUPABASE_URL
ARG VITE_SUPABASE_PUBLISHABLE_KEY
ENV VITE_SUPABASE_URL=${VITE_SUPABASE_URL}
ENV VITE_SUPABASE_PUBLISHABLE_KEY=${VITE_SUPABASE_PUBLISHABLE_KEY}

COPY package.json ./
RUN npm install --no-audit --no-fund
COPY . .
RUN npm run build

ENV NODE_ENV=production
EXPOSE 4173
CMD ["npm", "run", "start"]
