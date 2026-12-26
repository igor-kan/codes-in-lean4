/-! # Continued Fraction Approximant (order 14235)
Preserves the floating-point specification `spec_continued_frac_14235` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14235`.
-/

/-- Floating-point continued fraction shift specification for order 14235. -/
def spec_continued_frac_14235 (x : Float) : Float :=
  x + 14235.0

/-- Reflexivity of `spec_continued_frac_14235` for all floating-point inputs. -/
theorem spec_continued_frac_14235_defined (x : Float) : spec_continued_frac_14235 x = spec_continued_frac_14235 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14235. -/
def cfConv_14235 (p prev : Nat) : Nat :=
  14235 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14235_pos (p prev : Nat) (h : prev > 0) : cfConv_14235 p prev > 0 := by
  dsimp [cfConv_14235]
  omega

/-- Base convergent step when `prev = 0` equals `14235 * p`. -/
theorem cfConv_14235_zero_prev (p : Nat) : cfConv_14235 p 0 = 14235 * p := by
  simp [cfConv_14235]

/-- Stepping `p` by `1` increases `cfConv_14235` by exactly `14235`. -/
theorem cfConv_14235_succ_p (p prev : Nat) : cfConv_14235 (p + 1) prev = cfConv_14235 p prev + 14235 := by
  dsimp [cfConv_14235]
  omega

/-- Monotonicity of `cfConv_14235` in both convergent arguments. -/
theorem cfConv_14235_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14235 p1 r1 ≤ cfConv_14235 p2 r2 := by
  dsimp [cfConv_14235]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14235_injective_p {p1 p2 prev : Nat} (h : cfConv_14235 p1 prev = cfConv_14235 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14235] at h
  omega

/-- Remainder of `cfConv_14235 p prev` modulo `14235` matches `prev % 14235`. -/
theorem cfConv_14235_mod (p prev : Nat) : cfConv_14235 p prev % 14235 = prev % 14235 := by
  dsimp [cfConv_14235]
  exact Nat.mul_add_mod 14235 p prev

#guard cfConv_14235 0 1 == 1
#guard cfConv_14235 1 0 == 14235
#guard cfConv_14235 1 1 == 14236
