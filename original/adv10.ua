⊜(□≡°□)⊸≡◇⧻⊜(□⊗"#.@S")⊸≠@\n&fras"adv10.txt"
Dir   ← [¯1_0 0_1 1_0 0_¯1]
Move  ← /↧≡(⬚∞↻)Dir¤
Step  ← ⊸(×⊙(˜⊏1_∞=0))↧+1⊸Move
Cost  ← /+˜≡⊡¤⊙(⊚=3)⍥Step∞
Part₁ ← Cost⊸(˜⊏∞_0=2)

StepTo   ← ≡˜⊡⤸1⟜(±⊡⊣)˜⊟⊸+¤
AllSteps ← ⊏⊚¬⊸≡≍¤⟜(≡StepTo Dir∩¤)
Next     ← ◴⊙◌◡(/◇⊂≡(□AllSteps))
Check    ← /+˜∊⊙(¤≡(↘1)⊚=3)

# Version A - avoids the last places (very slow)
# F     ← ⊃(⋅∘)(⊙◌)⊏⊚¬⊸∊⊃(⊙⋅∘)(⋅∘)⊙⟜Next
# Part₂ ← ⊙⋅⋅◌⍢(⊙F+1|¬Check◌◌)0¤¤[]∩¤⊚⊸=2

# Version B - uses a guess on the count (runs in ~20m)
Guess ← ⌈÷√⧻⊚=2⟜Part₁
Init  ← ⊙(∩¤⊚⊸=2)⍥Step∞⊸(˜⊏∞_0=3)⟜Guess
Trim  ← ⊃⋅∘⊙◌⊃(⊏⊚>⊃⊙⋅⋅⋅⋅∘⋅⋅∘)⋅⊙⋅⋅⊙∘
F     ← +1Trim◡(≡/↥˜⊡)⊙(˜⊙∘)⊙⟜Next
Part₂ ← ⊙◌˜⊡⊙⋅(⊢⊚=3⊢)⍢F(¬Check◌)Init

&p/×≡◇Part₂⟜(&p/×≡◇Part₁)
