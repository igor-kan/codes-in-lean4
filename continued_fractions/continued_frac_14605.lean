/-! # Continued Fraction Approximant (order 14605)
Preserves the floating-point specification `spec_continued_frac_14605` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14605`.
-/

/-- Floating-point continued fraction shift specification for order 14605. -/
def spec_continued_frac_14605 (x : Float) : Float :=
  x + 14605.0

/-- Reflexivity of `spec_continued_frac_14605` for all floating-point inputs. -/
theorem spec_continued_frac_14605_defined (x : Float) : spec_continued_frac_14605 x = spec_continued_frac_14605 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14605. -/
def cfConv_14605 (p prev : Nat) : Nat :=
  14605 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14605_pos (p prev : Nat) (h : prev > 0) : cfConv_14605 p prev > 0 := by
  dsimp [cfConv_14605]
  omega

/-- Base convergent step when `prev = 0` equals `14605 * p`. -/
theorem cfConv_14605_zero_prev (p : Nat) : cfConv_14605 p 0 = 14605 * p := by
  simp [cfConv_14605]

/-- Stepping `p` by `1` increases `cfConv_14605` by exactly `14605`. -/
theorem cfConv_14605_succ_p (p prev : Nat) : cfConv_14605 (p + 1) prev = cfConv_14605 p prev + 14605 := by
  dsimp [cfConv_14605]
  omega

/-- Monotonicity of `cfConv_14605` in both convergent arguments. -/
theorem cfConv_14605_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14605 p1 r1 ≤ cfConv_14605 p2 r2 := by
  dsimp [cfConv_14605]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14605_injective_p {p1 p2 prev : Nat} (h : cfConv_14605 p1 prev = cfConv_14605 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14605] at h
  omega

/-- Remainder of `cfConv_14605 p prev` modulo `14605` matches `prev % 14605`. -/
theorem cfConv_14605_mod (p prev : Nat) : cfConv_14605 p prev % 14605 = prev % 14605 := by
  dsimp [cfConv_14605]
  exact Nat.mul_add_mod 14605 p prev

#guard cfConv_14605 0 1 == 1
#guard cfConv_14605 1 0 == 14605
#guard cfConv_14605 1 1 == 14606
