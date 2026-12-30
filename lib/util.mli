open Move
open Position

(** Map over a list of positions until a capture or square is blocked by a friendly piece. *)
val map_while : (position -> move_status) -> position list -> move_status list

(** Similar to option map but maps over move_status which can have either a Capture or Block instead of
    just None. *)
val status_map : (position -> move_status) -> position list -> move_status list
