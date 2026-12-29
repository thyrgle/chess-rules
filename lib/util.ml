open Position
open Move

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
