# Experimental!

# "A is at 10606,13707\nE is at 10379,13888\nB is +17,-161 from A\nC is -91,+60 from D\nG is +0,-0 from H\nSHOVEL is between F and C\nF is at 9960,13817\nD is between E and B\n"
# "A is at 10606,13707\nE is at 10379,13888\nB is +17,-161 from A\nC is -91,+60 from D\nG is +0,-0 from H\nSHOVEL is between F and C\nF is at 9960,13817\nD is between E and B\n"
# $ A is at 1,1
# $ B is +1,+1 from A
# $ C is +3,+3 from A
# $ B is between D and C
# $ 
&fras"input"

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

SolveValues ← (|4
  ⨬(|3 insert
  | |3 # B = A + X
    ⍣(insert ⊙+⍜(⊙◌◌)(⊸get)
    | insert ⍜⊙◌(˜-)⍜⊙(◌◌)(⊸get)
    )°□₂
  | |3 # 2A = B + C
    ⍣(|4 ⍜⊙(◌◌)(⊸get)
      ⍣(⍜(◌◌)⊸get|⊙˜∘⍜(⊙◌◌)(⊸get))
      ⍜⊙◌+×₂
      insert
    | |4 ⊙⊙(⊸get)
      ⍜(⊙◌◌)⊸get
      ⊙(÷₂+)
      insert
    )°□₃⊙◌
  | |3 # 2A = B
    ⍣(insert⊙(×₂⊸get)
    | ˜insert⍜⊙◌(÷₂⊸get)
    )°□₂⊙◌
  )
)

Reduce ← (|2.2
  # Reduce(statements,all_knowns)
  # -> statements',all_knowns'

  # find statements with <2 unknown
  ◡≡⌟(<₂/+¬≡⌟has Statement.Names)
  ⊙∧(|2
    °Statement
    SolveValues
  ) ⊃(▽¬|▽)

  ?
  # find statements with 2 unknowns
  ◡≡⌟(=₂/+¬≡⌟has Statement.Names)
  ×⊙⊸≡(=₂ Statement.Type)
  ?
  ⊙⊙⊙[]
  ⊙∧(|3.2
    °□₃ ⊙◌◌°Statement

    ⍣(|5.2 ⍜⊙(◌◌)⊸get ⊙⊙⊙⊙∘
      ⍩(⍤ 0 1) ◌◌◌
    | |5.2 ⊙⍣(⊙⊸get|˜⊙⊸get)
      ⊸(Statement 3 ⊙0_0□₂⊸⊂@2)
      ⊙(⍜⊙◌⊂¤Statement 1□₂⊂@2)
      ⍜⊙◌⊂¤
    )
  ) ⊃(▽¬|▽)
  ⊂⊙˜∘
)

FindKnowns ← (|2.2
  # FindKnowns(statements, knowns)
  # -> statements', knowns'

  ≡(◇=₀)⊢⊸⍉
  ⊃(▽¬|▽)
  ⊙(map◌≡°Statement)
  ⊙⊂
)

⊙[]
Prep
⍥(Reduce)29
◌
°map
∧(&p &p"DELETETHIS" &p)
