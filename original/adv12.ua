°/$"_\n\n_"&fras"adv12.txt"
ParseMap ← ⊜∘⊸≠@\n
Init     ← ⍢(⊃⋅∘∘⊟₃∩₃□◇(⊡¯3)⊙∩◇ParseMap°⊟₃⊃↙₃↘₃|≠0⧻)
Index    ← ⊙◌≡≡⊢≡(⊟₃⊃(∘|⍚˜⋉⋅⊙⋅¤|⋅⋅⊙∘)°⊟₃)⟜(¤≡⊢)

# Big simplification: as in the example,
# usable exits are always come at the middle of the edges
# (even in the recursive expansion).

# Distances in the mundane maps
Exit ← ×[0_1 1_2 2_1 1_0]÷2-1
Dirs ← [¯1_0 0_1 1_0 0_¯1]
Move ← /↧≡(⬚∞↻)Dirs¤
Step ← ⊸(×⊙(˜⊏1_∞=@#))↧+1⊸Move
Cost ← ⊙◌≡⊡Exit⊙¤⊸⧻⍥Step∞
Dist ← Cost⍜⊡⋅∘⊃(⊡⊙(Exit⧻))⋅(˜↯∞⊙0⊸△)
AllD ← ≡◇Dist⇡4⊡2

# Distances in the recursive maps
# NextDists Map OldDists ← CurrDists(N×N×4) Map OldDists(K×4×4)
Move′ ← ≡≡≡⊡[2 3 0 1]≡(⬚∞↻)Dirs¤
Step′ ← ↧/↧+⊃(+1Move′|⤸¯1⊏◌|∘)
Cost′ ← ≡⊡°⊏≡⊡Exit⊙¤⊸⧻⍥Step′∞
Dist′ ← ⍜⊡⋅∘⊃(⊡⊙(Exit⧻)|⋅(˜↯∞˜⊂4△)|⊡⟜(⊡⊡⊡⊙(Exit⊸⧻))|⋅⊙∘)
AllD′ ← ≡◇(Cost′Dist′)⇡4⊡1⊙¤

⟜(◇˜⋉@T≡⊢)Init
⊡3_1˜⊡◌⍥(⟜(≡◇AllD′⊙¤))9⟜≡AllD Index
