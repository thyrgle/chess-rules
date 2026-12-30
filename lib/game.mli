open Setup
open Piece
open Position

(** Whether the game is over or not. Also, keeps track of check) *)
type status = 
  | Playing 
  | Promoting of position 
  | Check of color 
  | Checkmate of color 
  | Draw

type move_status = Clear of position | Capture of position | OutOfBounds | Blocked

(** Datastructure corresponding to a move: you move a piece from one spot to a destination. (Note: [dest] is a
    [move_status] because you might capture a piece while moving. *)
type move = {
  (** The piece to move. *)
  piece : piece;
  (** The position of that piece. *)
  from: position;
  (** The position to move the piece to, also keep track if it captured anything. *)
  dest : move_status;
}

type game = {
  (** Essentially the board with a couple additional features including keeping track of remoed pieces. *)
  setup: setup;
  (** List of all the moves made in the game. *)
  history: move list;
  (** Who can currently make a move. *)
  turn: color;
  (** Whether the game is still playing or ended, also keeps track of whether a side is in check. *)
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

(* Makes a game with typical default configurations for plain old chess. *)
val mk_game : ?turn:color -> ?history:move list -> ?setup:setup -> unit -> game
