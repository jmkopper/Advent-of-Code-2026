(def nums (->>
    (slurp "inputs/day01.txt")
    (string/split "\n")
    (map scan-number)
    (filter number?)))


(def counts @{})
(each num nums
    (put counts num (inc (get counts num 0))))


(def ranked
    (sorted-by |(- ($ 1))
        (pairs counts)))


(def p1
    (reduce2 * (map first (take 3 ranked))))
(def p2
    (reduce2 * (map first (take 3 (reverse ranked)))))


(print "Part 1: " p1)
(print "Part 2: " p2)
