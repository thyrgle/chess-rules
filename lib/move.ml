open Position
open Piece

type move_status = Clear of position | Capture of position | OutOfBounds | Blocked

type move = {
  piece: Piece.piece;
  from: position;
  dest: move_status;
}

module MoveSet = Set.Make(struct
  type t = move
  let compare m1 m2 =
    match Stdlib.compare m1.piece m2.piece with
      | 0 -> Stdlib.compare m1.dest m2.dest
      | c -> c
end)
