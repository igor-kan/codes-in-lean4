/-! # Chebyshev collocation node (order 14002)
Formal Lean 4 verification for `compute_chebyshev_colloc_14002` in spectral collocation.
-/

/-- Linear recurrence model `x * 14002 + 14002` for Chebyshev collocation node order 14002. -/
def compute_chebyshev_colloc_14002 (x : Nat) : Nat :=
  x * 14002 + 14002

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_14002_pos (x : Nat) : compute_chebyshev_colloc_14002 x > 0 := by
  dsimp [compute_chebyshev_colloc_14002]
  omega

/-- Base value at zero equals `14002`. -/
theorem compute_chebyshev_colloc_14002_zero : compute_chebyshev_colloc_14002 0 = 14002 := by
  simp [compute_chebyshev_colloc_14002]

/-- Constant-step recurrence `compute_chebyshev_colloc_14002 (x + 1) = compute_chebyshev_colloc_14002 x + 14002`. -/
theorem compute_chebyshev_colloc_14002_succ (x : Nat) : compute_chebyshev_colloc_14002 (x + 1) = compute_chebyshev_colloc_14002 x + 14002 := by
  dsimp [compute_chebyshev_colloc_14002]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_14002_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_14002 x < compute_chebyshev_colloc_14002 y := by
  dsimp [compute_chebyshev_colloc_14002]
  omega

/-- Injectivity of `compute_chebyshev_colloc_14002` on `Nat`. -/
theorem compute_chebyshev_colloc_14002_injective {x y : Nat} (h : compute_chebyshev_colloc_14002 x = compute_chebyshev_colloc_14002 y) : x = y := by
  dsimp [compute_chebyshev_colloc_14002] at h
  omega

/-- Factorization `compute_chebyshev_colloc_14002 x = 14002 * (x + 1)`. -/
theorem compute_chebyshev_colloc_14002_factor (x : Nat) : compute_chebyshev_colloc_14002 x = 14002 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_14002]
  omega

/-- Divisibility: `14002` divides every value of `compute_chebyshev_colloc_14002`. -/
theorem compute_chebyshev_colloc_14002_dvd (x : Nat) : 14002 ∣ compute_chebyshev_colloc_14002 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_14002]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_14002_diff (x k : Nat) : compute_chebyshev_colloc_14002 (x + k) - compute_chebyshev_colloc_14002 x = k * 14002 := by
  dsimp [compute_chebyshev_colloc_14002]
  omega

#guard compute_chebyshev_colloc_14002 0 == 14002
#guard compute_chebyshev_colloc_14002 1 == 28004
#guard compute_chebyshev_colloc_14002 2 == 42006
#eval compute_chebyshev_colloc_14002 2
