; Go queries copied from Zed's built-in Go grammar.
; Zed does not merge `; inherits: go` for extension languages.

("(" @open
  ")" @close)

("[" @open
  "]" @close)

("{" @open
  "}" @close)

(("\"" @open
  "\"" @close)
  (#set! rainbow.exclude))

(("`" @open
  "`" @close)
  (#set! rainbow.exclude))

((rune_literal) @open @close
  (#set! rainbow.exclude))

("<" @open "/>" @close)
("</" @open ">" @close)
("<" @open ">" @close)
