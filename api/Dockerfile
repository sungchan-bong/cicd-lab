FROM public.ecr.aws/docker/library/node:24-alpine
WORKDIR /app
COPY server.js todos.js ./
ARG APP_VERSION=dev
ENV APP_VERSION=$APP_VERSION
USER 1000
CMD ["node", "server.js"]
