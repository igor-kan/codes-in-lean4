/-! # Chebyshev collocation node (order 8002)
Formal Lean 4 verification for `compute_chebyshev_colloc_8002` in spectral collocation.
-/

/-- Linear recurrence model `x * 8002 + 8002` for Chebyshev collocation node order 8002. -/
def compute_chebyshev_colloc_8002 (x : Nat) : Nat :=
  x * 8002 + 8002

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_8002_pos (x : Nat) : compute_chebyshev_colloc_8002 x > 0 := by
  dsimp [compute_chebyshev_colloc_8002]
  omega

/-- Base value at zero equals `8002`. -/
theorem compute_chebyshev_colloc_8002_zero : compute_chebyshev_colloc_8002 0 = 8002 := by
  simp [compute_chebyshev_colloc_8002]

/-- Constant-step recurrence `compute_chebyshev_colloc_8002 (x + 1) = compute_chebyshev_colloc_8002 x + 8002`. -/
theorem compute_chebyshev_colloc_8002_succ (x : Nat) : compute_chebyshev_colloc_8002 (x + 1) = compute_chebyshev_colloc_8002 x + 8002 := by
  dsimp [compute_chebyshev_colloc_8002]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_8002_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_8002 x < compute_chebyshev_colloc_8002 y := by
  dsimp [compute_chebyshev_colloc_8002]
  omega

/-- Injectivity of `compute_chebyshev_colloc_8002` on `Nat`. -/
theorem compute_chebyshev_colloc_8002_injective {x y : Nat} (h : compute_chebyshev_colloc_8002 x = compute_chebyshev_colloc_8002 y) : x = y := by
  dsimp [compute_chebyshev_colloc_8002] at h
  omega

/-- Factorization `compute_chebyshev_colloc_8002 x = 8002 * (x + 1)`. -/
theorem compute_chebyshev_colloc_8002_factor (x : Nat) : compute_chebyshev_colloc_8002 x = 8002 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_8002]
  omega

/-- Divisibility: `8002` divides every value of `compute_chebyshev_colloc_8002`. -/
theorem compute_chebyshev_colloc_8002_dvd (x : Nat) : 8002 ∣ compute_chebyshev_colloc_8002 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_8002]
  omega

/-- Non-strict monotonicity derived from linearity. -/
theorem compute_chebyshev_colloc_8002_mono {x y : Nat} (h : x ≤ y) : compute_chebyshev_colloc_8002 x ≤ compute_chebyshev_colloc_8002 y := by
  dsimp [compute_chebyshev_colloc_8002]
  omega

#guard compute_chebyshev_colloc_8002 0 == 8002
#guard compute_chebyshev_colloc_8002 1 == 16004
#guard compute_chebyshev_colloc_8002 2 == 24006
#eval compute_chebyshev_colloc_8002 2
