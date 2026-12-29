open Position
open Piece

(* Setup is basically a board with a little information tacked on like which pieces are active or dead.
   Note that [Game] keeps track of the move history and status of a game. *)
type setup =
{
  board: piece PosHashtbl.t;
  piece_positions: position PieceHashtbl.t;
  active_pieces: PieceSet.t;
  removed_pieces: PieceSet.t;
}

(* Get a string representation of the setup. *)
val show_setup : setup -> string

(* Check if some coordinate is in the board. *)
val in_board : position -> bool
