/-! # Continued Fraction Approximant (order 14415)
Preserves the floating-point specification `spec_continued_frac_14415` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14415`.
-/

/-- Floating-point continued fraction shift specification for order 14415. -/
def spec_continued_frac_14415 (x : Float) : Float :=
  x + 14415.0

/-- Reflexivity of `spec_continued_frac_14415` for all floating-point inputs. -/
theorem spec_continued_frac_14415_defined (x : Float) : spec_continued_frac_14415 x = spec_continued_frac_14415 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14415. -/
def cfConv_14415 (p prev : Nat) : Nat :=
  14415 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14415_pos (p prev : Nat) (h : prev > 0) : cfConv_14415 p prev > 0 := by
  dsimp [cfConv_14415]
  omega

/-- Base convergent step when `prev = 0` equals `14415 * p`. -/
theorem cfConv_14415_zero_prev (p : Nat) : cfConv_14415 p 0 = 14415 * p := by
  simp [cfConv_14415]

/-- Stepping `p` by `1` increases `cfConv_14415` by exactly `14415`. -/
theorem cfConv_14415_succ_p (p prev : Nat) : cfConv_14415 (p + 1) prev = cfConv_14415 p prev + 14415 := by
  dsimp [cfConv_14415]
  omega

/-- Monotonicity of `cfConv_14415` in both convergent arguments. -/
theorem cfConv_14415_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14415 p1 r1 ≤ cfConv_14415 p2 r2 := by
  dsimp [cfConv_14415]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14415_injective_p {p1 p2 prev : Nat} (h : cfConv_14415 p1 prev = cfConv_14415 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14415] at h
  omega

/-- Remainder of `cfConv_14415 p prev` modulo `14415` matches `prev % 14415`. -/
theorem cfConv_14415_mod (p prev : Nat) : cfConv_14415 p prev % 14415 = prev % 14415 := by
  dsimp [cfConv_14415]
  exact Nat.mul_add_mod 14415 p prev

#guard cfConv_14415 0 1 == 1
#guard cfConv_14415 1 0 == 14415
#guard cfConv_14415 1 1 == 14416
