# save input in $i
.  as $i|
 # get list of uniqe IDs
  unique|
  # count occurrance of every ID
  map(. as $j |
       [$j, ($i | indices($j) | length)]
  )|
  # sort by number of occurrances
  sort_by(.[1])|
  # select 3 most common
  .[-3:]|
  # calculate product of IDs
  flatten|
  .[0]*.[2]*.[4]
