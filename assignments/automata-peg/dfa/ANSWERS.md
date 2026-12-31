# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer: I represent a DFA using a Janet struct. The keys of `:delta` are the states (Q), and its rows are the transitions (δ). `:alphabet` represents Σ, `:start` represents the initial state (q₀), and `:accept` represents the accepting states (F). I chose this representation because everything is stored in one place and transitions are easy to find.

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer: The empty word is accepted because the machine reads no symbols and stays in its starting state. For `even-as`, it ends in `:even`, because zero is an even number. For `div-by-3`, it ends in `:q0`, because zero is divisible by three. Both states are accepting states.

3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer: I would add a dead state called `:dead`. The transitions from `:q0` on `b`, from `:q1` on `a`, and from `:q2` on both `a` and `b` would lead to it. All transitions from `:dead` would also return to `:dead`. For a byte outside the alphabet, raising an error would stop the program, while rejecting gives a normal "no" answer. A language over Σ contains only words made from symbols in Σ, so a word with another byte is simply not in the language.

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer: It needs at least three states because there are three possible remainders when dividing by three: 0, 1 and 2. No two states can be merged, because for each pair there is a word that tells them apart:

   - `:q0` and `:q1`: the word `0` is accepted from `:q0` but rejected from `:q1`.
   - `:q0` and `:q2`: the word `00` is accepted from `:q0` but rejected from `:q2`.
   - `:q1` and `:q2`: the word `1` is accepted from `:q1` but rejected from `:q2`.

Sources and help used (if any): Course materials and Claude (AI). Claude explained the theory, and helped me check and edit my answers.
