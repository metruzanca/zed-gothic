# zed-gothic

Gothic language support for [Zed](https://zed.dev).

This extension adds:

- tree-sitter syntax highlighting for `.gth` files
- bracket matching, indentation, and outline support
- the Gothic language server through `gothic lsp`

Install the language server with:

```sh
go install github.com/metruzanca/gothic/cmd/gothic@latest
```

The binary must be on `PATH`, or set an explicit path:

```json
{
  "lsp": {
    "gothic": {
      "binary": {
        "path": "/home/you/.local/bin/gothic",
        "arguments": ["lsp"]
      }
    }
  }
}
```
