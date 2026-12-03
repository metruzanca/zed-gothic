; Go queries copied from Zed's built-in Go grammar.
; Zed does not merge `; inherits: go` for extension languages.

(function_declaration
  body: (_
    "{"
    (_)* @function.inside
    "}")) @function.around

(method_declaration
  body: (_
    "{"
    (_)* @function.inside
    "}")) @function.around

(type_declaration
  (type_spec
    (struct_type
      (field_declaration_list
        ("{"
          (_)* @class.inside
          "}")?)))) @class.around

(type_declaration
  (type_spec
    (interface_type
      (_)* @class.inside))) @class.around

(type_declaration) @class.around

(comment)+ @comment.around

(component_declaration) @function.around

(component_block
  "{" @function.inside) @function.inside
