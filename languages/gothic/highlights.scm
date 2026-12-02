; inherits: go

(component_declaration
  name: (component_identifier) @function)

(view_keyword) @keyword

[
  (tag_start)
  (tag_end)
  (self_closing_tag)
  (void_element)
] @tag

(attribute
  name: (attribute_name) @tag.attribute)

(attribute
  value: (quoted_attribute_value) @string)

(element_text) @string.special

[
  (expression)
] @function.method

(element_comment) @comment @spell
