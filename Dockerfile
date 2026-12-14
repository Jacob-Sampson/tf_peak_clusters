FROM debian:bookworm-slim

ARG DATA_URL="https://downloads.wenglab.org/V4-hg38.Gene-Links.Computational-Methods.rE2G.txt.gz"
ARG DATA_FILE="V4-hg38.Gene-Links.Computational-Methods.rE2G.txt.gz"


RUN apt-get update \
    && apt-get install --yes --no-install-recommends ca-certificates curl \
    && mkdir -p /data \
    && curl --fail --location \
        --retry 5 --retry-delay 5 --retry-all-errors \
        --output "/data/${DATA_FILE}" \
        "${DATA_URL}" \
    && gzip --test "/data/${DATA_FILE}" \
    && apt-get purge --yes --auto-remove curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /data

CMD ["sh", "-c", "ls -lh /data && exec sleep infinity"]
