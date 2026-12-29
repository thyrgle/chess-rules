open Position
open Piece

type board = piece PosHashtbl.t

(* Setup is basically a board with a little information tacked on like which pieces are active or dead.
   Note that [Game] keeps track of the move history and status of a game. *)
type setup =
{
  board: board;
  piece_positions: position PieceHashtbl.t;
  active_pieces: PieceSet.t;
  removed_pieces: PieceSet.t;
}

(* Standard chess starting position. *)
val default_setup : setup

(* Get a string representation of *just* the board. See also [show_setup] *)
val show_board : board -> string

(* Get a string representation of the setup. (Board + removed pieces.) *)
val show_setup : setup -> string

(* Check if some coordinate is in the board. *)
val in_board : position -> bool
