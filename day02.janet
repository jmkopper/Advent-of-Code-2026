(def instructions (->>
    (slurp "inputs/day02.txt")
    (string/trim)))

(def idx {114 0 111 1 121 2 103 3 98 4 118 5})
(def distance @{})
(each x "roygbv"
    (each y "roygbv"
        (def d (- (get idx y) (get idx x)))
        (if (pos? d) (put distance [x y] d) (put distance [x y] (+ 6 d)))))

(def p1 (reduce
    (fn [[s d] e] [e (+ d (distance [s e]))]) [114 0] instructions))
(print "Part 1: " (p1 1))

(var pos 114)
(var p2 0)
(def counts @{114 0 111 0 121 0 103 0 98 0 118 0})
(each instr instructions
    (put counts instr (inc (counts instr))))

(while (pos? (sum (values counts)))
  (var next
    (first
      (sorted-by
        |(- (distance [pos $]))
        (filter |(pos? (counts $)) "roygbv"))))
  (+= p2 (distance [pos next]))
  (set pos next)
  (put counts pos (dec (counts pos))))
(print "Part 2: " p2)
