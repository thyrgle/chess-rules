open Position
open Piece

type setup =
{
  board: piece PosHashtbl.t;
  piece_positions: position PieceHashtbl.t;
  active_pieces: PieceSet.t;
  removed_pieces: PieceSet.t;
}

let show_setup (b: setup) =
  for i = 1 to 8 do
    (for j = 1 to 8 do 
      ()
    done);
    print_endline ""
  done

let in_board (pos: position) =
  let r = fst pos in
  let c = snd pos in
  (1 <= r) && (r <= 8) && (1 <= c) && (c <= 8)
