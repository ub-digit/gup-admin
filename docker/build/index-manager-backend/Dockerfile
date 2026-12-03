FROM alpine:latest AS release
RUN apk add --no-cache git

ARG GIT_REVISION
ARG GIT_REPO_URL

WORKDIR /root

RUN set -ex \
  && git clone $GIT_REPO_URL release -b $GIT_REVISION --depth 1

FROM elixir:1.18-otp-27

ENV MIX_ENV=prod
ENV DATABASE_URL=ecto://postgres:postgres@index-manager-db/gup_index_manager_dev
ENV TZ=Europe/Stockholm

RUN printf 'deb http://archive.debian.org/debian bullseye main\n' > /etc/apt/sources.list && \
    apt-get update && \
    apt-get install -y postgresql-client inotify-tools && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

RUN mix local.rebar --force && \
    mix local.hex --force

WORKDIR /app
COPY --from=release /root/release/index_manager ./

RUN mix deps.get && mix deps.compile && mix compile && mix phx.digest
COPY wait-for-it.sh /usr/local/bin/wait-for-it.sh
CMD ["/usr/local/bin/wait-for-it.sh", "index-manager-db:5432", "elasticsearch:9200", "-t", "0", "--", "mix", "phx.server"]
