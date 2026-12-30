(** Commonly used terms for each position. *)

type position = int * int
 
(** Sorted by row *)

(* Represents the a1 square. *)
val a1 : position

(* Represents the a2 square. *)
val a2 : position

(* Represents the a3 square. *)
val a3 : position

(* Represents the a4 square. *)
val a4 : position

(* Represents the a5 square. *)
val a5 : position

(* Represents the a6 square. *)
val a6 : position

(* Represents the a7 square. *)
val a7 : position

(* Represents the a8 square. *)
val a8 : position

(* Represents the b1 square. *)
val b1 : position

(* Represents the b2 square. *)
val b2 : position

(* Represents the b3 square. *)
val b3 : position

(* Represents the b4 square. *)
val b4 : position

(* Represents the b5 square. *)
val b5 : position

(* Represents the b6 square. *)
val b6 : position

(* Represents the b7 square. *)
val b7 : position

(* Represents the b8 square. *)
val b8 : position

(* Represents the c1 square. *)
val c1 : position

(* Represents the c2 square. *)
val c2 : position

(* Represents the c3 square. *)
val c3 : position

(* Represents the c4 square. *)
val c4 : position

(* Represents the c5 square. *)
val c5 : position

(* Represents the c6 square. *)
val c6 : position

(* Represents the c7 square. *)
val c7 : position

(* Represents the c8 square. *)
val c8 : position

(* Represents the d1 square. *)
val d1 : position

(* Represents the d2 square. *)
val d2 : position

(* Represents the d3 square. *)
val d3 : position

(* Represents the d4 square. *)
val d4 : position

(* Represents the d5 square. *)
val d5 : position

(* Represents the d6 square. *)
val d6 : position

(* Represents the d7 square. *)
val d7 : position

(* Represents the d8 square. *)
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
