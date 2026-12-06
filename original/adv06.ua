Data      ← ⊜(□⊜⋕¬⊸∊"-,")⊸≠@\n&fras"adv06.txt"
Lights    ← ◴/◇⊂
Pairs     ← ⨬(⨬([]|↙1)|⋅(↘1))⤚⊃(=⊢)(∊↘1)
Connected ← □/◇⊂≡⊸⍚˜Pairs
Wires     ← ⊙◌≡(⊟⟜◇Connected)⊃Lights□ Data
Corners   ← ≡(°□⊢)▽⊸≡(=2⧻°□⊣)Wires
ToLights  ← °□⊣⊢▽⌕8⊸≡⊢Wires
NextDist  ← ◴/◇⊂◇≡(⊣⊢▽⌕⟜(⊸≡⊢Wires))⊢
NextNew   ← ⊂□⊸(▽¬/+⊸(≡◇∊⊙□)⟜NextDist)
Candidate ← ≡(°□⊢⍥NextNew40¤□¤)Corners
Distance  ← -1⧻⊙◌⍢(NextNew|¬◇∊⊢)¤□¤
# Part 1
⊢▽⊸≡(/×∊Candidate)◴/⊂Candidate
# Part 2
XY ← [0_3 1_3] # correct rotation, see below
F  ← ÷2-40≡/+⊏XY≡Distance⊙Corners
+F2026˜-47_30F1
# Explanation
# -----------
# Looking at
#   ⊞Distance[1 2 3 2026]Corners
# ╭─
# ╷ 63 17 49 31
#   16 64 38 42
#   67 13 35 45
#   31 49 37 43
#               ╯
# we can see that the first and second corners are not adjacent,
# since the distances to them sum to 80 (twice the edge size).
# We also know that ⊣Corners has the smallest coordinates,
# since the coordinates of points 1, 2 and 3 are [by definition]
#   (47,30), (29,59) and (56,35)
# and their positions relative to the corners are apparent
# from the table above.
# So we have
#   C1 --- C3
#    |      |
#    |      |
#   C4 --- C2
# where C4 has the minimal coordinates.
# Denoting the distance to Ci by Di, we have
#   D4 + D2 = 40 + 2y   and   D4 + D1 = 40 + 2x
# so from the first line of the table above:
#   31 + 17 = 40 + 2y   and   31 + 63 = 40 + 2x
#         y = 4         and         x = 27
# where (x,y) is in a coordinate system with C4 as the origin.
# But in the problem's system this point is (47,30),
# which means that C4 = (47-27,30-4) = (20,26).
#
# In the same manner, we can use the last row from the table:
#   43 + 49 = 40 + 2y   and   43 + 31 = 40 + 2x
#         y = 26        and         x = 17
# so, adding C4, we have (20+17,26+26) = (37,52).
