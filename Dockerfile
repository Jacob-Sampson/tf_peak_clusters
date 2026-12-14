FROM debian:bookworm-slim

ARG DATA_URL="https://hgdownload.soe.ucsc.edu/gbdb/hg38/encode4/regulation/tfRpeak/TFrPeakClusters.bb"
ARG DATA_FILE="TFrPeakClusters.bb"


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
