data ← ((⊢-˜¬×+`)∘∊⟜", "⊔⊢)¨•file.Lines"adv07.txt"
Classify ← "at"⊸≡◶⟨"between"⊸≡,2⟩2⊸⊑
Names ← ⍷·∾´(<∘⊢⊑˜¨Classify⊑⟜⟨0‿5,0‿3‿5,⟨0⟩⟩⊢)¨
Parse ← •ParseFloat('+'=⊑)◶⟨⊢,1⊸↓⟩ # •ParseFloat "+42" is an error
Find ← ⊣≡¨<∘⊢
From ← ((⊣Find⊑∘⊢)-(⊣Find 5⊸⊑∘⊢))⋈·Parse¨2‿3⊸⊏
Between ← ((¯2×⊣Find⊑∘⊢)+(⊣Find 3⊸⊑∘⊢)+(⊣Find 5⊸⊑∘⊢))⋈0‿0˙
At ← (⊣Find⊑∘⊢)⋈·Parse¨3‿4⊸⊏
System ← (⊑˘⋈1⊸⊑˘)·><∘⊣Classify∘⊢◶⟨From,Between,At⟩¨⊢
# ╭─ -- From bqn-libs/matrix.bqn (slightly edited)
MP ← +˝∘×⎉1‿∞
H  ← +⍉
qr ← {
  p‿c ← {𝕏˜}¨⍟0 ⋈‿≍
  UInverse ⇐ {
    1≥≠𝕩 ? ÷𝕩 ;
    l ← ≠𝕩
    m ← ⌈l÷2
    ai‿di ← UInverse¨ m‿m(↑P↓)𝕩
    b ← (m P m-l)↑𝕩
    x ← - ai MP b MP di
    z ← 0 ⥊˜ (l-m) P m
    ∾ (ai P x) C (z P di)
  }
  Inverse ⇐ UInverse⊸MP⟜H˜´
  Decompose ⇐ {
    !2==𝕩 ⋄ !≥´≢𝕩
    {QR: 1<n←¯1⊑≢𝕩 ?
      m ←⌈n÷2
      a0←m↑˘𝕩
      a1←m↓˘𝕩
      q0‿r0←QR a0
      q1‿r1←QR a1 - q0 MP t ← q0 H⊸MP a1
      ⟨q0∾˘q1 , (r0∾˘t)∾(-n)↑˘r1⟩
    ;
      𝕩 (÷⟜⊑ ⋈ ⊢) √ H⊸MP 𝕩
    }𝕩
  }
}
Inverse ← qr.Inverse qr.Decompose
# ----
Matrix ← ((⍉MP·Inverse⊢MP⍉)∘⊑MP 1⊸⊑)(Names System⊢)
Solve ← (××·⌊0.5+|)¨("SHOVEL"‿"X"⊸(⊐˜)∘Names)⊏Matrix
•Show Solve data
