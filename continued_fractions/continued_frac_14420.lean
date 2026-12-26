/-! # Continued Fraction Approximant (order 14420)
Preserves the floating-point specification `spec_continued_frac_14420` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14420`.
-/

/-- Floating-point continued fraction shift specification for order 14420. -/
def spec_continued_frac_14420 (x : Float) : Float :=
  x + 14420.0

/-- Reflexivity of `spec_continued_frac_14420` for all floating-point inputs. -/
theorem spec_continued_frac_14420_defined (x : Float) : spec_continued_frac_14420 x = spec_continued_frac_14420 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14420. -/
def cfConv_14420 (p prev : Nat) : Nat :=
  14420 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14420_pos (p prev : Nat) (h : prev > 0) : cfConv_14420 p prev > 0 := by
  dsimp [cfConv_14420]
  omega

/-- Base convergent step when `prev = 0` equals `14420 * p`. -/
theorem cfConv_14420_zero_prev (p : Nat) : cfConv_14420 p 0 = 14420 * p := by
  simp [cfConv_14420]

/-- Stepping `p` by `1` increases `cfConv_14420` by exactly `14420`. -/
theorem cfConv_14420_succ_p (p prev : Nat) : cfConv_14420 (p + 1) prev = cfConv_14420 p prev + 14420 := by
  dsimp [cfConv_14420]
  omega

/-- Monotonicity of `cfConv_14420` in both convergent arguments. -/
theorem cfConv_14420_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14420 p1 r1 ≤ cfConv_14420 p2 r2 := by
  dsimp [cfConv_14420]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14420_injective_p {p1 p2 prev : Nat} (h : cfConv_14420 p1 prev = cfConv_14420 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14420] at h
  omega

/-- Remainder of `cfConv_14420 p prev` modulo `14420` matches `prev % 14420`. -/
theorem cfConv_14420_mod (p prev : Nat) : cfConv_14420 p prev % 14420 = prev % 14420 := by
  dsimp [cfConv_14420]
  exact Nat.mul_add_mod 14420 p prev

#guard cfConv_14420 0 1 == 1
#guard cfConv_14420 1 0 == 14420
#guard cfConv_14420 1 1 == 14421
