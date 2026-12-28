type position = int * int

module PosHash =
  struct
    type t = position
    let equal p1 p2 = p1=p2
    let hash p = 8 * (fst p) + snd p
  end

module PosHashtbl = Hashtbl.Make(PosHash)

(* Shorthand for various board squares. *)
let a1: position = (1, 1)
let a2: position = (1, 2)
let a3: position = (1, 3)
let a4: position = (1, 4)
let a5: position = (1, 5)
let a6: position = (1, 6)
let a7: position = (1, 7)
let a8: position = (1, 8)

let b1: position = (2, 1)
let b2: position = (2, 2)
let b3: position = (2, 3)
let b4: position = (2, 4)
let b5: position = (2, 5)
let b6: position = (2, 6)
let b7: position = (2, 7)
let b8: position = (2, 8)

let c1: position = (3, 1)
let c2: position = (3, 2)
let c3: position = (3, 3)
let c4: position = (3, 4)
let c5: position = (3, 5)
let c6: position = (3, 6)
let c7: position = (3, 7)
let c8: position = (3, 8)

let d1: position = (4, 1)
let d2: position = (4, 2)
let d3: position = (4, 3)
let d4: position = (4, 4)
let d5: position = (4, 5)
let d6: position = (4, 6)
let d7: position = (4, 7)
let d8: position = (4, 8)

let e1: position = (5, 1)
let e2: position = (5, 2)
let e3: position = (5, 3)
let e4: position = (5, 4)
let e5: position = (5, 5)
let e6: position = (5, 6)
let e7: position = (5, 7)
let e8: position = (5, 8)

let f1: position = (6, 1)
let f2: position = (6, 2)
let f3: position = (6, 3)
let f4: position = (6, 4)
let f5: position = (6, 5)
let f6: position = (6, 6)
let f7: position = (6, 7)
let f8: position = (6, 8)

let g1: position = (7, 1)
let g2: position = (7, 2)
let g3: position = (7, 3)
let g4: position = (7, 4)
let g5: position = (7, 5)
let g6: position = (7, 6)
let g7: position = (7, 7)
let g8: position = (7, 8)

let h1: position = (8, 1)
let h2: position = (8, 2)
let h3: position = (8, 3)
let h4: position = (8, 4)
let h5: position = (8, 5)
let h6: position = (8, 6)
let h7: position = (8, 7)
let h8: position = (8, 8)