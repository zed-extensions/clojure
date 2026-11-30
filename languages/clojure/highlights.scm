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

;; Comments

(comment) @comment

;; Regex
(regex_lit) @string.regex

;; Treat quasiquotation as operators for the purpose of highlighting.

[
 "'"  ;; Quote
 "`"  ;; Syntax-quote
 "~"  ;; Unquote
 "@"  ;; Deref
 "~@" ;; Unquote-splicing
 "^"  ;; Metadata
 "#"  ;; Dispatch
] @operator

;; Fallback for the first symbol in any list. The keyword rule below is
;; intentionally more specific and takes precedence for known special forms.
(list_lit
  .
  (sym_lit) @function.call)

;; Definition forms highlight their head as a keyword and their defined
;; symbol as a function definition.
(list_lit
  .
  (sym_lit) @_head @keyword
  .
  (sym_lit
    name: (sym_name) @function.definition)
  (#any-of? @_head
    "def"
    "defn"
    "defn-"
    "defmacro"
    "defmethod"
    "defrecord"
    "deftest"
    "defprotocol"))

;; Other special forms retain keyword highlighting. Definition forms are
;; intentionally omitted because they are handled by the rule above.
(list_lit
  .
  (sym_lit) @keyword
  (#any-of? @keyword
    "do"
    "defmulti"
    "deftest"
    "deftype"
    "fn"
    "fn*"
    "if"
    "when"
    "let"
    "let*"
    "loop"
    "loop*"
    "recur"
    "throw"
    "try"
    "catch"
    "finally"
    "set!"
    "reset!"
    "new"
    "quote"
    "var"
    "->"
    "->>"
    "cond"
    "cond->"
    "cond->>"))
