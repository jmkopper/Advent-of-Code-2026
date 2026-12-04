(def rows
(->> (slurp "inputs/day03.txt")
    (string/trim)
    (string/split "\n")))

(def height (length rows))
(def width (length (rows 0)))
(def trees @{})

(for row 0 height
    (for col 0 width
        (if (= (get (rows row) col) 35)
            (put trees [row col] true))))

(def tree-list (keys trees))
(def tree-count (length tree-list))

# Part 1

(var part1 0)

(for i 0 tree-count
    (def [row col] (tree-list i))

    (for size 1 (min (- height row) (- width col))
        (if (and (has-key? trees [row (+ col size)])
                (has-key? trees [(+ row size) (+ col size)])
                (has-key? trees [(+ row size) col]))
            (+= part1 1))))

(print "Part 1: " part1)

# Part 2

(var part2 0)

(for i 0 tree-count
    (def [r1 c1] (tree-list i))

    (for j (inc i) tree-count
        (def [r2 c2] (tree-list j))

        (def dr (- r2 r1))
        (def dc (- c2 c1))
        (def sr (+ r1 r2))
        (def sc (+ c1 c2))

        (if (and (zero? (% (- sr dc) 2))
                 (zero? (% (+ sr dc) 2)))
          (let [p [(div (- sr dc) 2)
                    (div (+ sc dr) 2)]
                q [(div (+ sr dc) 2)
                    (div (- sc dr) 2)]]

            (if (and (has-key? trees p)
                     (has-key? trees q))
              (+= part2 1))))))

(print "Part 2: " (div part2 2))
