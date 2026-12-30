open Position
open Piece
open Setup

type status = 
  | Playing 
  | Promoting of position
  | Check of color 
  | Checkmate of color 
  | Draw

type move_status = 
  | Clear of position
  | Capture of piece
  | OutOfBounds 
  | Blocked

type move = {
  piece: piece;
  dest: move_status;
}

type game = {
  setup: setup;
  history: move list;
  turn: color;
  status: status;
}

let rec map_while (f: position -> move_status) (plist: position list): move_status list =
  match plist with
    | [] -> []
    | p :: ps -> 
      let res = f p in
      match res with
        | Blocked -> []
        | OutOfBounds -> []
        | Capture _ -> [res]
        | Clear _ -> res :: map_while f ps

let rec status_map (f: position -> move_status) (plist: position list) =
  match plist with
    | [] -> []
    | p :: ps -> 
      let res = f p in
      match res with
        | Blocked -> status_map f ps
        | _ -> res :: status_map f ps

(* Check if a position can be occupied. *)
let safely (g: game) (pos: position): move_status =
  let open PosHashtbl in
  match in_board pos with
  | true -> (match find_opt g.setup.board pos with
    | None -> Clear pos
    | Some piece -> if g.turn = piece.color then Blocked else Capture piece)
  | false -> OutOfBounds
let move_by (at: position) (by: position): position = (fst at + fst by, snd at + snd by)

(* Various movement patterns. *)
let diag_dirs = [(1, 1); (~-1, 1); (1, ~-1); (~-1, ~-1)]
let card_dirs = [(1, 0); (0, 1); (~-1, 0); (0, ~-1)]
let dirs = diag_dirs @ card_dirs
let knight_jumps = [(2, 1); (1, 2); (~-2, 1); (1, ~-2); (~-1, 2); (2, ~-1); (~-1, ~-2); (~-2, ~-1)]

let board_range = [1; 2; 3; 4; 5; 6; 7]

(* Movement helpers. *)

(* Diagonals *)
let north_east_by (start: position) (mag: int): position = move_by start (mag, mag)
let north_east_unsafe (from: position) = List.map (north_east_by from) board_range
let north_east (g: game) (from: position) = map_while (safely g) (north_east_unsafe from)

let north_west_by (start: position) (mag: int) = move_by start (mag, ~-mag)
let north_west_unsafe (from: position) = List.map (north_east_by from) board_range
let north_west (g: game) (from: position) = map_while (safely g) (north_east_unsafe from)

let south_east_by (start: position) (mag: int) = move_by start (~-mag, mag)
let south_east_unsafe (from: position) = List.map (south_east_by from) board_range
let south_east (g: game) (from: position) = map_while (safely g) (north_east_unsafe from)

let south_west_by (start: position) (mag: int) = move_by start (~-mag, ~-mag)
let south_west_unsafe (from: position) = List.map (south_west_by from) board_range
let south_west (g: game) (from: position) = map_while (safely g) (south_east_unsafe from)

(* Cardinals *)
let north_by (start: position) (mag: int) = move_by start (mag, 0)
let north_unsafe (from: position) = List.map (north_by from) board_range
let north (g: game) (from: position) = map_while (safely g) (north_unsafe from)

let east_by (start: position) (mag: int) = move_by start (0, mag)
let east_unsafe (from: position) = List.map (east_by from) board_range
let east (g: game) (from: position) = map_while (safely g) (east_unsafe from)

let south_by (start: position) (mag: int) = move_by start (0, ~-mag)
let south_unsafe (from: position) = List.map (south_by from) board_range
let south (g: game) (from: position) = map_while (safely g) (south_unsafe from)

let west_by (start: position) (mag: int) = move_by start (~-mag, 0)
let west_unsafe (from: position) = List.map (north_by from) board_range
let west (g: game) (from: position) = map_while (safely g) (west_unsafe from)

let diags (g: game) (at: position) = 
  (north_east g at) @ (south_east g at) @ (south_west g at) @ (north_west g at)
let cards (g: game) (at: position) =
  (north g at) @ (south g at) @ (east g at) @ (west g at)

let en_passant (g: game) (at: position) = []
let up_one (g: game) (at: position) = [safely g (move_by at (1, 0))]
let up_two (g: game) (at: position) = [safely g (move_by at (2, 0))]

let rec lift (piece: piece) (at: position) (statuses: move_status list) =
  match statuses with
  | [] -> []
  | p::ps -> {piece=piece; dest=p} :: lift piece at ps

let pawn_moves (g: game) (piece: piece) =
  match piece.position with
    | None -> []
    | Some at -> lift piece at ((en_passant g at) @ (up_two g at) @ (up_one g at))
let king_moves (g: game) (piece: piece) =
  match piece.position with
    | None -> []
    | Some at -> lift piece at (status_map (Fun.compose (safely g) (move_by at)) dirs)
let bishop_moves (g: game) (piece: piece) =
  match piece.position with
    | None -> []
    | Some at -> lift piece at (diags g at)
let knight_moves (g: game) (piece: piece) =
  match piece.position with
    | None -> []
    | Some at -> lift piece at (status_map (Fun.compose (safely g) (move_by at)) knight_jumps)
let rook_moves (g: game) (piece: piece) =
  match piece.position with
    | None -> []
    | Some at -> lift piece at (cards g at)
let queen_moves (g: game) (piece: piece) =
  match piece.position with
    | None -> []
    | Some at -> lift piece at ((diags g at) @ (cards g at))

(* Gets possible valid moves for a particular piece. *)
let piece_moves (g: game) (piece: piece): move list =
  match piece.kind with
    | Pawn -> pawn_moves g piece
    | Knight -> knight_moves g piece
    | Bishop ->  bishop_moves g piece
    | Rook -> rook_moves g piece
    | Queen -> queen_moves g piece
    | King -> king_moves g piece

(* Determine if a piece at a position is attacking another piece at the [target_pos]. *)
let attacking (g: game) (attacker: piece) (target: piece): bool =
  let open PosHashtbl in
  let attacker_moves = piece_moves g attacker in
  if List.mem {piece=attacker; dest=Capture target} attacker_moves then true else false

(* Gets a list of all available moves in the current state of a game. *)
let moves (g: game): move list =
  let open List in
  let ap = g.setup.active_pieces in
  concat (map (fun p -> piece_moves g p) (PieceSet.to_list ap))

(* Check if a move is valid. *)
let is_valid_move (g: game) (mv: move): bool =
  let open PieceHashtbl in
  if mv.piece.color = g.turn then
    match (piece_moves g mv.piece) with
      | [] -> false
      | moves -> List.mem mv moves
  else false

(* Internally used to move. Essentially allows something to be moved anywhere in the board regardless of
   occupation status. *)
let unsafe_move (g: game) (mv: move): game =
  let b = PosHashtbl.copy g.setup.board in
  let pp = PieceHashtbl.copy g.setup.piece_positions in
  match mv.dest with
    | Clear pos -> PosHashtbl.remove b pos;
        PosHashtbl.add b pos mv.piece;
        (* TODO Compute status of game. *)
        {g with setup={g.setup with board=b}; history=g.history @ [mv]; turn=flip g.turn}
    | Capture piece ->
        PieceHashtbl.remove pp piece;
        PosHashtbl.remove b (Option.get piece.position);
        (*TODO Check this more thoroughly. *)
        PosHashtbl.add b (Option.get piece.position) mv.piece;
        {
         g with
         setup={
           board=b;
           removed_pieces=PieceSet.add piece g.setup.removed_pieces;
           active_pieces=PieceSet.remove piece g.setup.active_pieces;
           piece_positions=pp;
         };
         history=g.history @ [mv];
         turn=flip g.turn
        }
    | _ -> g

(* Returns a new board with the piece moved. *)
let move (g: game) (mv: move): game option =
  if is_valid_move g mv then Some (unsafe_move g mv) else None

module MoveSet = Set.Make(struct
  type t = move
  let compare m1 m2 =
    match Stdlib.compare m1.piece m2.piece with
      | 0 -> Stdlib.compare m1.dest m2.dest
      | c -> c
end)

let mk_game ?(turn=White) ?(history=[]) ?(setup=default_setup) (): game =
  {
    setup=setup;
    history=history;
    turn=turn;
    (* TODO: Should compute this if player makes a game that is already over for some reason. *)
    status=Playing;
  }
