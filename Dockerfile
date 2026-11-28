FROM node:22.23.4-bookworm-slim AS build

ENV PNPM_HOME=/pnpm
ENV PATH=$PNPM_HOME:$PATH
ENV NEXT_TELEMETRY_DISABLED=1

RUN apt-get update \
  && apt-get install -y --no-install-recommends g++ make python3-pip bash \
  && rm -rf /var/lib/apt/lists/* \
  && npm --no-update-notifier --no-fund install --global pnpm@10.6.1

WORKDIR /app
COPY . .

# NEXT_PUBLIC_* values are embedded in browser bundles by Next.js. Runtime-only
# secrets deliberately do not appear here.
ARG NEXT_PUBLIC_APP_VERSION=""
ARG NEXT_PUBLIC_BACKEND_URL=""
ARG NEXT_PUBLIC_DISCORD_SUPPORT=""
ARG NEXT_PUBLIC_FACEBOOK_PIXEL=""
ARG NEXT_PUBLIC_GTM_ID=""
ARG NEXT_PUBLIC_OVERRIDE_BACKEND_URL=""
ARG NEXT_PUBLIC_POLOTNO=""
ARG NEXT_PUBLIC_POSTIZ_OAUTH_DISPLAY_NAME=""
ARG NEXT_PUBLIC_POSTIZ_OAUTH_LOGO_URL=""
ARG NEXT_PUBLIC_SENTRY_DSN=""
ARG NEXT_PUBLIC_TRACKING_TRIAL=""
ARG NEXT_PUBLIC_UPLOAD_STATIC_DIRECTORY=""
ARG NEXT_PUBLIC_VERSION="local"
ARG STORAGE_PROVIDER="local"
ARG NODE_MAX_OLD_SPACE_SIZE="4096"

ENV NEXT_PUBLIC_APP_VERSION=$NEXT_PUBLIC_APP_VERSION \
    NEXT_PUBLIC_BACKEND_URL=$NEXT_PUBLIC_BACKEND_URL \
    NEXT_PUBLIC_DISCORD_SUPPORT=$NEXT_PUBLIC_DISCORD_SUPPORT \
    NEXT_PUBLIC_FACEBOOK_PIXEL=$NEXT_PUBLIC_FACEBOOK_PIXEL \
    NEXT_PUBLIC_GTM_ID=$NEXT_PUBLIC_GTM_ID \
    NEXT_PUBLIC_OVERRIDE_BACKEND_URL=$NEXT_PUBLIC_OVERRIDE_BACKEND_URL \
    NEXT_PUBLIC_POLOTNO=$NEXT_PUBLIC_POLOTNO \
    NEXT_PUBLIC_POSTIZ_OAUTH_DISPLAY_NAME=$NEXT_PUBLIC_POSTIZ_OAUTH_DISPLAY_NAME \
    NEXT_PUBLIC_POSTIZ_OAUTH_LOGO_URL=$NEXT_PUBLIC_POSTIZ_OAUTH_LOGO_URL \
    NEXT_PUBLIC_SENTRY_DSN=$NEXT_PUBLIC_SENTRY_DSN \
    NEXT_PUBLIC_TRACKING_TRIAL=$NEXT_PUBLIC_TRACKING_TRIAL \
    NEXT_PUBLIC_UPLOAD_STATIC_DIRECTORY=$NEXT_PUBLIC_UPLOAD_STATIC_DIRECTORY \
    NEXT_PUBLIC_VERSION=$NEXT_PUBLIC_VERSION \
    STORAGE_PROVIDER=$STORAGE_PROVIDER

RUN --mount=type=cache,target=/pnpm/store pnpm config set store-dir /pnpm/store \
  && pnpm install --frozen-lockfile
RUN NODE_OPTIONS="--max-old-space-size=${NODE_MAX_OLD_SPACE_SIZE}" pnpm run build

FROM node:22.23.4-bookworm-slim AS production

ENV NODE_ENV=production \
    NEXT_TELEMETRY_DISABLED=1 \
    PNPM_HOME=/pnpm \
    PATH=/pnpm:$PATH \
    PORT=3000 \
    ORCHESTRATOR_PORT=3002 \
    UPLOAD_DIRECTORY=/uploads

RUN apt-get update \
  && apt-get install -y --no-install-recommends bash ca-certificates nginx tini \
  && rm -rf /var/lib/apt/lists/* \
  && npm --no-update-notifier --no-fund install --global pnpm@10.6.1 \
  && addgroup --system www \
  && adduser --system --ingroup www --home /www --shell /usr/sbin/nologin www \
  && mkdir -p /www /config /uploads \
  && chown -R www:www /www /var/lib/nginx /uploads

WORKDIR /app
COPY --from=build /app /app
COPY var/docker/nginx.conf /etc/nginx/nginx.conf
COPY var/docker/entrypoint.sh /usr/local/bin/postiz-entrypoint

EXPOSE 5000 3002
VOLUME ["/config", "/uploads"]
STOPSIGNAL SIGTERM

HEALTHCHECK --interval=30s --timeout=5s --start-period=90s --retries=5 \
  CMD node -e "fetch('http://127.0.0.1:5000/api/').then(r=>{if(!r.ok)process.exit(1)}).catch(()=>process.exit(1))"

ENTRYPOINT ["/usr/bin/tini", "--", "/bin/sh", "/usr/local/bin/postiz-entrypoint"]
