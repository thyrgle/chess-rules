(** Commonly used terms for each position. *)

type position = int * int
 
(** Sorted by row *)
val a1 : position
val a2 : position
val a3 : position
val a4 : position
val a5 : position
val a6 : position
val a7 : position
val a8 : position

val b1 : position
val b2 : position
val b3 : position
val b4 : position
val b5 : position
val b6 : position
val b7 : position
val b8 : position

val c1 : position
val c2 : position
val c3 : position
val c4 : position
val c5 : position
val c6 : position
val c7 : position
val c8 : position

val d1 : position
val d2 : position
val d3 : position
val d4 : position
val d5 : position
val d6 : position
val d7 : position
val d8 : position

val e1 : position
val e2 : position
val e3 : position
val e4 : position
val e5 : position
val e6 : position
val e7 : position
val e8 : position

val f1 : position
val f2 : position
val f3 : position
val f4 : position
val f5 : position
val f6 : position
val f7 : position
val f8 : position

val g1 : position
val g2 : position
val g3 : position
val g4 : position
val g5 : position
val g6 : position
val g7 : position
val g8 : position

val h1 : position
val h2 : position
val h3 : position
val h4 : position
val h5 : position
val h6 : position
val h7 : position
val h8 : position


module PosHashtbl : sig
  type !'a t
  val create : int -> 'a t
  val clear : 'a t -> unit
  val reset : 'a t -> unit
  val copy : 'a t -> 'a t
  val add : 'a t -> position -> 'a -> unit
  val remove : 'a t -> position -> unit
  val find_and_remove : 'a t -> position -> 'a option
  val find : 'a t -> position -> 'a
  val find_opt : 'a t -> position -> 'a option
  val find_all : 'a t -> position -> 'a list
  val replace : 'a t -> position -> 'a -> unit
  val find_and_replace : 'a t -> position -> 'a -> 'a option
  val mem : 'a t -> position -> bool
  val iter : (position -> 'a -> unit) -> 'a t -> unit
  val filter_map_inplace : (position -> 'a -> 'a option) -> 'a t -> unit
  val fold : (position -> 'a -> 'acc -> 'acc) -> 'a t -> 'acc -> 'acc
  val length : 'a t -> int
  val stats : 'a t -> Hashtbl.statistics
  val to_seq : 'a t -> (position * 'a) Seq.t
  val to_seq_keys : 'a t -> position Seq.t
  val to_seq_values : 'a t -> 'a Seq.t
  val add_seq : 'a t -> (position * 'a) Seq.t -> unit
  val replace_seq : 'a t -> (position * 'a) Seq.t -> unit
  val of_seq : (position * 'a) Seq.t -> 'a t
end
