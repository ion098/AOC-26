import "input.txt" as input : Str

input_iter = input
	.iter_utf8()
	.map(|cmd| {
		match cmd {
			'r' => 0.I64
			'o' => 1
			'y' => 2
			'g' => 3
			'b' => 4
			'v' => 5
			_ => crash "Invalid input"
		}
	})

answer = input_iter
	.fold((0, 0), |(last_cmd, dist), cmd| {
		move = if last_cmd == cmd {
			6
		} else {
			(cmd - last_cmd).mod_by(6)
		}
		dbg (move)
		(cmd, dist + move)
	})
	.1

main! = |_args| {
	echo!("Answer is ${answer.to_str()}\n")
	Ok({})
}