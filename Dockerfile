FROM golang:1.21 AS builder
WORKDIR /app
COPY . .
RUN go build -o parcel-tracker .

FROM debian:bookworm-slim
WORKDIR /app
COPY --from=builder /app/parcel-tracker .
CMD ["./parcel-tracker"]