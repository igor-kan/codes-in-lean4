/-! # Continued Fraction Approximant (order 14220)
Preserves the floating-point specification `spec_continued_frac_14220` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14220`.
-/

/-- Floating-point continued fraction shift specification for order 14220. -/
def spec_continued_frac_14220 (x : Float) : Float :=
  x + 14220.0

/-- Reflexivity of `spec_continued_frac_14220` for all floating-point inputs. -/
theorem spec_continued_frac_14220_defined (x : Float) : spec_continued_frac_14220 x = spec_continued_frac_14220 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14220. -/
def cfConv_14220 (p prev : Nat) : Nat :=
  14220 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14220_pos (p prev : Nat) (h : prev > 0) : cfConv_14220 p prev > 0 := by
  dsimp [cfConv_14220]
  omega

/-- Base convergent step when `prev = 0` equals `14220 * p`. -/
theorem cfConv_14220_zero_prev (p : Nat) : cfConv_14220 p 0 = 14220 * p := by
  simp [cfConv_14220]

/-- Stepping `p` by `1` increases `cfConv_14220` by exactly `14220`. -/
theorem cfConv_14220_succ_p (p prev : Nat) : cfConv_14220 (p + 1) prev = cfConv_14220 p prev + 14220 := by
  dsimp [cfConv_14220]
  omega

/-- Monotonicity of `cfConv_14220` in both convergent arguments. -/
theorem cfConv_14220_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14220 p1 r1 ≤ cfConv_14220 p2 r2 := by
  dsimp [cfConv_14220]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14220_injective_p {p1 p2 prev : Nat} (h : cfConv_14220 p1 prev = cfConv_14220 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14220] at h
  omega

/-- Remainder of `cfConv_14220 p prev` modulo `14220` matches `prev % 14220`. -/
theorem cfConv_14220_mod (p prev : Nat) : cfConv_14220 p prev % 14220 = prev % 14220 := by
  dsimp [cfConv_14220]
  exact Nat.mul_add_mod 14220 p prev

#guard cfConv_14220 0 1 == 1
#guard cfConv_14220 1 0 == 14220
#guard cfConv_14220 1 1 == 14221
