FROM alpine

LABEL Blaine Miller <blaine@wemiller.com>

ENV ARCH=amd64
ENV PLAN=sync
ENV TARGET=crypto:
ENV SOURCE=/data
ENV BWLIMIT=125M

RUN apk update \
    && apk add \
	flock \
	htop \
	tree \
	vim \
	bash \
	git \
	openssh-client \
        openssl \
        ca-certificates \
        fuse \
    && cd /tmp \
    && RCLONE_VERSION="$(wget -qO- https://downloads.rclone.org/version.txt | sed 's/^rclone //')" \
    && case "${RCLONE_VERSION}" in v[0-9]*.[0-9]*.[0-9]*) ;; *) echo "unexpected rclone version: ${RCLONE_VERSION}" >&2; exit 1 ;; esac \
    && wget -q "https://downloads.rclone.org/${RCLONE_VERSION}/rclone-${RCLONE_VERSION}-linux-${ARCH}.zip" \
    && wget -q "https://downloads.rclone.org/${RCLONE_VERSION}/SHA256SUMS" \
    && grep " rclone-${RCLONE_VERSION}-linux-${ARCH}.zip\$" SHA256SUMS | sha256sum -c - \
    && unzip -q "rclone-${RCLONE_VERSION}-linux-${ARCH}.zip" \
    && mv "rclone-${RCLONE_VERSION}-linux-${ARCH}/rclone" /usr/bin/rclone \
    && rm -rf /tmp/rclone* /tmp/SHA256SUMS

COPY  --chmod=755 entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]

CMD ["crond", "-f"]
