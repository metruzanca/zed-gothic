; Go queries copied from Zed's built-in Go grammar.
; Zed does not merge `; inherits: go` for extension languages.

[
  (assignment_statement)
  (call_expression)
  (selector_expression)
] @indent

(_
  "["
  "]" @end) @indent

(_
  "{"
  "}" @end) @indent

(_
  "("
  ")" @end) @indent

(component_block) @indent

(component_block
  "}" @end) @indent

(element
  (tag_start) @start
  (tag_end)? @end) @indent
