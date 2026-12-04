(def rows
    (->> (slurp "inputs/day04.txt")
    (string/trim)
    (string/split "\n")))

(defn solve-row [row]
    (def n (length row))
    (var result 0)
    (var p 1)
    (while (zero? result)
        (def seen @[])
        (repeat p (array/push seen nil))
        (var break false)
        (var i 0)

        (while (and (< i n) (not break))
            (def c (row i))
            (def idx (% i p))

            (if (not= c 63)
                (if (nil? (seen idx))
                    (put seen idx c)
                    (if (not= (seen idx) c)
                        (set break true))))

            (+= i 1))

        (if (not break)
            (set result p)
            (+= p 1)))

    result)

(def barcode (string/join rows))
(print "Part 1: " (sum (map solve-row rows)))
(print "Part 2: " (solve-row barcode))
