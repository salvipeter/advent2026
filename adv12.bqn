data ← (1-˜⊢×·+`»⊸<)∘(0<≠¨)⊸⊔•FLines"adv12.txt"
names‿maps‿walls ← <˘⍉∘‿3⥊data
names ↩ (¯3⊑∾)¨names
maps ↩ names⊸⊐∘>¨maps
walls ↩ '#'⊸=∘>¨walls

dirs   ← ⟨¯1‿0, 0‿1, 1‿0, 0‿¯1⟩
Exits ← (↕4)∾¨˜(1+dirs)×·⌊2÷˜≠
In ← ∞¨1⊸↑
shifts ← ⟨In⊸», In⊸«˘, In⊸«, In⊸»˘⟩
Move ← 1+>∘(shifts{𝕎𝕩}¨<˘∘(2⊸⌽))⌾(⍉⁼)
Step ← (⊢⌊Move)⊸(⌊˝∘+⎉1‿2)˜
Init ← (<∘⊢≡¨·↕¯1↓≢∘⊣)⊏∞‿0˙
Dist ← ⊣Step{r←𝕨𝔽𝕩 ⋄ 𝕨𝕊⍟(r≢𝕩)r}Init
F ← ⊏˜>∘(<∘⊢⊑¨<∘⊣Dist¨⊢)Exits∘⊢
Solve ← >∘(<∘⊢F¨⊣)

base ← walls Solve>4‿4⊸⥊¨0‿∞
•Show 3‿1⊑(names⊐'T')⊏maps Solve⍟9 base
