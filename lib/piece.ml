open Position

type color = White | Black

let flip (c: color) = match c with
  | White -> Black
  | Black -> White

let enumerate_color (c: color) = match c with
  | White -> 0
  | Black -> 1

type piece_kind = Pawn | Knight | Bishop | Rook | Queen | King

let enumerate_kind (k: piece_kind) = match k with
  | Pawn -> 0
  | Knight -> 1
  | Bishop -> 2
  | Rook -> 3
  | Queen -> 4
  | King -> 5

type piece = {
  color: color;
  kind: piece_kind;
  (* May be removed in which case the position is None. *)
  position: position option;
}

let compare p1 p2 =
  match Stdlib.compare p1.color p2.color with
    | 0 -> Stdlib.compare p1.kind p2.kind
    | c -> c

let show_piece (p: piece) =
  match p.color with
    | White ->
      (match p.kind with
         | Pawn -> "♙"
         | Knight -> "♘"
         | Bishop -> "♗"
         | Rook -> "♖"
         | Queen -> "♕"
         | King -> "♔")
    | Black ->
      (match p.kind with
         | Pawn -> "♟"
         | Knight -> "♞"
         | Bishop -> "♝"
         | Rook -> "♜"
         | Queen -> "♛"
         | King -> "♚")

module PieceSet = Set.Make(struct
  type t = piece
  let compare = compare
end)

module PieceHash =
struct
  type t = piece
  let equal p1 p2 = (p1.color=p2.color) && (p1.kind = p2.kind)
  (* Essentially just give a number to each piece and add a large number (8) if the color is black and do not add
     otherwise. *)
  let hash p = (enumerate_kind p.kind) + 8 * (enumerate_color p.color)
end

module PieceHashtbl = Hashtbl.Make(PieceHash)
