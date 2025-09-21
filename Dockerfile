# Don't do Dockerfiles like this at home
# I take no responsibility for bloated images, proceed at your own risk :)
FROM rust

RUN rustup target add wasm32v1-none

WORKDIR /app

COPY . .

CMD cargo test