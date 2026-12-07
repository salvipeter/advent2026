{ addid($1) }
$3 ~ "at" {
    split($4,xy,",")
    print "A[" NR "," ids[$1] "] = 1"
    print "B[" NR ",:] = [" xy[1] ", " xy[2] "]"
    next
}
$3 ~ "between" {
    addid($4)
    addid($6)
    print "A[" NR "," ids[$1] "] = 1"
    print "A[" NR "," ids[$4] "] = -0.5"
    print "A[" NR "," ids[$6] "] = -0.5"
    next
}
{
    addid($5)
    split($3,xy,",")
    print "A[" NR "," ids[$1] "] = 1"
    print "A[" NR "," ids[$5] "] = -1"
    print "B[" NR ",:] = [" xy[1] ", " xy[2] "]"
}
END {
    print "X = A \\ B"
    print "println(round.(Int, X[" ids["SHOVEL"] ",:]))"
    print "println(round.(Int, X[" ids["X"] ",:]))"
    print "# Move this to the top:"
    print "A = zeros(" NR ", " n ")"
    print "B = zeros(" NR ", 2)"
}

function addid(s) {
    if (!ids[s]) {
        ids[s] = ++n
        print "# " s ": " n
    }
}
