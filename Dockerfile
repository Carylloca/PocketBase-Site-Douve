FROM alpine:latest
RUN apk add --no-cache ca-certificates
COPY pocketbase /pocketbase
EXPOSE 10000
CMD ["/pocketbase", "serve", "--http=0.0.0.0:10000", "--dir", "/var/data/pb_data"]
