let lines () =
  In_channel.with_open_text "input" In_channel.input_all
  |> String.trim |> String.split_on_char '\n'

let part1 () =
  let ans = List.length (lines ()) in
  Printf.printf "part1: %d\n" ans

let part2 () = ()

let () =
  part1 ();
  part2 ()
