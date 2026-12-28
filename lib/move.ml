open Position
open Piece

type move_status = Clear of position | Blocked | OutOfBounds | Capture of position

type move = {
  piece: Piece.piece;
  from: position;
  dest: move_status;
}

module Move =
  struct
    type t = move
    let compare m1 m2 =
      match Stdlib.compare m1.piece m2.piece with
        | 0 -> Stdlib.compare m1.dest m2.dest
        | c -> c
  end

module MoveSet = Set.Make(Move)
