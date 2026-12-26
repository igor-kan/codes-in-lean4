/-! # Continued Fraction Approximant (order 14705)
Preserves the floating-point specification `spec_continued_frac_14705` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14705`.
-/

/-- Floating-point continued fraction shift specification for order 14705. -/
def spec_continued_frac_14705 (x : Float) : Float :=
  x + 14705.0

/-- Reflexivity of `spec_continued_frac_14705` for all floating-point inputs. -/
theorem spec_continued_frac_14705_defined (x : Float) : spec_continued_frac_14705 x = spec_continued_frac_14705 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14705. -/
def cfConv_14705 (p prev : Nat) : Nat :=
  14705 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14705_pos (p prev : Nat) (h : prev > 0) : cfConv_14705 p prev > 0 := by
  dsimp [cfConv_14705]
  omega

/-- Base convergent step when `prev = 0` equals `14705 * p`. -/
theorem cfConv_14705_zero_prev (p : Nat) : cfConv_14705 p 0 = 14705 * p := by
  simp [cfConv_14705]

/-- Stepping `p` by `1` increases `cfConv_14705` by exactly `14705`. -/
theorem cfConv_14705_succ_p (p prev : Nat) : cfConv_14705 (p + 1) prev = cfConv_14705 p prev + 14705 := by
  dsimp [cfConv_14705]
  omega

/-- Monotonicity of `cfConv_14705` in both convergent arguments. -/
theorem cfConv_14705_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14705 p1 r1 ≤ cfConv_14705 p2 r2 := by
  dsimp [cfConv_14705]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14705_injective_p {p1 p2 prev : Nat} (h : cfConv_14705 p1 prev = cfConv_14705 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14705] at h
  omega

/-- Remainder of `cfConv_14705 p prev` modulo `14705` matches `prev % 14705`. -/
theorem cfConv_14705_mod (p prev : Nat) : cfConv_14705 p prev % 14705 = prev % 14705 := by
  dsimp [cfConv_14705]
  exact Nat.mul_add_mod 14705 p prev

#guard cfConv_14705 0 1 == 1
#guard cfConv_14705 1 0 == 14705
#guard cfConv_14705 1 1 == 14706
