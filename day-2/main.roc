import "input.txt" as input : Str

input_iter = input
	.iter_utf8()
	.map(
		|cmd| {
			match cmd {
				'r' => 0.I64
				'o' => 1
				'y' => 2
				'g' => 3
				'b' => 4
				'v' => 5
				_ => crash "Invalid input"
			}
		},
	)

get_cmd_distance : Iter(I64) -> I64
get_cmd_distance = |cmd_iter| {
	cmd_iter.fold(
		(0, 0),
		|(last_cmd, dist), cmd| {
			move = if last_cmd == cmd {
				6
			} else {
				(cmd - last_cmd).mod_by(6)
			}
			# dbg (move)
			(cmd, dist + move)
		},
	).1
}

result_part_1 = get_cmd_distance(input_iter)

result_part_2 = get_cmd_distance(List.from_iter(input_iter).sort_by_reversed(|cmd| (cmd - 1).mod_by(6)).iter())

main! = |_args| {
	echo!("Part 1: ${result_part_1.to_str()}\n")
	echo!("Part 2: ${result_part_2.to_str()}\n")
	Ok({})
}
