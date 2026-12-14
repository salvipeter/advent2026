data ← •FLines"adv11.txt"
Words ← (1-˜⊢×·+`»⊸<)∘(' '⊸≠)⊸⊔
Num ← •ParseFloat
Op ← ("-"≡3⊸⊑)(⊣⋈·Num(4-2×⊣)⊑⊢)⊢
Cond ← (5≠≠)◶⟨⟨0,0⟩˙, (1+"<"≡7⊸⊑)⋈(Num 8⊸⊑)⟩
rules ← >(Cond∾Op)∘Words¨data

Test ← (⊑⊣)◶⟨1˙, ⊢>1⊑⊣, ⊢<1⊑⊣⟩
Act ← (2⊑⊣)◶⟨⊢+3⊑⊣, ⊢-˜3⊑⊣⟩
Apply ← Test◶⟨⊢, Act⟩

Basic ← ∧(2⊑⊣)◶⟨⊢-3⊑⊣, ⊢-˜3⊑⊣⟩
Clip ← ⌈○⊑⋈⌊○(1⊸⊑)
Fails ← ⊣Clip(¯1+⊑∘⊢)⊑(¯∞˙⋈1⊸⊑)⋈(1⊸⊑⋈∞˙)
Holds ← Basic˜Clip(¯1+⊑∘⊢)⊑((1+1⊸⊑)⋈∞˙)⋈(¯∞˙⋈¯1+1⊸⊑)
Step ← (≤˝˘)⊸/(×⊑∘⊣)◶⟨≍Basic, Fails˜≍Holds˜⟩
Lo ← ⊏⍉
Hi ← ⌈`·(1⊸⊏)⍉
Start ← Lo>1+¯∞»Hi
Join ← ((Start/Lo)≍˘(1«Start)/Hi)∧
Back ← Join·∾´<∘⊣Step¨<˘∘⊢

Count ← +´1+-˜˝∘⍉

•Show 2026 Apply˝⌽rules
•Show Count(≍⋈˜2026)Back˝rules
