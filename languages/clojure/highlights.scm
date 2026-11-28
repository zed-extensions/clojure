;; Literals

(num_lit) @number

[
  (char_lit)
  (str_lit)
] @string

[
 (bool_lit)
 (nil_lit)
] @constant.builtin

(kwd_lit) @constant

;; Treat quasiquotation as operators for the purpose of highlighting.

[
 "'"
 "`"
 "~"
 "@"
 "~@"
] @operator


(list_lit
  .
  (sym_lit) @function)

(list_lit
  .
  (sym_lit) @keyword
  (#match? @keyword
    "^(do|if|let|var|fn|fn*|loop*|recur|throw|try|catch|finally|set!|new|quote|->|->>)$"
    ))

;; Comments must be highlighted after the rules above. Both #_ and
;; (comment ...) contain regular forms, so this lets the enclosing comment
;; capture take precedence over captures produced for their contents.
(comment) @comment
(dis_expr) @comment

(list_lit
  .
  (sym_lit) @_head
  (#eq? @_head "comment")) @comment
