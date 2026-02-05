# -------- STAGE 1: HTTP/3-enabled curl (static binary) ----------
FROM curlimages/curl:8.6.0 AS curl-h3


# -------- STAGE 2: Final image ---------------------------------
FROM nginx:stable-alpine

LABEL platform="arm64"
LABEL target="mac-m4"
LABEL purpose="nginx + networking tools + HTTP/3 curl"

# Copy ONLY curl binary (static, HTTP/3-enabled)
COPY --from=curl-h3 /usr/bin/curl /usr/bin/curl

# Install networking & debugging tools (Alpine-correct)
RUN apk add --no-cache \
    bash \
    busybox-extras \
    wget \
    bind-tools \
    iproute2 \
    iputils \
    tcpdump \
    netcat-openbsd \
    nmap \
    lsof \
    jq \
    procps \
    coreutils \
    openssl \
    ca-certificates

EXPOSE 80
STOPSIGNAL SIGTERM
CMD ["nginx", "-g", "daemon off;"]

