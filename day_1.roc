import "day_1_input.txt" as input : Str

main! = |_args| {
    sorted_ids = input
        .split_on("\n")
        .iter()
        # trim handles CRLF line ending
        .map(|id| U64.from_str(id.trim()).catch(|_e| crash "Invalid input: ${id}", |v| v))
        .fold(Dict.empty(), |all_ids, id| {
            all_ids.update(id, |id_count| match id_count {
                Err(Missing) => Ok(1.U64),
                Ok(value) => Ok(value + 1)
            })
        })
        .to_list()
        .sort_by_reversed(|(_id, count)| count)
        .map(|(id, _count)| id)
    expect sorted_ids.len() >= 6
    result_part_1 = sorted_ids.take_first(3).iter().product()?
    result_part_2 = sorted_ids.take_last(3).iter().product()?
    echo!("Part 1: ${result_part_1.to_str()}\n")
    echo!("Part 2: ${result_part_2.to_str()}\n")
    Ok({})
}