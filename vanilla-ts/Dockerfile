FROM node:lts-alpine AS build
RUN mkdir /work-dir
ADD . /work-dir
WORKDIR /work-dir
ENV PNPM_HOME=/root/.local/share/pnpm
ENV PATH="$PATH:$PNPM_HOME/bin"
RUN npx --yes get-pnpm
RUN pnpm install
RUN pnpm build

FROM nginx:stable-alpine3.24
RUN rm /etc/nginx/conf.d/default.conf
COPY ./nginx.conf /etc/nginx/conf.d/nginx.conf
COPY --from=build /work-dir/dist /app
CMD ["nginx", "-g", "daemon off;"]
