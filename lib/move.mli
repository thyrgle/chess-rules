open Piece
open Position

type move_status = Clear of position | Capture of position | OutOfBounds | Blocked
type move = {
  piece : piece;
  from : position;
  dest : move_status;
}

module MoveSet : sig
end
