FROM --platform=$BUILDPLATFORM golang:1.27-alpine AS build

ARG TARGETOS
ARG TARGETARCH

WORKDIR /usr/src/rds_exporter

COPY go.mod go.sum ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -trimpath \
    -ldflags="-s -w -X github.com/prometheus/common/version.Version=$(cat VERSION)" \
    -o /rds_exporter .

FROM gcr.io/distroless/static:nonroot

COPY --from=build /rds_exporter /bin/rds_exporter
# COPY config.yml           /etc/rds_exporter/config.yml

EXPOSE      9042
ENTRYPOINT  [ "/bin/rds_exporter", "--config.file=/etc/rds_exporter/config.yml" ]
