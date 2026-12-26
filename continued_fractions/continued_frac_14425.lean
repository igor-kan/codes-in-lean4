/-! # Continued Fraction Approximant (order 14425)
Preserves the floating-point specification `spec_continued_frac_14425` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14425`.
-/

/-- Floating-point continued fraction shift specification for order 14425. -/
def spec_continued_frac_14425 (x : Float) : Float :=
  x + 14425.0

/-- Reflexivity of `spec_continued_frac_14425` for all floating-point inputs. -/
theorem spec_continued_frac_14425_defined (x : Float) : spec_continued_frac_14425 x = spec_continued_frac_14425 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14425. -/
def cfConv_14425 (p prev : Nat) : Nat :=
  14425 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14425_pos (p prev : Nat) (h : prev > 0) : cfConv_14425 p prev > 0 := by
  dsimp [cfConv_14425]
  omega

/-- Base convergent step when `prev = 0` equals `14425 * p`. -/
theorem cfConv_14425_zero_prev (p : Nat) : cfConv_14425 p 0 = 14425 * p := by
  simp [cfConv_14425]

/-- Stepping `p` by `1` increases `cfConv_14425` by exactly `14425`. -/
theorem cfConv_14425_succ_p (p prev : Nat) : cfConv_14425 (p + 1) prev = cfConv_14425 p prev + 14425 := by
  dsimp [cfConv_14425]
  omega

/-- Monotonicity of `cfConv_14425` in both convergent arguments. -/
theorem cfConv_14425_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14425 p1 r1 ≤ cfConv_14425 p2 r2 := by
  dsimp [cfConv_14425]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14425_injective_p {p1 p2 prev : Nat} (h : cfConv_14425 p1 prev = cfConv_14425 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14425] at h
  omega

/-- Remainder of `cfConv_14425 p prev` modulo `14425` matches `prev % 14425`. -/
theorem cfConv_14425_mod (p prev : Nat) : cfConv_14425 p prev % 14425 = prev % 14425 := by
  dsimp [cfConv_14425]
  exact Nat.mul_add_mod 14425 p prev

#guard cfConv_14425 0 1 == 1
#guard cfConv_14425 1 0 == 14425
#guard cfConv_14425 1 1 == 14426
