#!/bin/sh
# Usage: ./new.sh 3   -> creates day3/ with dune + main.ml
set -e
cd "$(dirname "$0")"
dir="day$1"
[ -n "$1" ] || { echo "usage: $0 <day>"; exit 1; }
[ -e "$dir" ] && { echo "$dir already exists"; exit 1; }
mkdir "$dir"
cat > "$dir/dune" <<'DUNE'
(executable
 (name main))
DUNE
cat > "$dir/main.ml" <<'ML'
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
ML
touch "$dir/input"
echo "created $dir — run: cd $dir && dune exec ./main.exe"
