/-! # Continued Fraction Approximant (order 14210)
Preserves the floating-point specification `spec_continued_frac_14210` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14210`.
-/

/-- Floating-point continued fraction shift specification for order 14210. -/
def spec_continued_frac_14210 (x : Float) : Float :=
  x + 14210.0

/-- Reflexivity of `spec_continued_frac_14210` for all floating-point inputs. -/
theorem spec_continued_frac_14210_defined (x : Float) : spec_continued_frac_14210 x = spec_continued_frac_14210 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14210. -/
def cfConv_14210 (p prev : Nat) : Nat :=
  14210 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14210_pos (p prev : Nat) (h : prev > 0) : cfConv_14210 p prev > 0 := by
  dsimp [cfConv_14210]
  omega

/-- Base convergent step when `prev = 0` equals `14210 * p`. -/
theorem cfConv_14210_zero_prev (p : Nat) : cfConv_14210 p 0 = 14210 * p := by
  simp [cfConv_14210]

/-- Stepping `p` by `1` increases `cfConv_14210` by exactly `14210`. -/
theorem cfConv_14210_succ_p (p prev : Nat) : cfConv_14210 (p + 1) prev = cfConv_14210 p prev + 14210 := by
  dsimp [cfConv_14210]
  omega

/-- Monotonicity of `cfConv_14210` in both convergent arguments. -/
theorem cfConv_14210_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14210 p1 r1 ≤ cfConv_14210 p2 r2 := by
  dsimp [cfConv_14210]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14210_injective_p {p1 p2 prev : Nat} (h : cfConv_14210 p1 prev = cfConv_14210 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14210] at h
  omega

/-- Remainder of `cfConv_14210 p prev` modulo `14210` matches `prev % 14210`. -/
theorem cfConv_14210_mod (p prev : Nat) : cfConv_14210 p prev % 14210 = prev % 14210 := by
  dsimp [cfConv_14210]
  exact Nat.mul_add_mod 14210 p prev

#guard cfConv_14210 0 1 == 1
#guard cfConv_14210 1 0 == 14210
#guard cfConv_14210 1 1 == 14211
