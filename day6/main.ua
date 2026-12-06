# Experimental!

Input ← $ 7-8
        $ 6-9,8
        $ 1-4,6
        $ 5-7,6,2
        $ 9-2,4
        $ 3-1
        $ 8-3

Input ← &fras"input"

Parse ← /(⊂∩°□)⊜(
  ⊜⋕↧⊸⊃(≠@,)(≠@-)
  °⊂
  ♭
  ≡⌞⊂
  □
)⊸≠@\n

InsertLink ← (|2
  °⊂
  ⍜∪∘(◡has)
  ⨬(˜insert|insert ⍜∪∘⍜⊙°□⊂ ⊸⊙⟜get)
)

InsertLinks ← InsertLink ⊙InsertLink ⊸⇌

Prep ← (
  map[][] Parse
  ⍢(˜InsertLinks ⊙°⊂|≠₀⧻◌)
  ⊙◌
)

FindCorner ← (
  ⊸°map
  ⍜◌(⊢⊚=₂≡◇⧻)
  ˜⊏
)

FindNextEdge ← |3.2 (
  # seen_edges[] current_edge map
  # returns

  ⍢(⟜⊣ ◴⊂ ⊙(
      ⊸get
      ≡◇⧻◇◡get
      ▽<₄
    )
  | ≠₂◇⧻get⊣⊙◌)
  ⊙◌
)

FindRow ← (
  ◇⊢◡get
  ⟜˜⊂
  ˜FindNextEdge
)

FindNextRows ← |2 (
  ¤

  ⍢(◡(get⊣)
    ⊸≡⌟(▽¬˜⊸∊°□⊙♭)
    ˜⊂⍉
  | ≠⊙⧻⧻♭
  )
  ⊙◌
)

FindCenter ← ⊙◌⍢(↘₁ ↘₋₁|>₁⧻)♭

P₁ ← (
  Prep Input
  FindCorner
  FindRow
  FindNextRows
  FindCenter
)

Pos₁ ← 47_30
Pos₂ ← 29_59

P₂ ← (
  Prep Input
  FindCorner
  FindRow
  FindNextRows
  ⊃(♭⊚=₁
  | ♭⊚=₂
  | -⊃(♭⊚=₁|♭⊚=₂₀₂₆)
  )
  -           # Find my vector 1->2
  - Pos₁ Pos₂ # Find real vector 1->2
  ÷           # Find any scaling and flipping (this only works for no-rotations)
  ×           # Convert my vector 1->2026 to real 1->2026
  +Pos₁       # Find real O->2026
)

⊃P₁P₂ Input
