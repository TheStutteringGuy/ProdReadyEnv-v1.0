FROM alpine:3.23.3

RUN apk add --no-cache docker-cli

COPY handler.sh /handler.sh
RUN chmod +x /handler.sh

ENTRYPOINT ["/bin/sh", "/handler.sh"]