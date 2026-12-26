/-! # Continued Fraction Approximant (order 14710)
Preserves the floating-point specification `spec_continued_frac_14710` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14710`.
-/

/-- Floating-point continued fraction shift specification for order 14710. -/
def spec_continued_frac_14710 (x : Float) : Float :=
  x + 14710.0

/-- Reflexivity of `spec_continued_frac_14710` for all floating-point inputs. -/
theorem spec_continued_frac_14710_defined (x : Float) : spec_continued_frac_14710 x = spec_continued_frac_14710 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14710. -/
def cfConv_14710 (p prev : Nat) : Nat :=
  14710 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14710_pos (p prev : Nat) (h : prev > 0) : cfConv_14710 p prev > 0 := by
  dsimp [cfConv_14710]
  omega

/-- Base convergent step when `prev = 0` equals `14710 * p`. -/
theorem cfConv_14710_zero_prev (p : Nat) : cfConv_14710 p 0 = 14710 * p := by
  simp [cfConv_14710]

/-- Stepping `p` by `1` increases `cfConv_14710` by exactly `14710`. -/
theorem cfConv_14710_succ_p (p prev : Nat) : cfConv_14710 (p + 1) prev = cfConv_14710 p prev + 14710 := by
  dsimp [cfConv_14710]
  omega

/-- Monotonicity of `cfConv_14710` in both convergent arguments. -/
theorem cfConv_14710_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14710 p1 r1 ≤ cfConv_14710 p2 r2 := by
  dsimp [cfConv_14710]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14710_injective_p {p1 p2 prev : Nat} (h : cfConv_14710 p1 prev = cfConv_14710 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14710] at h
  omega

/-- Remainder of `cfConv_14710 p prev` modulo `14710` matches `prev % 14710`. -/
theorem cfConv_14710_mod (p prev : Nat) : cfConv_14710 p prev % 14710 = prev % 14710 := by
  dsimp [cfConv_14710]
  exact Nat.mul_add_mod 14710 p prev

#guard cfConv_14710 0 1 == 1
#guard cfConv_14710 1 0 == 14710
#guard cfConv_14710 1 1 == 14711
