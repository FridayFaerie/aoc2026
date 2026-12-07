# Experimental!

# $ A is at 10606,13707
# $ E is at 10379,13888
# $ B is +17,-161 from A
# $ C is -91,+60 from D
# $ G is +0,-0 from H
# $ SHOVEL is between F and C
# $ F is at 9960,13817
# $ D is between E and B

&fras"input"

┌─╴Statement
  ~ {Names Data}
└─╴

Prep ← (
  °/$"_\n_"
  ↘₋₁
  ≡◇⍡(
    Statement□⊙(⊂∩⋕)⍩°$"_ is at _,_"
  | ˜Statement ⍜∪∘(⊂∩□) ⊙(⊂∩⋕)⍩°$"_ is _,_ from _"
  | Statement⊙0_0□₃ ⍩°$"_ is between _ and _"
  )
  # ⊸(◌?⊡⊚=□"FKFQ"⊢⊸⍉)
  ⊙(map[][])
)

FindSolvable ← (
  ⊢⊸⍉
  ⊸⍜(⊙⋅⊙)(|2 ≡⌟(=₁/+¬≡⌟◇(has)°□))

  ⊙⊃(⊚¬)⊚
  ⟜˜⊏
  ⍜∪∘˜⊏
)
SolveSolvable ← ⊙∧(
  -₁◇⧻⊸⊢
  ⨬(insert°□⊙°□°⊟
  | ˜∩°□°⊟
    ⊙(
      °⊟
      ⍣(⊙˜⊙∘1⊙◇⊸get|¯1⍜∪∘◇⊸get)
    )
    ˜insert+×
  | ∩°□°⊟
    ⍜∪∘(
      °⊟₃
      ⍣(˜insert˜-×₂⊙⍣(˜⊙∘⊙⊸get|⍜∪∘⊸get)⍜⊙(◌◌)⊸get
      | insert⊸⊙(÷₂+⊃(⋅get|∪get))
      )
    )
    ◌
  )
)

Solve ← FindSolvable SolveSolvable

Prep
FindSolvable
⍢(Solve|≠₀⋅⧻)
◌◌
get"SHOVEL"
