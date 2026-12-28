let lines =
  let file = open_in "input" in
  let rec fn l =
    match In_channel.input_line file with
    | None ->
        close_in file;
        l
    | Some "" -> fn l
    | Some line -> fn (line :: l)
  in
  fn []

let nums = List.map int_of_string lines

let mult_three_ids most_common =
  let t = Hashtbl.create 16 in
  let f x =
    match Hashtbl.find_opt t x with
    | None -> Hashtbl.replace t x 1
    | Some v -> Hashtbl.replace t x (v + 1)
  in
  List.iter f nums;
  match
    List.map
      (fun (x, y) -> x)
      (List.sort
         (fun (_, x) (_, y) ->
           match most_common with true -> compare x y | false -> compare y x)
         (Hashtbl.fold (fun k v l -> (k, v) :: l) t []))
  with
  | x :: y :: z :: _ -> x * y * z
  | _ -> -1

let part1 () = mult_three_ids true
let part2 () = mult_three_ids false
let x = Printf.printf "part 1: %d\npart 2: %d" (part1 ()) (part2 ())
