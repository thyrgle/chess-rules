open Setup
open Piece
open Position

(** Whether the game is over or not. Also, keeps track of check) *)
type status = Playing | Check of color | Checkmate of color | Draw

type move_status = Clear of position | Capture of position | OutOfBounds | Blocked

(** Datastructure corresponding to a move: you move a piece from one spot to a destination. (Note: [dest] is a
    [move_status] because you might capture a piece while moving. *)
type move = {
  piece : piece;
  from: position;
  dest : move_status;
}

type game = {
  setup: setup;
  history: move list;
  turn: color;
  status: status;
}

(* Get what moves are available for that piece at that position. *)
val piece_moves : game -> piece -> position -> move list

(* Get all available moves for the current player. *)
val moves : game -> move list

(* Check if a move is valid or not. *)
val is_valid_move : game -> move -> bool

(* Actually make a move in a game and return a new game that is the old game after the move. *)
val move : game -> move -> game option
