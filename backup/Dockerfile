FROM postgres:18-alpine
RUN apk add --no-cache restic tzdata
COPY --chmod=755 backup.sh /backup.sh
COPY crontab /etc/crontabs/root
ENTRYPOINT []
CMD ["crond", "-f", "-l", "2"]
