#! /usr/bin/env -S jq -Rf
def waypoints:
  ["r","o","y","g","b","v"];

def waypointLength:
  waypoints | length;

def to_array:
  . | [explode[] | [.] | implode];

def distance(a; b):
  if a == b then
    (waypoints | length)
  else
    # Jq allows negative numbers in modulo calculation, this accounts for it
    ((((waypoints | index(b)) - (waypoints | index(a))) % waypointLength) + waypointLength ) % waypointLength
  end;

def pairs:
  [.[0:-1], .[1:]] | transpose;

def part01:
  (. | to_array) as $path
  | $path | pairs
  | reduce .[] as $i (
    distance("r"; $path[0]); . + distance($i[0]; $i[1])
  );

def count:
  group_by(.) | map({ (.[0]): length }) | add // {};

def seq(c; n):
  [range(0; n) | c] | join("");

def longestDistance:
  ["r"] + (waypoints[1:] | reverse);

def part02:
  count as $c
  | reduce longestDistance[] as $i (
    ""; . + seq($i; $c[$i] // 0)
  );


"Part 1: \(part01)",
"Part 2: \(to_array | part02 | part01)"
