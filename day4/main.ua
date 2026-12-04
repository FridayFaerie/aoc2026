┌─╴Day₄
  Input ← &fras"input2"
  Prep ← (
    ⊜□⊸≠@\n
    ≡(□₂↥₁⧻▽⊸≠0⊸◴ ⊗"?roygbv"°□)
  )
  RemoveEmpty    ← ▽>0/+≠0⊸⍉
  MatchCharacter ← ⨬(¯1|↥|⨬¯1∘⊸=) ↧₂+1◡↧
  Match          ← ≡MatchCharacter
  CheckRows ← (
    RemoveEmpty
    >₁⊸⧻ # skip row set with just one row
    ⨬1(
      /Match
      ≥0/↧
    )
  )
  SolveRow ← |2 (
    ◡⬚0⧈⌞∘
    CheckRows
    # return if they match, recur with size+1 if not
    ⨬(SolveRow+₁)∘
  )

  P ← (
    Prep
    /+≡(
      °□₂
      # skip rows with only one char
      ⊸≠₁
      ⨬1SolveRow
    )
  )

  ┌╶╶test
    ⍤⤙≍ 16 P $ rgbrgbrgbr
             $ ?rv
             $ o??v???y
             $ ??bg?v??
             $ ??b?????
             $ ???
    ⍤⤙≍ 2 P $ ?rv
    ⍤⤙≍ 5 P $ o??v???y
    ⍤⤙≍ 4 P $ ??bg?v??
    ⍤⤙≍ 1 P $ ??b?????
    ⍤⤙≍ 1 P $ ???
    ⍤⤙≍ 3 P $ rgb
  └╶╶

  P Input
└─╴
