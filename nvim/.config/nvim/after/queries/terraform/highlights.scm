; ; extends
; ; Custom Terraform highlighting improvements for better visual distinction
;
; ; Block types (resource, variable, output, etc.) - make them stand out
; (block
;   (identifier) @keyword.type
;   (#any-of? @keyword.type "resource" "data" "variable" "output" "locals" "module" "provider" "terraform"))
;
; ; Resource/data type names (e.g., "aws_instance" in resource "aws_instance")
; (block
;   (identifier)
;   (string_lit
;     (quoted_template_start)
;     (template_literal) @type
;     (quoted_template_end)))
;
; ; Attribute keys in blocks - distinct from values
; (attribute
;   (identifier) @property)
;
; ; Variable references (var.*, data.*, local.*, module.*)
; (variable_expr
;   (identifier) @variable.builtin
;   (#any-of? @variable.builtin "var" "data" "local" "module" "path" "terraform"))
;
; ; Member access after variable references
; (get_attr
;   (identifier) @variable.member)
;
; ; Function calls - make them distinct
; (function_call
;   (identifier) @function.builtin)
;
; ; String values - keep them as strings
; (quoted_template_start) @string.delimiter
; (quoted_template_end) @string.delimiter
; (template_literal) @string
;
; ; Numbers should be distinct
; (numeric_lit) @number
;
; ; Booleans
; (bool_lit) @boolean
;
; ; null
; (null_lit) @constant.builtin
;
; ; Operators
; [
;   "="
;   "=="
;   "!="
;   "<"
;   ">"
;   "<="
;   ">="
;   "+"
;   "-"
;   "*"
;   "/"
;   "%"
;   "&&"
;   "||"
;   "!"
; ] @operator
;
; ; Make interpolations stand out
; (template_interpolation_start) @punctuation.special
; (template_interpolation_end) @punctuation.special
