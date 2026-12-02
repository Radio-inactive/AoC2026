# constants
set positions [gets [open "input"]]
set waypoints "r o y g b v"

proc getDistance { waypoints current dest } {
    set destIndex [lsearch $waypoints $dest]
    set currentIndex [lsearch $waypoints $current]
    set total [llength $waypoints]
    if { $currentIndex == -1 || $destIndex == -1} {
        error "index of color not found"
    }

    if { $destIndex > $currentIndex } {
        set result [expr { $destIndex - $currentIndex }]
    } elseif { $destIndex < $currentIndex } {
        set result [expr { $destIndex - $currentIndex + $total } ]
    } else {
        set result $total
    }

    return $result
}

set totalDistance 0
set currentPos r
array set waypointCounts { } ;# key: index of color, value: total occurences

for { set pos 0 } { $pos < [string length $positions] } { incr pos } {
    set destinationPos [string index $positions $pos]

    incr totalDistance [getDistance $waypoints $currentPos $destinationPos]
    set currentPos $destinationPos

    incr waypointCounts([lsearch $waypoints $destinationPos])
}


puts "Raw Distance: $totalDistance"

#start of part 2

set maxDistance 0
set total [llength $waypoints]

set sortedCounts [lsort -stride 2  -index 0 -decreasing -integer [array get waypointCounts]]

set prevIndex [lindex $sortedCounts 0]

foreach { key val } $sortedCounts {
    incr maxDistance [expr { $val * $total }] ;#1 round trip
    incr maxDistance [expr { $key - $prevIndex }] ;#switching colors involves losing the key diff in distance

    set prevIndex $key
}

puts "Best Distance: $maxDistance"