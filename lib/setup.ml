open Position
open Piece

type board = piece PosHashtbl.t

type setup =
{
  board: board;
  piece_positions: position PieceHashtbl.t;
  active_pieces: PieceSet.t;
  removed_pieces: PieceSet.t;
}

let end_color = "\033[0m"

let color (row: int) (col: int): string =
  match (row + col) mod 2 with
  | 0 -> "\033[48;2;0;0;0m"
  | _ -> "\033[48;2;255;255;255m"

let show_board (b: board): string =
  let res = ref "" in
  for i = 1 to 8 do
    (for j = 1 to 8 do
      res := !res ^ color i j;
      match PosHashtbl.find_opt b (i, j) with
        | None -> res := !res ^ " "
        | Some piece -> res := !res ^ show_piece piece;
      res := !res ^ end_color;
    done);
  done;
  !res

let show_setup (s: setup): string =
  let res = ref @@ show_board s.board in
  (* TODO Also have a line that shows removed pieces! *)
  !res

let default_board_list = [
  (* WHite pieces *)
  (White, Rook, a1); (White, Knight, b1); (White, Bishop, c1); (White, Queen, d1);
  (White, King, e1); (White, Bishop, f1); (White, Knight, g1); (White, Rook, h1);
  (White, Pawn, a2); (White, Pawn, b2); (White, Pawn, c2); (White, Pawn, d2);
  (White, Pawn, e2); (White, Pawn, f2); (White, Pawn, g2); (White, Pawn, h2);

  (* Black pieces *)
  (Black, Rook, a8); (Black, Knight, b8); (Black, Bishop, c8); (Black, Queen, d8);
  (Black, King, e8); (Black, Bishop, f8); (Black, Knight, g8); (Black, Rook, h8);
  (Black, Pawn, a7); (Black, Pawn, b7); (Black, Pawn, c7); (Black, Pawn, d7);
  (Black, Pawn, e7); (Black, Pawn, f7); (Black, Pawn, g7); (Black, Pawn, h7);
]

let triple_to_pair (lst: (color * piece_kind * position) list): (piece * position) list =
  List.map (fun (c, k, p) -> ({color=c; kind=k}, p)) lst

let map_proj (lst: ('a * 'b) list): 'a list =
  List.map (fun (a, b) -> a) lst

let rec piece_set_of_list (lst: piece list): PieceSet.t =
  let open PieceSet in
  match lst with
    | [] -> empty
    | (x::xs) -> add x (piece_set_of_list xs)

let to_setup (lst: (color * piece_kind * position) list): setup =
  let open PosHashtbl in
  let open PieceSet in
  let pairs = triple_to_pair lst in
  let pieces = piece_set_of_list @@ map_proj pairs in
  let board = create (8 * 8) in
  let positions: position PieceHashtbl.t = PieceHashtbl.create (8 * 4) in
  let removed = empty in
  let add_pos ps (piece, pos) = PieceHashtbl.add ps piece pos in
  let pop_brd b (piece, pos) = PosHashtbl.add b pos piece in
  List.iter (pop_brd board) pairs;
  List.iter (add_pos positions) pairs;
  { board=board; piece_positions=positions; active_pieces=pieces; removed_pieces=removed }

let default_setup = to_setup default_board_list

let in_board (pos: position) =
  let r = fst pos in
  let c = snd pos in
  (1 <= r) && (r <= 8) && (1 <= c) && (c <= 8)
