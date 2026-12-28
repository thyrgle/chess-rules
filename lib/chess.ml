type position = int * int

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

type color = White | Black
type piece_kind = Pawn | Knight | Bishop | Rook | Queen | King

module PosHash =
  struct
    type t = position
    let equal p1 p2 = p1=p2
    let hash p = 8 * (fst p) + snd p
  end

module PosHashtbl = Hashtbl.Make(PosHash)

type move = {
  to_move: piece;
  dest: move_status;
}
and piece = {
  pos: position;
  color: color;
  kind: piece_kind;
}
and move_status = Clear of position | Blocked | OutOfBounds | Capture of position

module Piece =
  struct
    type t = piece
    let compare p1 p2 =
      match Stdlib.compare p1.color p2.color with
        | 0 -> Stdlib.compare p1.kind p2.kind
        | c -> c
  end

module PieceSet = Set.Make(Piece)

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

module Move =
  struct
    type t = move
    let compare m1 m2 =
      match Stdlib.compare m1.to_move m2.to_move with
        | 0 -> Stdlib.compare m1.dest m2.dest
        | c -> c
  end

module MoveSet = Set.Make(Move)

type board = piece PosHashtbl.t
and game = {
  board: board;
  history: move list;
  turn: color;
  active_pieces: PieceSet.t;
  removed_pieces: PieceSet.t;
}

let show_board (b: board) = ()

let in_board (pos: position) =
  let x = fst pos in
  let y = snd pos in
  (1 <= x) && (x <= 8) && (1 <= y) && (y <= 8)

let safely (g: game) (pos: position): move_status =
  let open PosHashtbl in
  match in_board pos with
  | true -> (match find_opt g.board pos with
    | None -> Clear pos
    | Some piece -> if g.turn = piece.color then Blocked else Capture pos)
  | false -> OutOfBounds
let move_by (at: position) (by: position): position = (fst at + fst by, snd at + snd by)

let diag_dirs = [(1, 1); (~-1, 1); (1, ~-1); (~-1, ~-1)]
let card_dirs = [(1, 0); (0, 1); (~-1, 0); (0, ~-1)]
let dirs = diag_dirs @ card_dirs

let knight_dirs = [(2, 1); (1, 2); (~-2, 1); (1, ~-2); (~-1, 2); (2, ~-1); (~-1, ~-2); (~-2, ~-1)]

let rec map_while (f: position -> move_status) (plist: position list): move_status list =
  match plist with
    | [] -> []
    | p :: ps -> 
      let res = f p in
      match res with
        | Blocked -> []
        | OutOfBounds -> []
        | Capture _ -> [res]
        | Clear _ -> res :: map_while f ps


let board_range = [1; 2; 3; 4; 5; 6; 7]

(* Movement helpers. *)

(* Diagonals *)
let north_east_by (start: position) (mag: int): position = move_by start (mag, mag)
let north_east_unsafe (from: position) = List.map (north_east_by from) board_range
let north_east (g: game) (from: position) = map_while (safely g) (north_east_unsafe from)

let north_west_by (start: position) (mag: int) = move_by start (mag, ~-mag)
let north_west_unsafe (from: position) = List.map (north_east_by from) board_range
let north_west (g: game) (from: position) = map_while (safely g) (north_east_unsafe from)

let south_east_by (start: position) (mag: int) = move_by start (~-mag, mag)
let south_east_unsafe (from: position) = List.map (south_east_by from) board_range
let south_east (g: game) (from: position) = map_while (safely g) (north_east_unsafe from)

let south_west_by (start: position) (mag: int) = move_by start (~-mag, ~-mag)
let south_west_unsafe (from: position) = List.map (south_west_by from) board_range
let south_west (g: game) (from: position) = map_while (safely g) (south_east_unsafe from)

(* Cardinals *)
let north_by (start: position) (mag: int) = move_by start (mag, 0)
let north_unsafe (from: position) = List.map (north_by from) board_range
let north (g: game) (from: position) = map_while (safely g) (north_unsafe from)

let east_by (start: position) (mag: int) = move_by start (0, mag)
let east_unsafe (from: position) = List.map (east_by from) board_range
let east (g: game) (from: position) = map_while (safely g) (east_unsafe from)

let south_by (start: position) (mag: int) = move_by start (0, ~-mag)
let south_unsafe (from: position) = List.map (south_by from) board_range
let south (g: game) (from: position) = map_while (safely g) (south_unsafe from)

let west_by (start: position) (mag: int) = move_by start (~-mag, 0)
let west_unsafe (from: position) = List.map (north_by from) board_range
let west (g: game) (from: position) = map_while (safely g) (west_unsafe from)

let diags (g: game) (at: position) = 
  (north_east g at) @ (south_east g at) @ (south_west g at) @ (north_west g at)
let cards (g: game) (at: position) =
  (north g at) @ (south g at) @ (east g at) @ (west g at)

let en_passant (g: game) (at: position) = []
let up_one (g: game) (at: position) = [safely g (move_by at (1, 0))]
let up_two (g: game) (at: position) = [safely g (move_by at (2, 0))]

let rec status_map (f: position -> move_status) (plist: position list) =
  match plist with
    | [] -> []
    | p :: ps -> 
      let res = f p in
      match res with
        | Blocked -> status_map f ps
        | _ -> res :: status_map f ps 

let rec movify (piece: piece) (statuses: move_status list) =
  match statuses with
  | [] -> []
  | p::ps -> {to_move=piece; dest=p} :: movify piece ps

let pawn_moves (g: game) (piece: piece) = movify piece ((en_passant g piece.pos) @ (up_two g piece.pos) @ (up_one g piece.pos))
let king_moves (g: game) (piece: piece) = movify piece (status_map (Fun.compose (safely g) (move_by piece.pos)) dirs)
let bishop_moves (g: game) (piece: piece) = movify piece (diags g piece.pos)
let knight_moves (g: game) (piece: piece) = movify piece []
let rook_moves (g: game) (piece: piece) = movify piece (cards g piece.pos)
let queen_moves (g: game) (piece: piece) = movify piece ((diags g piece.pos) @ (cards g piece.pos))

let destatus (m: move_status): position option = match m with
  | Clear pos -> Some pos
  | Capture pos ->  Some pos
  | _ -> None (* Should not be possible. *)

(* Gets possible valid moves for a particular piece. *)
let piece_moves (g: game) (piece: piece): move list =
  match piece.kind with
    | Pawn -> pawn_moves g piece
    | Knight -> knight_moves g piece
    | Bishop ->  bishop_moves g piece
    | Rook -> rook_moves g piece
    | Queen -> queen_moves g piece
    | King -> king_moves g piece
    

(* Gets a list of all available moves in the current state of a game. *)
let moves (g: game): move list =
  let open List in
  concat (map (piece_moves g) (PieceSet.to_list g.active_pieces))

(* Check if a move is valid. *)
let is_valid_move (g: game) (mv: move): bool =
  if mv.to_move.color = g.turn then
    match (piece_moves g mv.to_move) with
      | [] -> false
      | moves -> List.mem mv moves
  else false

let flip turn = match turn with
  | White -> Black
  | Black -> White

let unsafe_move (g: game) (mv: move): game =
  let open PosHashtbl in
  let b = copy g.board in
  match mv.dest with
    | Clear pos -> remove b pos;
        add b pos mv.to_move;
        {g with board=b; history=g.history @ [mv]; turn=flip g.turn}
    | Capture pos ->
        let taken = find b pos in
        remove b pos;
        add b pos mv.to_move;
        {
         board=b; 
         history=g.history @ [mv];
         active_pieces=PieceSet.remove taken g.active_pieces;
         removed_pieces=PieceSet.add taken g.removed_pieces;
         turn=flip g.turn
        }
    | _ -> g

(* Returns a new board with the piece moved. *)
let move (g: game) (mv: move): game option =
  if is_valid_move g mv then Some (unsafe_move g mv) else None
