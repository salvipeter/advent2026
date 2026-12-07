data ← (•ParseFloat¨(⊢-˜¬×+`)∘∊⟜"-,"⊔⊢)¨•file.Lines"adv06.txt"
Lights ← ⍷∾´
Wires ← (⊢⌈⍉)·(⌈˝×⌜˘)´·((>⊑¨)⋈·>(1⊸⊑)¨)⊢((⊑∘⊣=⊢)⋈(⊢∊1↓⊣))¨<∘Lights
Corners ← (2=+˝)/(=⌜˜·↕≠)
Table ← (⊢⌊1+·⍉(⌊´+)⌜○(<˘))•_while_(⌈´·⥊∞⊸=)○((⊑⟜∞‿0)¨)
Part1 ← ⊑(×˝40=·(⊢Table Corners)Wires)/Lights
Distance ← Wires(1⊸⊑∘⊢/·⥊⊣Table≍∘⊑∘⊢)(⊣=¨·<Lights)
xy ← ⟨0‿3,1‿3⟩ # see explanation in original/adv06.ua
CornerIDs ← +˝Lights×·⍉·Corners Wires
Aux ← ⥊·>2÷˜¯40+·+´¨xy⊏¨·<(⊣⋈¨·CornerIDs⊢)Distance¨·<⊢
Part2 ← 2026⊸Aux+·47‿30⊸-˜1⊸Aux
•Show(Part1⋈Part2)data
