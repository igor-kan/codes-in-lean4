/-! # Continued Fraction Approximant (order 14410)
Preserves the floating-point specification `spec_continued_frac_14410` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14410`.
-/

/-- Floating-point continued fraction shift specification for order 14410. -/
def spec_continued_frac_14410 (x : Float) : Float :=
  x + 14410.0

/-- Reflexivity of `spec_continued_frac_14410` for all floating-point inputs. -/
theorem spec_continued_frac_14410_defined (x : Float) : spec_continued_frac_14410 x = spec_continued_frac_14410 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14410. -/
def cfConv_14410 (p prev : Nat) : Nat :=
  14410 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14410_pos (p prev : Nat) (h : prev > 0) : cfConv_14410 p prev > 0 := by
  dsimp [cfConv_14410]
  omega

/-- Base convergent step when `prev = 0` equals `14410 * p`. -/
theorem cfConv_14410_zero_prev (p : Nat) : cfConv_14410 p 0 = 14410 * p := by
  simp [cfConv_14410]

/-- Stepping `p` by `1` increases `cfConv_14410` by exactly `14410`. -/
theorem cfConv_14410_succ_p (p prev : Nat) : cfConv_14410 (p + 1) prev = cfConv_14410 p prev + 14410 := by
  dsimp [cfConv_14410]
  omega

/-- Monotonicity of `cfConv_14410` in both convergent arguments. -/
theorem cfConv_14410_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14410 p1 r1 ≤ cfConv_14410 p2 r2 := by
  dsimp [cfConv_14410]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14410_injective_p {p1 p2 prev : Nat} (h : cfConv_14410 p1 prev = cfConv_14410 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14410] at h
  omega

/-- Remainder of `cfConv_14410 p prev` modulo `14410` matches `prev % 14410`. -/
theorem cfConv_14410_mod (p prev : Nat) : cfConv_14410 p prev % 14410 = prev % 14410 := by
  dsimp [cfConv_14410]
  exact Nat.mul_add_mod 14410 p prev

#guard cfConv_14410 0 1 == 1
#guard cfConv_14410 1 0 == 14410
#guard cfConv_14410 1 1 == 14411
