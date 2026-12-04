data ← •file.Lines"adv04.txt"
Check ← ∧´·⥊∊⟜" ?"⌈·(⊢=⎉1⌈˝)@-˜⊢
Instr ← 1+·⊑·/(1+·↕≠)(Check↑˙⊸⋈⊸⥊)¨<
Solve ← (+´Instr¨)⋈Instr∘∾
•Show Solve data
# Note: "@-˜⊢" is only needed because CBQN cannot handle 'a'⌈'b'
