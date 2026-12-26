/-! # Chebyshev collocation node (order 7002)
Formal Lean 4 verification for `compute_chebyshev_colloc_7002` in spectral collocation.
-/

/-- Linear recurrence model `x * 7002 + 7002` for Chebyshev collocation node order 7002. -/
def compute_chebyshev_colloc_7002 (x : Nat) : Nat :=
  x * 7002 + 7002

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_7002_pos (x : Nat) : compute_chebyshev_colloc_7002 x > 0 := by
  dsimp [compute_chebyshev_colloc_7002]
  omega

/-- Base value at zero equals `7002`. -/
theorem compute_chebyshev_colloc_7002_zero : compute_chebyshev_colloc_7002 0 = 7002 := by
  simp [compute_chebyshev_colloc_7002]

/-- Constant-step recurrence `compute_chebyshev_colloc_7002 (x + 1) = compute_chebyshev_colloc_7002 x + 7002`. -/
theorem compute_chebyshev_colloc_7002_succ (x : Nat) : compute_chebyshev_colloc_7002 (x + 1) = compute_chebyshev_colloc_7002 x + 7002 := by
  dsimp [compute_chebyshev_colloc_7002]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_7002_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_7002 x < compute_chebyshev_colloc_7002 y := by
  dsimp [compute_chebyshev_colloc_7002]
  omega

/-- Injectivity of `compute_chebyshev_colloc_7002` on `Nat`. -/
theorem compute_chebyshev_colloc_7002_injective {x y : Nat} (h : compute_chebyshev_colloc_7002 x = compute_chebyshev_colloc_7002 y) : x = y := by
  dsimp [compute_chebyshev_colloc_7002] at h
  omega

/-- Factorization `compute_chebyshev_colloc_7002 x = 7002 * (x + 1)`. -/
theorem compute_chebyshev_colloc_7002_factor (x : Nat) : compute_chebyshev_colloc_7002 x = 7002 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_7002]
  omega

/-- Divisibility: `7002` divides every value of `compute_chebyshev_colloc_7002`. -/
theorem compute_chebyshev_colloc_7002_dvd (x : Nat) : 7002 ∣ compute_chebyshev_colloc_7002 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_7002]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_7002_diff (x k : Nat) : compute_chebyshev_colloc_7002 (x + k) - compute_chebyshev_colloc_7002 x = k * 7002 := by
  dsimp [compute_chebyshev_colloc_7002]
  omega

#guard compute_chebyshev_colloc_7002 0 == 7002
#guard compute_chebyshev_colloc_7002 1 == 14004
#guard compute_chebyshev_colloc_7002 2 == 21006
#eval compute_chebyshev_colloc_7002 2
