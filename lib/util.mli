open Move
open Position

val map_while : (position -> move_status) -> position list -> move_status list

val status_map : (position -> move_status) -> position list -> move_status list
