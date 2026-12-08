# Experimental!

"A is at 10606,13707\nE is at 10379,13888\nB is +17,-161 from A\nC is -91,+60 from D\nG is +0,-0 from H\nSHOVEL is between F and C\nF is at 9960,13817\nD is between E and B\n"
# "A is at 10606,13707\nE is at 10379,13888\n"
# &fras"input"

┌─╴Statement
  ~ {Id Data}
  # A: X (identity)
  # A B: X (B = A + X)
  # A B C: [0 0] (2A = B + C)
└─╴

Prep ← (
  °/$"_\n_"
  ↘₋₁

  ≡◇⍡(
    Statement□⊙(⊂∩⋕)⍩°$"_ is at _,_"
  | ˜Statement ⍜∪∘(⊂∩□) ⊙(⊂∩⋕)⍩°$"_ is _,_ from _"
  | Statement⊙0_0□₃ ⍩°$"_ is between _ and _"
  | Statement⊙0_0
  )
)

Reduce ← (
  # |3.2
  # Reduce(statements,new_knowns,all_knowns)
  # -> statements',all_knowns'
)

FindKnowns ← (|1.2
  # FindKnowns(statements)
  # -> statements', new_knowns
  =₁≡◇⧻⊢⊸⍉
  ⊃(▽¬|▽)
  ⊙(?map≡°Statement)
)

Prep
FindKnowns
Reduce
