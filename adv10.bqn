Parse ← (1-˜⊢×·+`»⊸<)∘(0<≠¨)⊸⊔
grids ← (>"#.@S"⊸⊐¨)¨Parse•FLines"adv10.txt"

dirs ← ⟨¯1‿0, 0‿1, 1‿0, 0‿¯1⟩
In ← ∞¨1⊸↑
Move ← In⊸»⌊In⊸«˘⌊In⊸«⌊In⊸»˘
Step ← (⊏⟜(1‿∞)∘(0⊸=)∘⊣)×⊢⌊1+Move∘⊢
Init ← ⊏⟜(∞‿0)∘(2⊸=)
_fix ← {r←𝕨𝔽𝕩 ⋄ 𝕨𝕊⍟(r≢𝕩)r}
Part1 ← +´(⥊3⊸=)/·⥊⊢Step _fix Init

Label ← ×(⊣×⊢⌈(»⌈«˘⌈«⌈»˘)∘⊢)_fix≢⥊(⊢×+`)∘(⥊2⊸=)
Regions ← <∘⥊∘↕∘≢/˜¨·<˘(1+·↕⌈´∘⥊)=⌜⥊
Stay ← ⊢-(≠=⊢)×⊢-↕∘≠
Moves ← >dirs Stay∘(⊢⊐<∘⊣+¨⊢)¨<
Ends ← <˘·⍉·>⊐⟜2‿3¨
Prep ← (Regions Label)((<·>·Moves¨⊣)∾·Ends⊣⊑¨<∘⊢)⊢

Width ← ¯1⊑≢
Pairs ← ⊏(⥊(⊣×≠∘⊢)+⌜⊢)˘1⊸⊏
Code ← (⊣×⊑∘⊢)+1⊑⊢
Mark ← ⊣∨↕∘≠∘⊣∊⊢
New ← (1⊑⊢)(¬∘⊏˜/⊢)⊑∘⊢(⍷∘⥊⊏⎉1)·⊑⊣
Layer ← New(<∘⊣∾(1⊸⊑⊢Mark⊣)⋈1+2⊑⊢)⊢
Unmet ← ¬·∨´(1⊑⊣)=0⊑⊢
N ← Width⊑
Const ← Pairs∘⊑⋈N Code 2⊑⊢
First ← (<∘⋈N Code 1⊑⊢)∾(0⥊˜×˜∘N)⋈0˙
Two ← 2⊑Const Layer•_while_ Unmet First

Dist0 ← Width⊸Code˜⊏⟜∞‿0∘=↕∘×˜∘Width∘⊢
Sweep ← Pairs∘⊢(⊢⌊1+⌊˝∘⊏)_fix Dist0
Choose2 ← (⥊<⌜˜∘↕)/(⥊↕∘⋈˜)
Dists ← >(⊣⊏¨·<2⊑⊢)Sweep¨⊣⊏¨<∘(0⊑⊢)
Context ← Choose2∘≠∘⊑((<·⍉˘·⍉0⊑⊢)∾(>∘⊣)⋈Dists)⊢
Codes ← (⊢⊏˜·1⊸⊏∘⍉1⊑⊣)+Width∘(0⊑⊣)×(⊏∘⍉1⊑⊣)⊏⊢
High ← (⊢∾·≍·⌈˝Codes⊏⎉1 2⊑⊣)⟜⍉
Moved ← (¯1↓1⊑⊢)⊏⎉1⎉2 0⊑⊣
Succ ← ⍷∘⍉∘(⥊˘)∘⍉∘Moved
Prune ← ⊣⋈(⊣≥¯1⊏⊢)/⎉1⊢
Evolve ← (¯1+0⊑⊢)Prune⊣High Succ
Best ← ⌊´∘(¯1⊸⊏)
Alive ← (0⊸<∧∞⊸≠)Best
Search ← 0=·Best 1⊑Evolve•_while_(Alive 1⊑⊢)
Setup ← Context(⊣⋈⊣High·≍1⊑⊢)⊢
Deepen ← (1+⊢)•_while_(¬⊑∘⊣Search⊢⋈1⊑⊣)
Bound ← (⊢Deepen·⊑¯1⊏1⊑⊢)Setup

Part2 ← (2<≠∘⊑)◶⟨Two, Bound⟩Prep

•Show×´¨(Part1¨⋈Part2¨)grids
