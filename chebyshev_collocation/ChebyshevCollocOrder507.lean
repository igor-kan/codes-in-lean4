/-! # Chebyshev collocation node (order 507)
Formal Lean 4 verification for `compute_chebyshev_colloc_507` in spectral collocation.
-/

/-- Linear recurrence model `x * 507 + 507` for Chebyshev collocation node order 507. -/
def compute_chebyshev_colloc_507 (x : Nat) : Nat :=
  x * 507 + 507

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_507_pos (x : Nat) : compute_chebyshev_colloc_507 x > 0 := by
  dsimp [compute_chebyshev_colloc_507]
  omega

/-- Base value at zero equals `507`. -/
theorem compute_chebyshev_colloc_507_zero : compute_chebyshev_colloc_507 0 = 507 := by
  simp [compute_chebyshev_colloc_507]

/-- Constant-step recurrence `compute_chebyshev_colloc_507 (x + 1) = compute_chebyshev_colloc_507 x + 507`. -/
theorem compute_chebyshev_colloc_507_succ (x : Nat) : compute_chebyshev_colloc_507 (x + 1) = compute_chebyshev_colloc_507 x + 507 := by
  dsimp [compute_chebyshev_colloc_507]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_507_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_507 x < compute_chebyshev_colloc_507 y := by
  dsimp [compute_chebyshev_colloc_507]
  omega

/-- Injectivity of `compute_chebyshev_colloc_507` on `Nat`. -/
theorem compute_chebyshev_colloc_507_injective {x y : Nat} (h : compute_chebyshev_colloc_507 x = compute_chebyshev_colloc_507 y) : x = y := by
  dsimp [compute_chebyshev_colloc_507] at h
  omega

/-- Factorization `compute_chebyshev_colloc_507 x = 507 * (x + 1)`. -/
theorem compute_chebyshev_colloc_507_factor (x : Nat) : compute_chebyshev_colloc_507 x = 507 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_507]
  omega

/-- Divisibility: `507` divides every value of `compute_chebyshev_colloc_507`. -/
theorem compute_chebyshev_colloc_507_dvd (x : Nat) : 507 ∣ compute_chebyshev_colloc_507 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_507]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_507_sum (x y : Nat) : compute_chebyshev_colloc_507 x + compute_chebyshev_colloc_507 y = (x + y) * 507 + 1014 := by
  dsimp [compute_chebyshev_colloc_507]
  omega

#guard compute_chebyshev_colloc_507 0 == 507
#guard compute_chebyshev_colloc_507 1 == 1014
#guard compute_chebyshev_colloc_507 2 == 1521
#eval compute_chebyshev_colloc_507 2
