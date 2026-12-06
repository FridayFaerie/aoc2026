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

P₁ Input
