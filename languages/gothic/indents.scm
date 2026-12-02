; inherits: go

[
  (component_block)
] @indent

(component_block
  "}" @end) @indent

(element
  (tag_start) @start
  (tag_end)? @end) @indent

(element
  (self_closing_tag)) @indent

(element
  (tag_end) @outdent)
