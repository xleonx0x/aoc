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

let mult_three_ids ~most_common =
  let t = Hashtbl.create 16 in
  let f x =
    match Hashtbl.find_opt t x with
    | None -> Hashtbl.replace t x 1
    | Some v -> Hashtbl.replace t x (v + 1)
  in
  List.iter f nums;
  match
    Hashtbl.fold (fun k v l -> (k, v) :: l) t []
    |> List.sort (fun (_, x) (_, y) ->
        if most_common then compare y x else compare x y)
    |> List.map fst
  with
  | x :: y :: z :: _ -> x * y * z
  | _ -> failwith "less than 3 ids"

let part1 () = mult_three_ids ~most_common:true
let part2 () = mult_three_ids ~most_common:false
let () = Printf.printf "part 1: %d\npart 2: %d\n" (part1 ()) (part2 ())
