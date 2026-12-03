data ← •file.Lines"adv03.txt"
Trees ← (⥊/⥊∘↕∘≢)'.'≠>
Part1 ← 0‿1≡×
Part2 ← ∧´1‿0≤⊢
Corners ← <˘(¯1‿1×⌽)∘-˝+⎉1⊢
_squares ← {+´·∧´˘⊢∊˜·>·Corners¨·(𝕗∘-˝¨/⊢)·⥊≍⌜˜}
Solve ← (Part1 _squares⋈Part2 _squares)Trees
•Show Solve data
