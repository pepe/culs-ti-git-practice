# Task 2: from NFA to DFA.
# Self-check from assignments/automata-peg: janet nfa/test.janet
# Bonus self-check: janet nfa/test-epsilon.janet
#
# An NFA looks like a task 1 DFA, with two differences:
#   :delta  gives a list of next states: {state {byte [state ...]}}
#   :eps    optional ε-transitions: {state [state ...]}
# A set of NFA states is a sorted tuple without repeats, so equal sets are
# equal table keys. These tuples are the state names of the converted DFA.

(import ../dfa/dfa)

(defn- closure
  "The ε-closure of `states`: them and all states reachable by ε alone."
  [nfa states]
  (def seen @{})
  (def work (array ;states))
  (while (not (empty? work))
    (def q (array/pop work))
    (unless (has-key? seen q)
      (put seen q true)
      (array/concat work (get-in nfa [:eps q] []))))
  (tuple ;(sort (keys seen))))

(defn- move
  "The set of states reached from the set `states` by reading `byte`."
  [nfa states byte]
  (closure nfa (mapcat |(get-in nfa [:delta $ byte] []) states)))

(defn- accepting?
  "True when the set `states` contains an accepting state of `nfa`."
  [nfa states]
  (truthy? (some |(get-in nfa [:accept $]) states)))

(defn nfa-accepts?
  ```
  True when `nfa` accepts the string `input`, false otherwise. Track the
  set of states the NFA can be in. A byte outside the alphabet rejects.
  ```
  [nfa input]
  (var states (closure nfa [(get nfa :start)]))
  (each byte input
    (set states (move nfa states byte)))
  (accepting? nfa states))

(defn nfa->dfa
  ```
  The DFA that the subset construction builds from `nfa`: one state for
  each subset of NFA states reachable from the start, and no others.
  ```
  [nfa]
  (def alphabet (get nfa :alphabet))
  (def start (closure nfa [(get nfa :start)]))
  (def delta @{})
  (def accept @{})
  (def work @[start])
  (while (not (empty? work))
    (def subset (array/pop work))
    (unless (has-key? delta subset)
      (def row @{})
      (each symbol alphabet
        (def target (move nfa subset symbol))
        (put row symbol target)
        (array/push work target))
      (put delta subset row)
      (when (accepting? nfa subset)
        (put accept subset true))))
  {:alphabet alphabet :start start :accept accept :delta delta})

# Words whose third symbol from the end is `a`, over {a, b}. The 4-state
# NFA from the spec: q0 loops on a and b, guesses the `a`, counts two more.
(def third-from-end-a
  {:alphabet [97 98]
   :start :q0
   :accept {:q3 true}
   :delta {:q0 {97 [:q0 :q1] 98 [:q0]}
           :q1 {97 [:q2] 98 [:q2]}
           :q2 {97 [:q3] 98 [:q3]}
           :q3 {}}})

# Words that end with `ab`, over {a, b}. The 3-state NFA from the spec.
(def ends-with-ab-nfa
  {:alphabet [97 98]
   :start :p0
   :accept {:p2 true}
   :delta {:p0 {97 [:p0 :p1] 98 [:p0]}
           :p1 {98 [:p2]}
           :p2 {}}})

# Bonus: ε-NFAs for a*b* and for a+ | b+, over {a, b}.
# Read a's in :as, then move to :bs by ε and read b's.
(def a-star-b-star
  {:alphabet [97 98]
   :start :as
   :accept {:bs true}
   :delta {:as {97 [:as]}
           :bs {98 [:bs]}}
   :eps {:as [:bs]}})

# From :s, choose by ε between a+ (:a0, :a1) and b+ (:b0, :b1).
(def a-plus-or-b-plus
  {:alphabet [97 98]
   :start :s
   :accept {:a1 true :b1 true}
   :delta {:s {}
           :a0 {97 [:a1]}
           :a1 {97 [:a1]}
           :b0 {98 [:b1]}
           :b1 {98 [:b1]}}
   :eps {:s [:a0 :b0]}})
