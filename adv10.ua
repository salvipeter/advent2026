≡◇(□⋉"#.@S"⊜∘⊸≠@\n)°/$"_\n\n_"&fras"adv10.txt"
Dir   ← [¯1_0 0_1 1_0 0_¯1]
Move  ← /↧≡(⬚∞↻)Dir¤
Step  ← ⊸(×⊙(˜⊏1_∞=0))↧+1⊸Move
Cost  ← /+˜≡⊡¤⊙(⊚=3)⍥Step∞
Part₁ ← Cost⊸(˜⊏∞_0=2)

# Per robot: moves in 4 dirs, start index, shelter index
Label ← ⊙◌⍥(⊸×↥⊸(/↥≡(⬚0↻)Dir¤))∞⊃(↯⊃△(×⊸\+♭=2)|±)
Cells ← ≡(⊚=)⊙¤+1⇡⊸(/↥♭)⊸Label
Moves ← ≡(-⊃(×⊃(=⊸⧻|-⇡⊸⧻)|∘)˜⋉⊸(+¤))Dir¤
Prep  ← ⊃(≡Moves|≡(˜⋉2)⋅∘|≡(˜⋉3)⋅∘)⟜(≡⊡⊙¤)Cells

# k = 2: BFS with a dense visited mask
Pairs  ← ≡(♭⊞+×⊸⧻)°⊟
Code   ← +⊃(×⊙⊢|⋅⊣)
Next   ← ◴♭≡˜⊏⊙¤
Filter ← ⟜⍜⊏⋅1⊸(˜▽⟜(¬⊏))
TwoIn  ← ⊃(Pairs⋅∘|¤Code⊙◌|↯⊙0˙×|0|Code⊙⋅⋅∘)⊸(⧻⊢⊢)
Two    ← ⋅⋅⋅⊙◌⍢(⊙⊙⊙(+1)⊙Filter⟜Next)⋅(¬∊⊙⋅⋅∘)TwoIn
# In each iteration: encoded-move-pairs last visited counter goal

# k > 2: search under a dynamic bound
High   ← ⊂⟜(¤/↥≡(⊡⍉˜⊏)¤)⍉
Evolve ← ⟜(≡▽¤≤⊙⊸⊣)-1⊙⊸(High◴⍉≡♭⍉≡≡⊏¤↘¯1⊙°{⊙⊙∘})
Search ← =0/↧⊣⋅⊙◌⍢Evolve⋅(×⊃(>0|≠∞)/↧⊣⊙◌)
Start  ← High¤⊙(⋅⊙∘°{⊙⊙∘})
Sweep  ← ↯˙⊟√⊸⧻⊙◌⍥(⊃(↧⊃(∘|+1/↧≡˜⊏¤)|⋅∘))∞
Init   ← ⍜⊏⋅0⊃(Code⊃(⋅(⧻⊢⊢)|∘)|↯⊙∞˙×⧻⊢⊢⋅∘|Pairs⋅∘)
Table  ← ⟜(≡(Sweep Init⊃(⊏⊙⋅∘)⊏)⊙∩¤)⧅<2⇡⊸⧻
MakeC  ← {⊙⊙∘}⊃(≡⍉⍉|Table)⊙⋅∘
Bound  ← ⊙⋅◌⍢(+1|¬Search)⊸(⊢⊣)⊸Start⊃(⋅∘|MakeC)
# in each bound-increasing iteration:
# bound-countdown positions+bounds {moves robot-index-pairs goal-dists}

Part₂ ← ⨬(Two|Bound)>2⊸⧻Prep

&p/×≡◇Part₂⟜(&p/×≡◇Part₁)
