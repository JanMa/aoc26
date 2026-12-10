#!/usr/bin/env -S jq -Rsf

def to_array:
  [. | split("\n")[:-1][]| split("")];

def to_string:
  [. | split("\n") | join("") | split("")];

def valid_period($arr; $k):
  [range(0; $arr | length) | . as $i | [$i, $arr[$i]]]
  | group_by(.[0] % $k)
  | all(
      map(.[1] | select(. != "?"))
      | unique
      | length <= 1
    );

def min_instructions:
  . as $arr
  | ($arr | length) as $len
  | first(range(1; $len + 1) | select(valid_period($arr; .)));

def part01:
  [to_array[] | min_instructions] | add;

def part02:
   to_string[] | min_instructions;

"Part 1: \(part01)",
"Part 2: \(part02)"
