(lang dune 3.25)

(name chess-rules)

(generate_opam_files true)

(source
 (github thyrgle/chess-rules))

(authors "Christopher Sumnicht <csumnicht@berkeley.edu>")

(maintainers "Christopher Sumnicht <csumnicht@berkeley.edu>")

(license Apache-2.0)

(documentation https://url/to/documentation)

(package
 (name chess-rules)
 (synopsis "A short synopsis")
 (description "A longer description")
 (depends 
   (ocaml (>= 5.0.0))
   (alcotest (and (>= 1.9.0) :with-test)))
 (tags
  ("chess")))

; See the complete stanza docs at https://dune.readthedocs.io/en/stable/reference/dune-project/index.html
