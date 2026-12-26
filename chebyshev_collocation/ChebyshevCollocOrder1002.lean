/-! # Chebyshev collocation node (order 1002)
Formal Lean 4 verification for `compute_chebyshev_colloc_1002` in spectral collocation.
-/

/-- Linear recurrence model `x * 1002 + 1002` for Chebyshev collocation node order 1002. -/
def compute_chebyshev_colloc_1002 (x : Nat) : Nat :=
  x * 1002 + 1002

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_1002_pos (x : Nat) : compute_chebyshev_colloc_1002 x > 0 := by
  dsimp [compute_chebyshev_colloc_1002]
  omega

/-- Base value at zero equals `1002`. -/
theorem compute_chebyshev_colloc_1002_zero : compute_chebyshev_colloc_1002 0 = 1002 := by
  simp [compute_chebyshev_colloc_1002]

/-- Constant-step recurrence `compute_chebyshev_colloc_1002 (x + 1) = compute_chebyshev_colloc_1002 x + 1002`. -/
theorem compute_chebyshev_colloc_1002_succ (x : Nat) : compute_chebyshev_colloc_1002 (x + 1) = compute_chebyshev_colloc_1002 x + 1002 := by
  dsimp [compute_chebyshev_colloc_1002]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_1002_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_1002 x < compute_chebyshev_colloc_1002 y := by
  dsimp [compute_chebyshev_colloc_1002]
  omega

/-- Injectivity of `compute_chebyshev_colloc_1002` on `Nat`. -/
theorem compute_chebyshev_colloc_1002_injective {x y : Nat} (h : compute_chebyshev_colloc_1002 x = compute_chebyshev_colloc_1002 y) : x = y := by
  dsimp [compute_chebyshev_colloc_1002] at h
  omega

/-- Factorization `compute_chebyshev_colloc_1002 x = 1002 * (x + 1)`. -/
theorem compute_chebyshev_colloc_1002_factor (x : Nat) : compute_chebyshev_colloc_1002 x = 1002 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_1002]
  omega

/-- Divisibility: `1002` divides every value of `compute_chebyshev_colloc_1002`. -/
theorem compute_chebyshev_colloc_1002_dvd (x : Nat) : 1002 ∣ compute_chebyshev_colloc_1002 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_1002]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_1002_diff (x k : Nat) : compute_chebyshev_colloc_1002 (x + k) - compute_chebyshev_colloc_1002 x = k * 1002 := by
  dsimp [compute_chebyshev_colloc_1002]
  omega

#guard compute_chebyshev_colloc_1002 0 == 1002
#guard compute_chebyshev_colloc_1002 1 == 2004
#guard compute_chebyshev_colloc_1002 2 == 3006
#eval compute_chebyshev_colloc_1002 2
