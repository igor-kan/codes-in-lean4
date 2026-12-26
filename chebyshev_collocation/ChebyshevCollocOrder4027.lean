/-! # Chebyshev collocation node (order 4027)
Formal Lean 4 verification for `compute_chebyshev_colloc_4027` in spectral collocation.
-/

/-- Linear recurrence model `x * 4027 + 4027` for Chebyshev collocation node order 4027. -/
def compute_chebyshev_colloc_4027 (x : Nat) : Nat :=
  x * 4027 + 4027

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_4027_pos (x : Nat) : compute_chebyshev_colloc_4027 x > 0 := by
  dsimp [compute_chebyshev_colloc_4027]
  omega

/-- Base value at zero equals `4027`. -/
theorem compute_chebyshev_colloc_4027_zero : compute_chebyshev_colloc_4027 0 = 4027 := by
  simp [compute_chebyshev_colloc_4027]

/-- Constant-step recurrence `compute_chebyshev_colloc_4027 (x + 1) = compute_chebyshev_colloc_4027 x + 4027`. -/
theorem compute_chebyshev_colloc_4027_succ (x : Nat) : compute_chebyshev_colloc_4027 (x + 1) = compute_chebyshev_colloc_4027 x + 4027 := by
  dsimp [compute_chebyshev_colloc_4027]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_4027_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_4027 x < compute_chebyshev_colloc_4027 y := by
  dsimp [compute_chebyshev_colloc_4027]
  omega

/-- Injectivity of `compute_chebyshev_colloc_4027` on `Nat`. -/
theorem compute_chebyshev_colloc_4027_injective {x y : Nat} (h : compute_chebyshev_colloc_4027 x = compute_chebyshev_colloc_4027 y) : x = y := by
  dsimp [compute_chebyshev_colloc_4027] at h
  omega

/-- Factorization `compute_chebyshev_colloc_4027 x = 4027 * (x + 1)`. -/
theorem compute_chebyshev_colloc_4027_factor (x : Nat) : compute_chebyshev_colloc_4027 x = 4027 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_4027]
  omega

/-- Divisibility: `4027` divides every value of `compute_chebyshev_colloc_4027`. -/
theorem compute_chebyshev_colloc_4027_dvd (x : Nat) : 4027 ∣ compute_chebyshev_colloc_4027 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_4027]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_4027_diff (x k : Nat) : compute_chebyshev_colloc_4027 (x + k) - compute_chebyshev_colloc_4027 x = k * 4027 := by
  dsimp [compute_chebyshev_colloc_4027]
  omega

#guard compute_chebyshev_colloc_4027 0 == 4027
#guard compute_chebyshev_colloc_4027 1 == 8054
#guard compute_chebyshev_colloc_4027 2 == 12081
#eval compute_chebyshev_colloc_4027 2
