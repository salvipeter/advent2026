grid ← >"#.|-F7LJ"⊸⊐¨(0<≠¨)⊸/•FLines"adv09.txt"

dirs ← ⟨¯1‿0, 0‿1, 1‿0, 0‿¯1⟩
type ← >⟨1‿0‿1‿0, 0‿1‿0‿1, 0‿1‿1‿0, 0‿0‿1‿1, 1‿1‿0‿0, 1‿0‿0‿1⟩
time ← 0‿0‿2‿3‿5‿7‿11‿13
conn ← ⍉(>⟨0‿0‿0‿0,1‿1‿1‿1⟩)∾2×2⌽˘type

Class ← >((<˘conn)⊏˜¨⟨», «˘, «, »˘⟩{𝕎𝕩}¨<)
Trace ← ⊏⟜(2‿3‿4‿5‿6‿7‿0)∘(type⊸⊐)∘⍉
Guess ← (1⌈Trace∘(2⊸=)⌈Trace∘(0⊸≠))Class
_fix ← {r←𝕨𝔽𝕩 ⋄ 𝕨𝕊⍟(r≢𝕩)r}
Part1 ← (⊢+(1⊸=)×Guess-1˙)_fix

At ← (1⊑⊢)⊑⊣
Turn ← (⊑⊢)+(+´∘(/⟜dirs)¨<˘type)⊑˜At-2˙
Move ← Turn(⊣⋈+)1⊑⊢
Choose ← 1⌈·Trace(0<⊣)∧(↕4)≠⌜⊢
Follow ← 1⊑Move•_while_(1≠At)
Close ← ⊑dirs⊐·⋈Follow--˜´∘⊢
Adj ← ⊣⊏⎉1(⥊˘Class∘⊢)
Ahead ← dirs⊏˜(+˝(↕4)×2⊸=)
Put ← Adj Choose<∘⊢Close¨Adj Ahead⊸(⊣⋈¨+)⊣⊏(⥊↕∘≢)∘⊢
Find ← /∘⥊(1⊸=)∧((1=·+˝0⊸=)∧0<·+˝2⊸=)∘Class
Part2 ← {i←Find𝕩 ⋄ Part1(i Put𝕩)⌾(i⊸⊏∘⥊)𝕩}_fix

Cost ← +´∘⥊(⊏⟜time×1+·+⌜´1‿1000×↕¨∘≢)

•Show Cost¨(⊢⋈Part2)Part1 grid
