# Experimental!
# $ [bksp] [9] [oct] [*6] [8] [/2] [*7] [1->9] [0->5]
$ [9] [oct] [/2]

Type ← ⊚⊂¬⊸/+˜∊"bo*/>"

Parse ← ⊜(
  ⊸Type↘₁↘₋₁
  ⊙□
  ⊟⨬(0⋕|1 10|2 8|3⋕↘₁°□|4⋕↘₁°□|5□⊜∘¬⊸⦷"->"°□)
)⊸≠@ 

PushButton ← |2 ×⊸<₁₀₀₀₀⨬(
  # takes in {a b} i
  # returns o
  +⊙×₁₀
| ⌊÷
| /(+×₁₀)⇌♭⍢(⊃(⊙⌊⊙÷₈|⊂⊙◿₈)|≠0◌)[]◌
| ×
| ⌊÷
| ⋕ ⍜⊙⊜∘˜≡⋅∘ ⊃⊣(⊸⦷⊢) ⊙°⋕
| ∘
)∩°□₁°□₂

PushButtons ← (
  ⧅⋅⋅1 3
  ≡(˜∧PushButton 0)
)

P₁ ← /+◴ PushButtons Parse ⊂"[*1] "

TryButtons ← |3.2 (
  # SeenList, input, ActionList -> SeenList, ActionList
  ⊸⊙˜(|2 ≡(PushButton))
  ⊸⊂ ⍜⊙◌▽ ¬◡∊
  ⊙(⊸⧻)
  ⨬(⊙◌|˜∧(˜TryButtons))˜≠₀
)

P₂ ← /+ ⊙◌ TryButtons [0] 0 Parse

P₂
