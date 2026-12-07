⊜(□⊜□⊸(¬∊)", ")⊸≠@\n&fras"adv07.txt"
C ← ⨬(≍"between"|2)◇⊸(≍"at")⊡2
N ← ◴/◇⊂≡(□◇⊏⨬(0_5|0_3_5|¤0)⊸◇C)
F ← ◇⊃(-⊃(=⊡5)(=⊢))(⋕⊏2_3)
B ← ⊃(+◇⊃(×¯2=⊢)(∊⊏3_5))0_0
A ← ⊃(=◇⊢)(≡⋕◇⊏3_4)
S ← ≡(⨬(F|B|A)⊸◇C)⟜(¤N)
# ╭─ -- From the uiua-math library (not working in the 0.19.1 release)
Mgje ← ⊏⍏˜⋉1>1e¯12⊸⌵ ⍥(
  ↻₁⍣(⍜⊙⊢÷⟜(-⊞×⊙⊸⊢⊂0÷)°⊂⊸≡⊏⊢)◌⊚>1e¯12⌵⊸⊢
)⊸⧻
MInv ← |1 ⌅(⍜⍉(↘÷2⊸⧻) ⍣Mgje(⍤"Matrix has no inverse"0) ˜≡⊂˙⊞=°⊏|MInv)
Dot  ← /+×
Mmp  ← |2 ⌅(⊞Dot⊙⍉|◌⍜≡⊂Mgje)
# ----
M ← ⁅Mmp Mmp⊙MInv⟜˜Mmp⊸⍉S # minimum norm solution
⊏⊃(≡(⊢⊚≡◇≍¤){"X" "SHOVEL"}¤N)M
