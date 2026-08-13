FROM rust:1.91-bookworm AS builder

WORKDIR /app

COPY Cargo.toml Cargo.lock ./
COPY src ./src
COPY static ./static

RUN cargo build --release --locked

FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates tzdata \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY --from=builder /app/target/release/gxtalk-gateway /usr/local/bin/gxtalk-gateway
COPY static ./static

EXPOSE 3000

ENV HTTP_PORT=3000

CMD ["/usr/local/bin/gxtalk-gateway"]