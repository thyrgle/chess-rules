open Setup
open Move
open Piece
open Position

type status = Win | Loss | Draw | Playing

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
