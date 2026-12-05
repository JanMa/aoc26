#!/usr/bin/env -S jq -sRf

def to_array:
  [. | split("\n")[:-1][]| split("")];

# square(field; size, x, y): int
def square(f; s; x; y):
  if f[y][x] == "#"
       and f[y][x+s] == "#"
       and f[y+s][x] == "#"
       and f[y+s][x+s] == "#"
  then 1 else 0 end;

# rotated_square(field, size, rotation, x, y)
def rotated_square(f; s; r; x; y):
  if f[y][x+r] == "#"
      and f[y+r][x+s] == "#"
      and f[y+s-r][x] == "#"
      and f[y+s][x+s-r] == "#"
  then 1 else 0 end;


def part01:
  to_array as $f
  | ( $f | length) as $l
  | reduce range(1;$l) as $s (0; .+ (
    reduce range($l-$s) as $i (0; . + (
    reduce range($l-$s) as $j (0; . + square($f; $s; $j; $i))
    ))));


def part02:
  to_array as $f
  | ( $f | length) as $l
  | reduce range(1;$l) as $s (0; .+ (
    reduce range(0;$s) as $r (0; .+ (
    reduce range($l-$s) as $i (0; . + (
    reduce range($l-$s) as $j (0; . + rotated_square($f; $s; $r; $j; $i))
    ))))));

"Part 1: \(part01)",
"Part 2; \(part02)"
