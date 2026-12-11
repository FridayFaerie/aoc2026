# Experimental!

[2026]

&fras"input"

# $ acc = acc + 48 if acc < 460
# $ acc = 1538 - acc
# $ acc = 2109 - acc if acc > 1055
# $ acc = acc + 513
# $ acc = acc + -8 if acc > 1554
# $ acc = 3937 - acc
# $ acc = 4773 - acc if acc > 2385
# $ acc = acc + 1 if acc > 2380
# $ acc = 4765 - acc if acc < 2382
# $ acc = acc + -1 if acc < 2384
# $ acc = 4769 - acc if acc < 2385
# $ acc = acc + -359

Parse ← ⊜(
  ⍡(⊙(
      ⊙(⋕↘₂)⊸(=@<⊢)
    )⍩°$"_ if acc _"
  | ⊙(2 0)
  )
  ⍡(1⋕⍩°$"acc = acc + _"
  | ¯1⋕⍩°$"acc = _ - acc"
  )
  □₄
  ⊏[2 3 0 1]
)⊸≠@\n

P₁ ← ∧(|2
  °□₄
  ⍜⊙⊙(◌◌)(
    ⨬(⊸>|⊸<|1◌)
  )
  ⊃(⋅⋅∘|⊙⊙◌)
  ⨬(◌◌|+˜⊙×)
)

UnStatement ← ⍆(|2
  # input, statement
  # -> outputs
  °□₄
  ⨬(|4 ◡(
      ⊙(◌◌)
      ▽⊸≤
    )
    ⊂ ⊙(
      ⊙(×⊙-)
      ▽⊸≥
    )
  | |4 ◡(
      ⊙(◌◌)
      ▽⊸≥
    )
    ⊂ ⊙(
      ⊙(×⊙-)
      ▽⊸≤
    )
  | ×⊙-◌
  )
  ◴
)

P₂ ← (
  # statements, number
  ⇌
  ⟜⧻
  ⊙(
    ⍥(□[])+₁
    ⤚⍜⊢(□◌)
  )
  ⍢( # loop
    ⊙(
      ⊣⊚↘₋₁≠₀⊸≡◇⧻
      ⟜(⊙⍜⊙⊏(□⊙◌) ◇°⊂ ◡⊏)
    )
    ⊃(⋅⊙⊙⋅∘|⊙⊙⊙⊙∘)
    ˜∊⍜∪∘(°□⊡)
    ⨬(◡˜⊏
      ⊃(⋅⊙∘|⊙⋅◌)
      ⊙⊙UnStatement
      ⊙(
        +₁
        ˜∘
        ⍜⊙⊏ (□˜◇(◴⊂))
      )
    | ⊙(◌◌)
    )
  | ↘₋₁≡◇⧻◌
    ≠₀/+
  )
)

Parse
P₂
⊙◌◌
⊣
◇⧻
