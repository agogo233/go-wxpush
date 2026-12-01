FROM golang:1.23-alpine AS builder

WORKDIR /src

COPY go.mod ./
COPY main.go msg_detail.html ./
RUN apk add --no-cache ca-certificates
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -ldflags "-s -w" -o /out/go-wxpush .


FROM scratch

COPY --from=builder /out/go-wxpush /go-wxpush
COPY --from=builder /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt

ENTRYPOINT ["/go-wxpush"]
CMD ["-port", "5566", "-appid", "", "-secret", "", "-userid", "", "-template_id", "", "-base_url", "", "-title", "", "-content", "", "-tz", "Asia/Shanghai"]
