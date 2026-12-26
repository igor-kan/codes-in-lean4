/-! # continued fraction approximant (order 9015)
Formal Lean 4 verification for `compute_continued_frac_9015` in rational approximation.
-/

/-- Linear recurrence model `x * 9015 + 9015` for continued fraction approximant order 9015. -/
def compute_continued_frac_9015 (x : Nat) : Nat :=
  x * 9015 + 9015

/-- Positivity for every natural input. -/
theorem compute_continued_frac_9015_pos (x : Nat) : compute_continued_frac_9015 x > 0 := by
  dsimp [compute_continued_frac_9015]
  omega

/-- Base value at zero equals `9015`. -/
theorem compute_continued_frac_9015_zero : compute_continued_frac_9015 0 = 9015 := by
  simp [compute_continued_frac_9015]

/-- Constant-step recurrence `compute_continued_frac_9015 (x + 1) = compute_continued_frac_9015 x + 9015`. -/
theorem compute_continued_frac_9015_succ (x : Nat) : compute_continued_frac_9015 (x + 1) = compute_continued_frac_9015 x + 9015 := by
  dsimp [compute_continued_frac_9015]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_9015_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_9015 x < compute_continued_frac_9015 y := by
  dsimp [compute_continued_frac_9015]
  omega

/-- Injectivity of `compute_continued_frac_9015` on `Nat`. -/
theorem compute_continued_frac_9015_injective {x y : Nat} (h : compute_continued_frac_9015 x = compute_continued_frac_9015 y) : x = y := by
  dsimp [compute_continued_frac_9015] at h
  omega

/-- Factorization `compute_continued_frac_9015 x = 9015 * (x + 1)`. -/
theorem compute_continued_frac_9015_factor (x : Nat) : compute_continued_frac_9015 x = 9015 * (x + 1) := by
  dsimp [compute_continued_frac_9015]
  omega

/-- Divisibility: `9015` divides every value of `compute_continued_frac_9015`. -/
theorem compute_continued_frac_9015_dvd (x : Nat) : 9015 ∣ compute_continued_frac_9015 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_9015]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_9015_diff (x k : Nat) : compute_continued_frac_9015 (x + k) - compute_continued_frac_9015 x = k * 9015 := by
  dsimp [compute_continued_frac_9015]
  omega

#guard compute_continued_frac_9015 0 == 9015
#guard compute_continued_frac_9015 1 == 18030
#guard compute_continued_frac_9015 2 == 27045
#eval compute_continued_frac_9015 2
