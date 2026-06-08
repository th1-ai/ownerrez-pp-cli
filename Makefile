.PHONY: build test lint install clean

build:
	go build -o bin/ownerrez-pp-cli ./cmd/ownerrez-pp-cli

test:
	go test ./...

lint:
	golangci-lint run

install:
	go install ./cmd/ownerrez-pp-cli

clean:
	rm -rf bin/

build-mcp:
	go build -o bin/ownerrez-pp-mcp ./cmd/ownerrez-pp-mcp

install-mcp:
	go install ./cmd/ownerrez-pp-mcp

build-all: build build-mcp
