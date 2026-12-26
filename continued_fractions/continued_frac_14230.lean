/-! # Continued Fraction Approximant (order 14230)
Preserves the floating-point specification `spec_continued_frac_14230` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14230`.
-/

/-- Floating-point continued fraction shift specification for order 14230. -/
def spec_continued_frac_14230 (x : Float) : Float :=
  x + 14230.0

/-- Reflexivity of `spec_continued_frac_14230` for all floating-point inputs. -/
theorem spec_continued_frac_14230_defined (x : Float) : spec_continued_frac_14230 x = spec_continued_frac_14230 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14230. -/
def cfConv_14230 (p prev : Nat) : Nat :=
  14230 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14230_pos (p prev : Nat) (h : prev > 0) : cfConv_14230 p prev > 0 := by
  dsimp [cfConv_14230]
  omega

/-- Base convergent step when `prev = 0` equals `14230 * p`. -/
theorem cfConv_14230_zero_prev (p : Nat) : cfConv_14230 p 0 = 14230 * p := by
  simp [cfConv_14230]

/-- Stepping `p` by `1` increases `cfConv_14230` by exactly `14230`. -/
theorem cfConv_14230_succ_p (p prev : Nat) : cfConv_14230 (p + 1) prev = cfConv_14230 p prev + 14230 := by
  dsimp [cfConv_14230]
  omega

/-- Monotonicity of `cfConv_14230` in both convergent arguments. -/
theorem cfConv_14230_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14230 p1 r1 ≤ cfConv_14230 p2 r2 := by
  dsimp [cfConv_14230]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14230_injective_p {p1 p2 prev : Nat} (h : cfConv_14230 p1 prev = cfConv_14230 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14230] at h
  omega

/-- Remainder of `cfConv_14230 p prev` modulo `14230` matches `prev % 14230`. -/
theorem cfConv_14230_mod (p prev : Nat) : cfConv_14230 p prev % 14230 = prev % 14230 := by
  dsimp [cfConv_14230]
  exact Nat.mul_add_mod 14230 p prev

#guard cfConv_14230 0 1 == 1
#guard cfConv_14230 1 0 == 14230
#guard cfConv_14230 1 1 == 14231
