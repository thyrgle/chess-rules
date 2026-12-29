open Position
open Piece

type setup =
{
  board: piece PosHashtbl.t;
  piece_positions: position PieceHashtbl.t;
  active_pieces: PieceSet.t;
  removed_pieces: PieceSet.t;
}

val show_setup : setup -> string
val in_board : position -> bool
