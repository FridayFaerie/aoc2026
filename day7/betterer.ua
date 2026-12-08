# Experimental!

# "A is at 10606,13707\nE is at 10379,13888\nB is +17,-161 from A\nC is -91,+60 from D\nG is +0,-0 from H\nSHOVEL is between F and C\nF is at 9960,13817\nD is between E and B\n"
"A is at 10606,13707\nE is at 10379,13888\nB is +17,-161 from A\nC is -91,+60 from D\nG is +0,-0 from H\nSHOVEL is between F and C\nF is at 9960,13817\nD is between E and B\n"
# "A is at 10606,13707\nE is at 10379,13888\n"
# &fras"input"

┌─╴Statement
  ~ {Type Names Data}
  # 0 : A     : X (identity)
  # 1 : A B   : X (B = A + X)
  # 2 : A B C : X (2A = B + C)
  # 3 : A B   : X (2A = B)
└─╴

Prep ← (
  °/$"_\n_"
  ↘₋₁

  ≡◇⍡(
    Statement0□⊙(⊂∩⋕)⍩°$"_ is at _,_"
  | Statement1 ˜⊙∘ ⍜∪∘(⊂∩□) ⊙(⊂∩⋕)⍩°$"_ is _,_ from _"
  | Statement2⊙0_0□₃ ⍩°$"_ is between _ and _"
  | Statement¯1⊙0_0 ⍤1 0
  )
)

ReduceStatement ← (|4.3
  ⨬(⍤ 0 1
  | # B = A + X
    ⍣(0 ⊙+⍜(⊙◌◌)(get)
    | 0 ⊙+⍜⊙(◌◌)(get)
    )°□₂
  | # 2A = B + C
    ⍤ 999 0
  | # 2A = B
    ⍤ 999 0
  )
)

Reduce ← (|3.2
  # Reduce(statements,new_knowns,all_knowns)
  # -> statements',all_knowns'

  ◡≡⌟(=₁/+¬has Statement.Names) # find statements with 1 unknown
  ⊃(▽¬|▽)
  ⊙⊙⊙[]
  ?
  # ⊙∧(
  #  ReduceStatement°Statement
  # )
)

FindKnowns ← (|1.2
  # FindKnowns(statements)
  # -> statements', new_knowns
  ≡(◇=₀)⊢⊸⍉
  ⊃(▽¬|▽)
  ⊙(map◌≡°Statement)
)

⊙[]
Prep
FindKnowns
Reduce
