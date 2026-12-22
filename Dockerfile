# Local dev image: Ruby + the github-pages gem set from Gemfile.lock.
# Rebuild after changing the Gemfile: docker compose build
FROM ruby:3.3-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends build-essential git \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /srv/jekyll
COPY Gemfile Gemfile.lock ./
RUN bundle install
