ARG VERSION=24.04
FROM ubuntu:${VERSION}
LABEL author="Kanmiragi"
RUN apt-get update && \
    apt-get install -y curl nginx && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
RUN mkdir /backup-content
VOLUME /backup-content
ENV EDITOR=/usr/bin/code
WORKDIR /var/www
COPY index.html /var/www/html/
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=30s CMD curl --fail http://localhost:80/ || exit 1
STOPSIGNAL SIGQUIT
ENTRYPOINT [ "nginx", "-g" ]