/-! # Continued Fraction Approximant (order 14430)
Preserves the floating-point specification `spec_continued_frac_14430` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14430`.
-/

/-- Floating-point continued fraction shift specification for order 14430. -/
def spec_continued_frac_14430 (x : Float) : Float :=
  x + 14430.0

/-- Reflexivity of `spec_continued_frac_14430` for all floating-point inputs. -/
theorem spec_continued_frac_14430_defined (x : Float) : spec_continued_frac_14430 x = spec_continued_frac_14430 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14430. -/
def cfConv_14430 (p prev : Nat) : Nat :=
  14430 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14430_pos (p prev : Nat) (h : prev > 0) : cfConv_14430 p prev > 0 := by
  dsimp [cfConv_14430]
  omega

/-- Base convergent step when `prev = 0` equals `14430 * p`. -/
theorem cfConv_14430_zero_prev (p : Nat) : cfConv_14430 p 0 = 14430 * p := by
  simp [cfConv_14430]

/-- Stepping `p` by `1` increases `cfConv_14430` by exactly `14430`. -/
theorem cfConv_14430_succ_p (p prev : Nat) : cfConv_14430 (p + 1) prev = cfConv_14430 p prev + 14430 := by
  dsimp [cfConv_14430]
  omega

/-- Monotonicity of `cfConv_14430` in both convergent arguments. -/
theorem cfConv_14430_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14430 p1 r1 ≤ cfConv_14430 p2 r2 := by
  dsimp [cfConv_14430]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14430_injective_p {p1 p2 prev : Nat} (h : cfConv_14430 p1 prev = cfConv_14430 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14430] at h
  omega

/-- Remainder of `cfConv_14430 p prev` modulo `14430` matches `prev % 14430`. -/
theorem cfConv_14430_mod (p prev : Nat) : cfConv_14430 p prev % 14430 = prev % 14430 := by
  dsimp [cfConv_14430]
  exact Nat.mul_add_mod 14430 p prev

#guard cfConv_14430 0 1 == 1
#guard cfConv_14430 1 0 == 14430
#guard cfConv_14430 1 1 == 14431
