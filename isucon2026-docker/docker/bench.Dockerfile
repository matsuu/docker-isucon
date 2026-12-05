FROM golang:1.26.5-alpine AS builder
WORKDIR /src
COPY . .
WORKDIR /src/bench
RUN go mod download && go build -buildvcs=false -o /bench .

FROM alpine:3.23
RUN apk add --no-cache ca-certificates
COPY --from=builder /bench /usr/local/bin/bench
ENTRYPOINT ["bench"]
