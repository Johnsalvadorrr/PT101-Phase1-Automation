FROM alpine:latest
WORKDIR /app/sys_monitor
COPY ./scripts /app/sys_monitor/scripts
RUN apk add --no-cache bash iputils iproute2 procps && \
    chmod +x /app/sys_monitor/scripts/sys_admin.sh
CMD ["/bin/bash", "/app/sys_monitor/scripts/sys_admin.sh"]
