# Advent of Code 2026 Solutions

This year I solved the puzzles in Uiua, then also translated them to BQN.

After the initial solutions (see the `original/` directory) I did some refactoring,
sometimes with the help of LLMs (mainly Claude).

The input is read from data files, except for Days 5 & 8.

Notes:

- *Day 6*: The rotation in Part 2 is based on observation (see notes in the original version).

- *Day 7*: Solved first in [bash+]AWK+Julia.

- *Day 10*: My solution depends on a guess on the count - I actually
  experimented with different ones until I got to the expression in
  the "original" version (which still runs for around 20 minutes).
  Refactored version (using different algorithms for k=2 and k>2 robots) runs under 2s.
  
  - Check out also the game version in `extra/` (thanks to DeepSeek)

- *Day 12*: This was a tough one to think about, but it shows the
  power of Uiua that even my initial working code was <20 lines long...
  and just look at the refactored version!

The BQN versions of Days 9-12 were LLM-generated, with mostly only stylistic changes by me.
For tacit programming, Uiua is much simpler (for me, at least): the implicit stack is 
easier to comprehend than the combinators and trains, and the limitation to only two
operands (one from the left and one from the right) feels somewhat constraining.
