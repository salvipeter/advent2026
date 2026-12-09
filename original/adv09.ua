Chars ← "#.|-F7LJ"
Box   ← "█*│─┌┐└┘"
⊜≡(⊢⊚=Chars)⊸≠@\n&fras"adv09.txt"
Print ← ≡(&p≡(˜⊡Box)) # for debugging

# General direction order: top-right-bottom-left
Types ← [1_0_1_0 0_1_0_1 0_1_1_0 0_0_1_1 1_1_0_0 1_0_0_1]
Costs ← [0 0 2 3 5 7 11 13]
Conns ← [0_1_2_0_2_2_0_0
         0_1_0_2_0_2_0_2
         0_1_2_0_0_0_2_2
         0_1_0_2_2_0_2_0]
Move     ← ⊂⊂⊟⬚0↻¯1⟜≡(⬚0↻1)⟜(⬚0↻1)⟜≡(⬚0↻¯1)
Class    ← ⤸1_2≡(≡(≡˜⊡¤)¤)Conns Move
New      ← +2⋉Types⨬(≠0|±=2)=2/+⊸=2
Possible ← ⨬(1|New)±+∩(=2/+)⊸⊃(=0)(=2)
Next     ← ⨬(⊙◌|Possible◌)⊸=1
Cost     ← /+♭≡(≡(×+1+)⊙(×1000⇡⊸⧻))⇡⊸⧻≡≡(˜⊡Costs)
Part₁    ← ⍢(⟜Class≡≡Next|¬≍⟜(≡≡Next))

Dirs ← [¯1_0 0_1 1_0 0_¯1]
Open ← [2_4_5 3_5_7 2_6_7 3_4_6]
Step ← [[1_0 ¯1_0] [0_1 0_¯1] [0_1 1_0]
        [0_¯1 1_0] [¯1_0 0_1] [0_¯1 ¯1_0]]
Follow  ← ˜⊟⊢⟜(⊏⊢⊚¬⊸∊⟜(≡+¤⊢))⊙(˜⊡Step-2⊡)⟜⊢
LoopEnd ← ⊙⊢⊣⟜⍢(⊸Follow|≠1◡(⊡⊢)) # [path-start *] map
Loop    ← =1/+⌵-LoopEnd
Maybe   ← ×⊙(=1/+=0⊡⊙◌)=1◡⊡          # pos map class -> bool
Neigh   ← ˜⊏⊙(⊚≡∊Open)⟜≡⬚0⊡+Dirs∩¤   # pos map
ToLoop  ← ⊙◌˜⊏⊙⊚≡⊢⟜≡Loop⊙¤≡⊟⊙¤◡Neigh # pos map -> [pos]

NotIn  ← ⊡⊢⊚⤚(¬˜∊)         # [all] [bad] -> good
Choose ← ≡+¤⟜(˜⊏Dirs⊚±⊡⊙◌) # pos map class -> [pos]
Close  ← +2↧∩(⋉Step)⊸⇌≡-¤  # pos [pos1 pos2] -> i

# [bad pos] [pos bad] map class -> i
Fix ← ⊙(◌◌)Close⊙(⊟⊙◌)◡⋅⊙◌⊙(⊙⊢◌)◡(NotIn⊙◌)◡(Choose⊙◌)⊢⟜(⊟∩⊣)⇌

X     ← ⨬(⊙◌⊡◌|Fix⟜(⊟LoopEnd)⊂↙1)>0⊸⧻◡ToLoop # pos map class
Z     ← Part₁⟜Class≡≡(⨬(⊙◌⊡|X)◡Maybe)˙⊞⊟⇡⧻⟜(¤¤)⊙(¤¤)
Part₂ ← ⍢∘(¬⊸≍⟜Z)

⊸(&p Cost)Part₁⟜Class
⊸(&p Cost)Part₂
# ◌Print
∩◌
