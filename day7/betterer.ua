# Experimental!

# "A is at 10606,13707\nE is at 10379,13888\nB is +17,-161 from A\nC is -91,+60 from D\nG is +0,-0 from H\nSHOVEL is between F and C\nF is at 9960,13817\nD is between E and B\n"
"A is at 10606,13707\nE is at 10379,13888\n"

# &fras"input"

┌─╴Statement
  ~ {Id Data}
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

Prep
