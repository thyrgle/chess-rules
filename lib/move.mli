open Piece
open Position

type move_status = Clear of position | Capture of position | OutOfBounds | Blocked
type move = {
  piece : piece;
  from : position;
  dest : move_status;
}

module MoveSet : sig
  type t
  val empty : t
  val add : move -> t -> t
  val singleton : move -> t
  val remove : move -> t -> t
  val union : t -> t -> t
  val inter : t -> t -> t
  val disjoint : t -> t -> bool
  val diff : t -> t -> t
  val cardinal : t -> int

  (** Elements *)
  val elements : t -> move list
  val min_elt : t -> move
  val min_elt_opt : t -> move option
  val max_elt : t -> move
  val max_elt_opt : t -> move option
  val choose : t -> move
  val choose_opt : t -> move option

  (** Searching *)
  val find : move -> t -> move
  val find_opt : move -> t -> move option
  val find_first : (move -> bool) -> t -> move
  val find_first_opt : (move -> bool) -> t -> move option
  val find_last : (move -> bool) -> t -> move
  val find_last_opt : (move -> bool) -> t -> move option

  (** Traversing *)
  val iter : (move -> unit) -> t -> unit
  val fold : (move -> 'acc -> 'acc) -> t -> 'acc -> 'acc

  (** Transforming *)
  val map : (move -> move) -> t -> t
  val filter : (move -> bool) -> t -> t
  val filter_map : (move -> move option) -> t -> t
  val partition : (move -> bool) -> t -> t * t
  val split : move -> t -> t * bool * t

  (** Predicates and comparisons *)
  val is_empty : t -> bool
  val mem : move -> t -> bool
  val equal : t -> t -> bool
  val compare : t -> t -> int
  val subset : t -> t -> bool
  val for_all : (move -> bool) -> t -> bool
  val exists : (move -> bool) -> t -> bool

  (** Converting *)
  val to_list : t -> move list
  val of_list : move list -> t
  val to_seq_from : move -> t -> move Seq.t
  val to_seq : t -> move Seq.t
  val to_rev_seq : t -> move Seq.t
  val add_seq : move Seq.t -> t -> t
  val of_seq : move Seq.t -> t
end
