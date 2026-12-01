set infile [open "input"]

array set ids {}

while { [gets $infile line] >= 0 } {
    incr ids($line);
}

set most_common [lsort -stride 2  -index 1 -decreasing -integer [array get ids]]
set least_common [lsort -stride 2  -index 1 -integer [array get ids]]

#access only the keys, each 2nd element is the amount of each id
set id1 [lindex $most_common 0] 
set id2 [lindex $most_common 2] 
set id3 [lindex $most_common 4] 

#result of part 1
puts "3 most common added up: [expr {$id1 * $id2 * $id3}]"

#access only the keys, each 2nd element is the amount of each id
set id1 [lindex $least_common 0] 
set id2 [lindex $least_common 2] 
set id3 [lindex $least_common 4] 

#result of part 2
puts "3 least common added up: [expr {$id1 * $id2 * $id3}]\n"

puts "Sorted by most common:"

foreach { id val } $most_common {
    puts "$id appears $val times"
}

puts "\n\nSorted by least common:"

foreach { id val } $least_common {
    puts "$id appears $val times"
}
