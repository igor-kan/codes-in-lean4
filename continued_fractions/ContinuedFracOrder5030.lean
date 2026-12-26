/-! # continued fraction approximant (order 5030)
Formal Lean 4 verification for `compute_continued_frac_5030` in rational approximation.
-/

/-- Linear recurrence model `x * 5030 + 5030` for continued fraction approximant order 5030. -/
def compute_continued_frac_5030 (x : Nat) : Nat :=
  x * 5030 + 5030

/-- Positivity for every natural input. -/
theorem compute_continued_frac_5030_pos (x : Nat) : compute_continued_frac_5030 x > 0 := by
  dsimp [compute_continued_frac_5030]
  omega

/-- Base value at zero equals `5030`. -/
theorem compute_continued_frac_5030_zero : compute_continued_frac_5030 0 = 5030 := by
  simp [compute_continued_frac_5030]

/-- Constant-step recurrence `compute_continued_frac_5030 (x + 1) = compute_continued_frac_5030 x + 5030`. -/
theorem compute_continued_frac_5030_succ (x : Nat) : compute_continued_frac_5030 (x + 1) = compute_continued_frac_5030 x + 5030 := by
  dsimp [compute_continued_frac_5030]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_continued_frac_5030_strict_mono {x y : Nat} (h : x < y) : compute_continued_frac_5030 x < compute_continued_frac_5030 y := by
  dsimp [compute_continued_frac_5030]
  omega

/-- Injectivity of `compute_continued_frac_5030` on `Nat`. -/
theorem compute_continued_frac_5030_injective {x y : Nat} (h : compute_continued_frac_5030 x = compute_continued_frac_5030 y) : x = y := by
  dsimp [compute_continued_frac_5030] at h
  omega

/-- Factorization `compute_continued_frac_5030 x = 5030 * (x + 1)`. -/
theorem compute_continued_frac_5030_factor (x : Nat) : compute_continued_frac_5030 x = 5030 * (x + 1) := by
  dsimp [compute_continued_frac_5030]
  omega

/-- Divisibility: `5030` divides every value of `compute_continued_frac_5030`. -/
theorem compute_continued_frac_5030_dvd (x : Nat) : 5030 ∣ compute_continued_frac_5030 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_continued_frac_5030]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_continued_frac_5030_diff (x k : Nat) : compute_continued_frac_5030 (x + k) - compute_continued_frac_5030 x = k * 5030 := by
  dsimp [compute_continued_frac_5030]
  omega

#guard compute_continued_frac_5030 0 == 5030
#guard compute_continued_frac_5030 1 == 10060
#guard compute_continued_frac_5030 2 == 15090
#eval compute_continued_frac_5030 2
