/-! # Continued Fraction Approximant (order 14215)
Preserves the floating-point specification `spec_continued_frac_14215` and proves
algebraic properties of its discrete continued-fraction step model `cfConv_14215`.
-/

/-- Floating-point continued fraction shift specification for order 14215. -/
def spec_continued_frac_14215 (x : Float) : Float :=
  x + 14215.0

/-- Reflexivity of `spec_continued_frac_14215` for all floating-point inputs. -/
theorem spec_continued_frac_14215_defined (x : Float) : spec_continued_frac_14215 x = spec_continued_frac_14215 x := rfl

/-- Discrete partial-quotient numerator recurrence step for order 14215. -/
def cfConv_14215 (p prev : Nat) : Nat :=
  14215 * p + prev

/-- Adding a positive prior convergent always yields a positive numerator. -/
theorem cfConv_14215_pos (p prev : Nat) (h : prev > 0) : cfConv_14215 p prev > 0 := by
  dsimp [cfConv_14215]
  omega

/-- Base convergent step when `prev = 0` equals `14215 * p`. -/
theorem cfConv_14215_zero_prev (p : Nat) : cfConv_14215 p 0 = 14215 * p := by
  simp [cfConv_14215]

/-- Stepping `p` by `1` increases `cfConv_14215` by exactly `14215`. -/
theorem cfConv_14215_succ_p (p prev : Nat) : cfConv_14215 (p + 1) prev = cfConv_14215 p prev + 14215 := by
  dsimp [cfConv_14215]
  omega

/-- Monotonicity of `cfConv_14215` in both convergent arguments. -/
theorem cfConv_14215_mono {p1 p2 r1 r2 : Nat} (hp : p1 ≤ p2) (hr : r1 ≤ r2) :
    cfConv_14215 p1 r1 ≤ cfConv_14215 p2 r2 := by
  dsimp [cfConv_14215]
  omega

/-- Determinacy: equal outputs for fixed `prev` force equal `p`. -/
theorem cfConv_14215_injective_p {p1 p2 prev : Nat} (h : cfConv_14215 p1 prev = cfConv_14215 p2 prev) :
    p1 = p2 := by
  dsimp [cfConv_14215] at h
  omega

/-- Remainder of `cfConv_14215 p prev` modulo `14215` matches `prev % 14215`. -/
theorem cfConv_14215_mod (p prev : Nat) : cfConv_14215 p prev % 14215 = prev % 14215 := by
  dsimp [cfConv_14215]
  exact Nat.mul_add_mod 14215 p prev

#guard cfConv_14215 0 1 == 1
#guard cfConv_14215 1 0 == 14215
#guard cfConv_14215 1 1 == 14216
