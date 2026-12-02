data ← •ParseFloat¨•file.Lines"adv01.txt"
_f ← {×´3↑𝔽∘(≠¨⊐⊸⊔)⊏⍷}
Solve ← ⍒_f⋈⍋_f
•Show Solve data
