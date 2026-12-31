# Task 1: deterministic finite automata.
# Self-check from assignments/automata-peg: janet dfa/test.janet
#
# A DFA is a struct with the five parts of the definition:
#   :alphabet  Σ, the symbols as byte numbers
#   :start     q0
#   :accept    F, a table {state true}
#   :delta     δ, one row per state: {state {byte next-state}}
# Every state has a row in :delta, even an empty one, so Q is its set of keys.

(defn accepts?
  ```
  True when `dfa` accepts the string `input`, false otherwise. A byte
  outside the alphabet, or a missing transition, rejects: never an error.
  ```
  [dfa input]
  (var state (get dfa :start))
  (each byte input
    # A missing transition gives nil, and from nil every step gives nil again.
    (set state (get-in dfa [:delta state byte])))
  (= true (get-in dfa [:accept state])))

(defn complete?
  "True when `dfa` has a transition for every state and every symbol of its alphabet."
  [dfa]
  (var result true)
  (each row (values (get dfa :delta))
    (each symbol (get dfa :alphabet)
      (unless (has-key? row symbol)
        (set result false))))
  result)

(defn state-count
  "The number of states of `dfa`."
  [dfa]
  (length (get dfa :delta)))

# Bytes: 97 is a, 98 is b, 48 is 0, 49 is 1.

# Even number of `a`s, over {a, b}. Minimal and complete.
(def even-as
  {:alphabet [97 98]
   :start :even
   :accept {:even true}
   :delta {:even {97 :odd  98 :even}
           :odd  {97 :even 98 :odd}}})

# Binary numbers divisible by 3, over {0, 1}. Minimal and complete.
# The state is the remainder modulo 3: reading 0 gives 2n, reading 1 gives 2n + 1.
(def div-by-3
  {:alphabet [48 49]
   :start :q0
   :accept {:q0 true}
   :delta {:q0 {48 :q0 49 :q1}
           :q1 {48 :q2 49 :q0}
           :q2 {48 :q1 49 :q2}}})

# Words that end with `ab`, over {a, b}. Minimal and complete.
# q0: no progress, q1: the last symbol was a, q2: the last two were ab.
(def ends-with-ab
  {:alphabet [97 98]
   :start :q0
   :accept {:q2 true}
   :delta {:q0 {97 :q1 98 :q0}
           :q1 {97 :q1 98 :q2}
           :q2 {97 :q1 98 :q0}}})

# Exactly the word `ab`, over {a, b}, with no dead state, so incomplete.
(def exactly-ab
  {:alphabet [97 98]
   :start :q0
   :accept {:q2 true}
   :delta {:q0 {97 :q1}
           :q1 {98 :q2}
           :q2 {}}})
