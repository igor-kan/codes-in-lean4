/-! # Continued Fraction Approximant (order 14225)
Preserves the floating-point specification `spec_continued_frac_14225` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14225`.
-/

/-- Floating-point continued fraction shift specification for order 14225. -/
def spec_continued_frac_14225 (x : Float) : Float :=
  x + 14225.0

/-- Reflexivity of `spec_continued_frac_14225` for all floating-point inputs. -/
theorem spec_continued_frac_14225_defined (x : Float) : spec_continued_frac_14225 x = spec_continued_frac_14225 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14225. -/
def cfConv_14225 (p prev : Nat) : Nat :=
  14225 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14225_pos (p prev : Nat) (h : prev > 0) : cfConv_14225 p prev > 0 := by
  dsimp [cfConv_14225]
  omega

/-- Base convergent step when `prev = 0` equals `14225 * p`. -/
theorem cfConv_14225_zero_prev (p : Nat) : cfConv_14225 p 0 = 14225 * p := by
  simp [cfConv_14225]

/-- Stepping `p` by `1` increases `cfConv_14225` by exactly `14225`. -/
theorem cfConv_14225_succ_p (p prev : Nat) : cfConv_14225 (p + 1) prev = cfConv_14225 p prev + 14225 := by
  dsimp [cfConv_14225]
  omega

/-- Monotonicity of `cfConv_14225` in both convergent arguments. -/
theorem cfConv_14225_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14225 p1 r1 ≤ cfConv_14225 p2 r2 := by
  dsimp [cfConv_14225]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14225_injective_p {p1 p2 prev : Nat} (h : cfConv_14225 p1 prev = cfConv_14225 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14225] at h
  omega

/-- Remainder of `cfConv_14225 p prev` modulo `14225` matches `prev % 14225`. -/
theorem cfConv_14225_mod (p prev : Nat) : cfConv_14225 p prev % 14225 = prev % 14225 := by
  dsimp [cfConv_14225]
  exact Nat.mul_add_mod 14225 p prev

#guard cfConv_14225 0 1 == 1
#guard cfConv_14225 1 0 == 14225
#guard cfConv_14225 1 1 == 14226
