# Experimental!

# $ A is at 10606,13707
# $ B is +17,-161 from A
# $ C is -91,+60 from D
# $ E is at 10379,13888
# $ G is +0,-0 from H
# $ SHOVEL is between F and C
# $ F is at 9960,13817
# $ D is between E and B

&fras"input"

Preprep ← /$"_\n_"⊜(
  ⍡(⍩°$"_ is at _,_"
    □$"_ is at _,_"
  | ⍩°$"_ is _,_ from _"
    ◡(⍜□₄(⊏3_1_2_0)⊙∩(⍜↙₁(⨬(@+|@-)=@+)))
    ∩$"_ is _,_ from _"
    □$"_\n_"
  | ⍩°$"_ is between _ and _"
    ◡$"_ is between _ and _"
    ⊙(
      □₃
      ⊃(⊏1_2_0)(⊏2_1_0)
      ∩($"_ is _+2_" °□₃)
    )
    □$"_\n_\n_"
  | ∘
  )
)⊸≠@\n

Prep ← ⊜(
  °$"_ is _"
  ⊙⍡(
    □₄ 0 0 ⍩°$"at _,_"
  | □₄ 1 ⍩°$"_,_ from _"
  | □₄ 2 0 ⍩°$"between _ and _"
    # | □₄ 3 0 ⍩°$"_+2_"
  )
  □
)⊸≠@\n

FindLocation ← |3.3 (
  ⊚⊸≡(≍)□
  ⍤1 ≠₀⊸⧻
  ⊙[]
  ∧(
    ⍜⊙◌(
      ⍜⊙◌⊸⊏
      ⍣(
        ⨬(⊂∩⋕◌
        | +⊙FindLocation⊂∩⋕
        | ÷₂+⍜⊙◌(FindLocation)⊙FindLocation◌
          # | +⊙×₂⍜⊙◌(FindLocation)⊙FindLocation◌
        ) °□₄
      )([]◌)
    )
    ⊂
  )
)

Prep
# FindLocation"X"
# ⊙(◌◌) FindLocation"SHOVEL"
⟜∘
≡⌟₂(⍣(□FindLocation?°□)(□[]))
◴
⧻
