# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer: I represent an NFA using a Janet struct, just like the DFA in Task 1. The main difference is that an NFA transition can lead to multiple states, so each transition gives a list of states. In the converted DFA, each state is named using a sorted tuple of NFA states. For example, the set {q0, q1} is represented as [:q0 :q1]. I did not need to change Task 1 because a state name can be any value. accepts? only looks the name up in the table, so a tuple works the same way as a keyword like :even.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: An NFA with n states has 2ⁿ possible subsets of states, including the empty set. Each subset can become one state in the DFA. This is an upper bound because the DFA cannot have more different subsets than the total number of possible subsets. Some subsets may never be reached, so the actual DFA can have fewer states.

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: The DFA needs all 8 states because it must remember the last three symbols to check whether the third symbol from the end is a. Each state represents a different combination of the last three symbols. For example, the words aaa and baa end in different states. The empty suffix distinguishes them because aaa is accepted, while baa is rejected. Therefore, these states cannot be merged. The same idea applies to all eight combinations.

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer: There are 8 unreachable subsets out of the 16 possible subsets. All reachable subsets contain q0 because the NFA always has a transition from q0 back to itself for both a and b. Therefore, q0 is always present, regardless of the input. Only the eight subsets containing q0 can be reached.

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer: The ε-closure of a state is the set of states that can be reached from it using zero or more ε-transitions without reading any input symbol. In nfa-accepts?, I apply ε-closure to the starting state and after each transition. In nfa->dfa, I apply it to the initial subset and every new subset created during the conversion.

Sources and help used (if any): Course materials and Claude (AI). Claude explained the theory, and helped me check and edit my answers.
