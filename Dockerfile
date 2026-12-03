FROM golang:1.22-alpine AS builder
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -o /out/web ./cmd/web

FROM alpine:3.20
RUN adduser -D -u 10001 app
USER 10001
COPY --from=builder /out/web /usr/local/bin/web
EXPOSE 8080
CMD ["/usr/local/bin/web"]