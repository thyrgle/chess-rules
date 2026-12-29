open Setup
open Move
open Piece
open Position

type game = {
  setup: setup;
  history: move list;
  turn: color;
}

val piece_moves : game -> piece -> position -> move list
val moves : game -> move list
val is_valid_move : game -> move -> bool

val move : game -> move -> game option
