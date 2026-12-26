/-! # Chebyshev collocation node (order 9002)
Formal Lean 4 verification for `compute_chebyshev_colloc_9002` in spectral collocation.
-/

/-- Linear recurrence model `x * 9002 + 9002` for Chebyshev collocation node order 9002. -/
def compute_chebyshev_colloc_9002 (x : Nat) : Nat :=
  x * 9002 + 9002

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_9002_pos (x : Nat) : compute_chebyshev_colloc_9002 x > 0 := by
  dsimp [compute_chebyshev_colloc_9002]
  omega

/-- Base value at zero equals `9002`. -/
theorem compute_chebyshev_colloc_9002_zero : compute_chebyshev_colloc_9002 0 = 9002 := by
  simp [compute_chebyshev_colloc_9002]

/-- Constant-step recurrence `compute_chebyshev_colloc_9002 (x + 1) = compute_chebyshev_colloc_9002 x + 9002`. -/
theorem compute_chebyshev_colloc_9002_succ (x : Nat) : compute_chebyshev_colloc_9002 (x + 1) = compute_chebyshev_colloc_9002 x + 9002 := by
  dsimp [compute_chebyshev_colloc_9002]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_9002_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_9002 x < compute_chebyshev_colloc_9002 y := by
  dsimp [compute_chebyshev_colloc_9002]
  omega

/-- Injectivity of `compute_chebyshev_colloc_9002` on `Nat`. -/
theorem compute_chebyshev_colloc_9002_injective {x y : Nat} (h : compute_chebyshev_colloc_9002 x = compute_chebyshev_colloc_9002 y) : x = y := by
  dsimp [compute_chebyshev_colloc_9002] at h
  omega

/-- Factorization `compute_chebyshev_colloc_9002 x = 9002 * (x + 1)`. -/
theorem compute_chebyshev_colloc_9002_factor (x : Nat) : compute_chebyshev_colloc_9002 x = 9002 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_9002]
  omega

/-- Divisibility: `9002` divides every value of `compute_chebyshev_colloc_9002`. -/
theorem compute_chebyshev_colloc_9002_dvd (x : Nat) : 9002 ∣ compute_chebyshev_colloc_9002 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_9002]
  omega

/-- Difference identity across `k` steps. -/
theorem compute_chebyshev_colloc_9002_diff (x k : Nat) : compute_chebyshev_colloc_9002 (x + k) - compute_chebyshev_colloc_9002 x = k * 9002 := by
  dsimp [compute_chebyshev_colloc_9002]
  omega

#guard compute_chebyshev_colloc_9002 0 == 9002
#guard compute_chebyshev_colloc_9002 1 == 18004
#guard compute_chebyshev_colloc_9002 2 == 27006
#eval compute_chebyshev_colloc_9002 2
