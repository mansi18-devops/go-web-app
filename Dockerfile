FROM --platform=linux/amd64 golang:1.22.5 AS base

WORKDIR /app

COPY go.mod .
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o main .

# Final stage as distroless image

FROM --platform=linux/amd64 gcr.io/distroless/base-debian12

COPY --from=base /app/main .
COPY --from=base /app/static ./static

EXPOSE 8080
CMD ["./main"]