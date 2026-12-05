Add ← ⊣+10⊸×
Mul ← ×
Div ← ⌊∘÷˜
Rpl ← •ParseFloat('0'+⊣)(⊢+-˜´∘⊣×⊑⊸=)·•Fmt⊢
Oct ← +´(10⋆↕6)×8|8⊸Div⍟(↕6)
Bsp ← 10⊸Div
btn ← ⟨Oct,0‿7⊸Rpl,1‿9⊸Rpl,Bsp,9⊸Mul,2⊸Div,4⊸Add,9⊸Add,8⊸Mul⟩
Psh ← ⊢⊣⍟(9999⊸<)⊣◶btn
All ← ⍷·⥊(↕9)⊸(Psh⌜)
part1 ← All⍟3⟨0⟩
part2 ← ⊑(All⋈≠)∘⊑•_while_((≠∘⊣≠⊢)´)part1‿0
•Show +´¨part1‿part2            # 2591 is the first non-expressible
