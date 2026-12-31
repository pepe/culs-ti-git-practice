# Task 3: a command language parsed with a PEG.
# Self-check from assignments/automata-peg: janet peg/test.janet
#
# Each part captures a key and a value, for example :id 7. At the end,
# `struct` builds one dictionary from all the keys and values. A part that is
# absent captures nothing, so its key is missing from the dictionary.

(def grammar
  (peg/compile
    ~{:S (some " ")
      :_ (any " ")
      # The end of a whole word: a space comes next, or the line ends.
      :end (+ (> 0 " ") -1)

      # Titles
      :keyword (* (+ "due" "at" "for") :end)
      :word (* (not "#") (not :keyword) (some (if-not (set ` "`) 1)) :end)
      :bare (<- (* :word (any (* :S :word))))
      :escape (* `\` (<- (set `"\`)))
      :plain (<- (if-not (set `"\`) 1))
      :quoted (* `"` (% (some (+ :escape :plain))) `"` :end)
      :title (* (constant :title) (+ :quoted :bare))

      # Tags
      :tag (* "#" (<- (some (+ (range "az" "09") "-"))) :end)
      :tags (* (constant :tags) (group (any (* :S :tag))))

      # Date and time
      :year (number (4 :d))
      :month (number (+ (* "0" (range "19")) (* "1" (range "02"))))
      :day (number (+ (* "0" (range "19")) (* (range "12") :d) (* "3" (range "01"))))
      :date (/ (* (constant :year) :year "-"
                  (constant :month) :month "-"
                  (constant :day) :day)
               ,struct)
      :hour (number (+ (* (range "01") :d) (* "2" (range "03"))))
      :minute (number (* (range "05") :d))
      :time (/ (* (constant :hour) :hour ":" (constant :minute) :minute)
               ,struct)

      # Duration in minutes. NhMm comes first: after `Nh` succeeds, a PEG
      # does not come back to try the longer form.
      :n (number :d+)
      :duration (+ (/ (* :n "h" :n "m") ,(fn [h m] (+ (* 60 h) m)))
                   (/ (* :n "h") ,(fn [h] (* 60 h)))
                   (* :n "m"))

      # Optional parts, each with the spaces before it
      :due (* :S "due" :S (constant :date) :date :end)
      :at (* :S "at" :S (constant :time) :time :end)
      :for (* :S "for" :S (constant :duration) :duration :end)
      :range (* :S (constant :range)
                (+ (* "today" (constant :today))
                   (* "week" (constant :week))
                   (* "all" (constant :all)))
                :end)

      # Commands
      :command (constant :command)
      :add (* :command "add" (constant :add) :S :title :tags
              (? (* :due (? :at))) (? :for))
      :start (* :command "start" (constant :start) :S :title :tags (? :at))
      :stop (* :command "stop" (constant :stop) (? :at))
      :done (* :command "done" (constant :done) :S
               (constant :id) (number (* (range "19") :d*)) :end)
      :list (* :command "list" (constant :list) (? :range) :tags)

      :main (* :_ (/ (+ :add :start :stop :done :list) ,struct) :_ -1)}))

(defn parse
  "The command `line` as a dictionary, or nil when it is not a command."
  [line]
  (first (peg/match grammar line)))
