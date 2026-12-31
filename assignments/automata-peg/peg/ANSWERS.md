# Task 3: answers

Answer in a few sentences each, in your own words.

1. Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

   Answer: Yes, it is a regular language. Titles and tag lists can have any length, so there are infinitely many valid lines, but every part is built using only sequence, choice and repetition. Nothing is nested, so a finite automaton could recognise it. A PEG is still a good tool because its named rules are easy to read and maintain, and it can also build the result (title, tags and date) while matching the input.

2. `add Pay rent due 2026-02-31` parses, but there is no 31 February. Is that a problem of syntax or of semantics? Where would you check it, and why not in the grammar?

   Answer: This is a semantic problem, not a syntax problem. The date follows the correct format, but the calendar date does not exist. I would check it after parsing, in a separate validation step. The grammar should check only the structure of the date. Checking real dates in the grammar would require handling month lengths and leap years, which would make it more complicated.

3. What happens with `for 1h30m` if DURATION tries `Nh` before `NhMm`? Explain it with how ordered choice and the full-line match work.

   Answer: Nh matches 1h, so the ordered choice succeeds and commits to that alternative. 30m is still left, but a duration must be followed by a space or the end of the line, and the whole line must match. The PEG does not go back to try NhMm, so the command fails and parse returns nil.

4. A context-free grammar can be ambiguous: one string, two parse trees. Why can a PEG never return two different results for one input? What does it give up in exchange?

   Answer:  A PEG uses ordered choice such as it tries the alternatives in a fixed order and takes the first one that succeeds, so there is only one result. In exchange, the order of alternatives matters. A wrong order can hide a valid interpretation, as with Nh before NhMm, and a PEG cannot show all possible parses.

Sources and help used (if any): Course materials and Claude (AI). Claude explained the theory, and helped me check and edit my answers.
