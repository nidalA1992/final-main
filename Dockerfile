FROM golang:1.25.4

WORKDIR /app

COPY . .

RUN go mod tidy

RUN CGO_ENABLE=0 GOOS=linux GOARCH=amd64 go build -o /main ./...

CMD ["/main"]

