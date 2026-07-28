FROM alpine:3.22

ARG PB_VERSION=0.39.9
ARG TARGETARCH

RUN apk add --no-cache ca-certificates unzip wget

RUN set -eux; \
    case "${TARGETARCH}" in \
      amd64) pb_arch=amd64 ;; \
      arm64) pb_arch=arm64 ;; \
      *) echo "unsupported architecture: ${TARGETARCH}" >&2; exit 1 ;; \
    esac; \
    wget -q -O /tmp/pocketbase.zip \
      "https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_${pb_arch}.zip"; \
    unzip -q /tmp/pocketbase.zip -d /pb; \
    rm /tmp/pocketbase.zip

COPY pb_migrations /pb/pb_migrations
COPY entrypoint.sh /pb/entrypoint.sh
RUN chmod +x /pb/entrypoint.sh

EXPOSE 8090

HEALTHCHECK --interval=10s --timeout=3s --start-period=10s --retries=5 \
  CMD wget -q --spider http://127.0.0.1:8090/api/health || exit 1

ENTRYPOINT ["/pb/entrypoint.sh"]
