open Position

(* Color of the piece. *)
type color = White | Black

(* Switch from White -> Black and Black -> White. *)
val flip : color -> color

(* The kind of piece. Note: Somethimes a pawn is not considered a piece. We consider it a piece. *)
type piece_kind = Pawn | Knight | Bishop | Rook | Queen | King

(* A piece is a type of piece with a color. *)
type piece = {
  color : color;
  kind : piece_kind;
  position : position option;
}

val show_piece : piece -> string

(* A Set of pieces. Follows the Set.Make(...) signature closely. *)
module PieceSet : sig
  type t
  val empty : t
  val add : piece -> t -> t
  val singleton : piece -> t
  val remove : piece -> t -> t
  val union : t -> t -> t
  val inter : t -> t -> t
  val disjoint : t -> t -> bool
  val diff : t -> t -> t
  val cardinal : t -> int

  (** Elements *)
  val elements : t -> piece list
  val min_elt : t -> piece
  val min_elt_opt : t -> piece option
  val max_elt : t -> piece
  val max_elt_opt : t -> piece option
  val choose : t -> piece
  val choose_opt : t -> piece option

  (** Searching *)
  val find : piece -> t -> piece
  val find_opt : piece -> t -> piece option
  val find_first : (piece -> bool) -> t -> piece
  val find_first_opt : (piece -> bool) -> t -> piece option
  val find_last : (piece -> bool) -> t -> piece
  val find_last_opt : (piece -> bool) -> t -> piece option

  (** Traversing *)
  val iter : (piece -> unit) -> t -> unit
  val fold : (piece -> 'acc -> 'acc) -> t -> 'acc -> 'acc

  (** Transforming *)
  val map : (piece -> piece) -> t -> t
  val filter : (piece -> bool) -> t -> t
  val filter_map : (piece -> piece option) -> t -> t
  val partition : (piece -> bool) -> t -> t * t
  val split : piece -> t -> t * bool * t

  (** Predicates and comparisons *)
  val is_empty : t -> bool
  val mem : piece -> t -> bool
  val equal : t -> t -> bool
  val compare : t -> t -> int
  val subset : t -> t -> bool
  val for_all : (piece -> bool) -> t -> bool
  val exists : (piece -> bool) -> t -> bool

  (** Converting *)
  val to_list : t -> piece list
  val of_list : piece list -> t
  val to_seq_from : piece -> t -> piece Seq.t
  val to_seq : t -> piece Seq.t
  val to_rev_seq : t -> piece Seq.t
  val add_seq : piece Seq.t -> t -> t
  val of_seq : piece Seq.t -> t
end

module PieceHashtbl : sig
  type 'a t
  val create : int -> 'a t
  val clear : 'a t -> unit
  val reset : 'a t -> unit
  val copy : 'a t -> 'a t
  val add : 'a t -> piece -> 'a -> unit
  val remove : 'a t -> piece -> unit
  val find_and_remove : 'a t -> piece -> 'a option
  val find : 'a t -> piece -> 'a
  val find_opt : 'a t -> piece -> 'a option
  val find_all : 'a t -> piece -> 'a list
  val replace : 'a t -> piece -> 'a -> unit
  val find_and_replace : 'a t -> piece -> 'a -> 'a option
  val mem : 'a t -> piece -> bool
  val iter : (piece -> 'a -> unit) -> 'a t -> unit
  val filter_map_inplace : (piece -> 'a -> 'a option) -> 'a t -> unit
  val fold : (piece -> 'a -> 'acc -> 'acc) -> 'a t -> 'acc -> 'acc
  val length : 'a t -> int
  val stats : 'a t -> Hashtbl.statistics
  val to_seq : 'a t -> (piece * 'a) Seq.t
  val to_seq_keys : 'a t -> piece Seq.t
  val to_seq_values : 'a t -> 'a Seq.t
  val add_seq : 'a t -> (piece * 'a) Seq.t -> unit
  val replace_seq : 'a t -> (piece * 'a) Seq.t -> unit
  val of_seq : (piece * 'a) Seq.t -> 'a t
end
