/-! # Continued Fraction Approximant (order 14205)
Preserves the floating-point specification `spec_continued_frac_14205` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14205`.
-/

/-- Floating-point continued fraction shift specification for order 14205. -/
def spec_continued_frac_14205 (x : Float) : Float :=
  x + 14205.0

/-- Reflexivity of `spec_continued_frac_14205` for all floating-point inputs. -/
theorem spec_continued_frac_14205_defined (x : Float) : spec_continued_frac_14205 x = spec_continued_frac_14205 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14205. -/
def cfConv_14205 (p prev : Nat) : Nat :=
  14205 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14205_pos (p prev : Nat) (h : prev > 0) : cfConv_14205 p prev > 0 := by
  dsimp [cfConv_14205]
  omega

/-- Base convergent step when `prev = 0` equals `14205 * p`. -/
theorem cfConv_14205_zero_prev (p : Nat) : cfConv_14205 p 0 = 14205 * p := by
  simp [cfConv_14205]

/-- Stepping `p` by `1` increases `cfConv_14205` by exactly `14205`. -/
theorem cfConv_14205_succ_p (p prev : Nat) : cfConv_14205 (p + 1) prev = cfConv_14205 p prev + 14205 := by
  dsimp [cfConv_14205]
  omega

/-- Monotonicity of `cfConv_14205` in both convergent arguments. -/
theorem cfConv_14205_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14205 p1 r1 ≤ cfConv_14205 p2 r2 := by
  dsimp [cfConv_14205]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14205_injective_p {p1 p2 prev : Nat} (h : cfConv_14205 p1 prev = cfConv_14205 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14205] at h
  omega

/-- Remainder of `cfConv_14205 p prev` modulo `14205` matches `prev % 14205`. -/
theorem cfConv_14205_mod (p prev : Nat) : cfConv_14205 p prev % 14205 = prev % 14205 := by
  dsimp [cfConv_14205]
  exact Nat.mul_add_mod 14205 p prev

#guard cfConv_14205 0 1 == 1
#guard cfConv_14205 1 0 == 14205
#guard cfConv_14205 1 1 == 14206
