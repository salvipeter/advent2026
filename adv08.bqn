seed ← "gsvckrtf" ⋄ n ← 1476 ⋄ len ← 16 # input
Triangle ← ⌈2÷˜¯1+·√1+8×⊢
Index ← ((2÷˜3⊸+×⊢)∘Triangle-⊢)(≠seed)-˜⊢
Solve ← (seed⊑˜¯1+Index•_while_(≠∘seed⊸≤⊢))¨(↕len)+⊣
•Show Solve¨n⋈n+1e14
