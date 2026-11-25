---
name: go
description: Go development conventions for package layout, error handling, concurrency, testing, and idiomatic code.
---

# Go

## Conventions

- **Explicit error handling**: Wrap errors with context (`fmt.Errorf("...: %w", err)`); never silently discard errors.
- **Context propagation**: Pass `context.Context` as the first parameter for I/O, RPC, and cancellable work.
- **Small interfaces**: Define interfaces at the consumer side with only the methods needed.
- **Structured concurrency**: Ensure every goroutine has a clear cancellation/shutdown path and no leaks.
- **Standard tooling**: Run `go test ./...` (with `-race` when touching concurrency) and `go vet ./...` as part of verification.
