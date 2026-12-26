/-! # Chebyshev collocation node (order 10002)
Formal Lean 4 verification for `compute_chebyshev_colloc_10002` in spectral collocation.
-/

/-- Linear recurrence model `x * 10002 + 10002` for Chebyshev collocation node order 10002. -/
def compute_chebyshev_colloc_10002 (x : Nat) : Nat :=
  x * 10002 + 10002

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_10002_pos (x : Nat) : compute_chebyshev_colloc_10002 x > 0 := by
  dsimp [compute_chebyshev_colloc_10002]
  omega

/-- Base value at zero equals `10002`. -/
theorem compute_chebyshev_colloc_10002_zero : compute_chebyshev_colloc_10002 0 = 10002 := by
  simp [compute_chebyshev_colloc_10002]

/-- Constant-step recurrence `compute_chebyshev_colloc_10002 (x + 1) = compute_chebyshev_colloc_10002 x + 10002`. -/
theorem compute_chebyshev_colloc_10002_succ (x : Nat) : compute_chebyshev_colloc_10002 (x + 1) = compute_chebyshev_colloc_10002 x + 10002 := by
  dsimp [compute_chebyshev_colloc_10002]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_10002_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_10002 x < compute_chebyshev_colloc_10002 y := by
  dsimp [compute_chebyshev_colloc_10002]
  omega

/-- Injectivity of `compute_chebyshev_colloc_10002` on `Nat`. -/
theorem compute_chebyshev_colloc_10002_injective {x y : Nat} (h : compute_chebyshev_colloc_10002 x = compute_chebyshev_colloc_10002 y) : x = y := by
  dsimp [compute_chebyshev_colloc_10002] at h
  omega

/-- Factorization `compute_chebyshev_colloc_10002 x = 10002 * (x + 1)`. -/
theorem compute_chebyshev_colloc_10002_factor (x : Nat) : compute_chebyshev_colloc_10002 x = 10002 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_10002]
  omega

/-- Divisibility: `10002` divides every value of `compute_chebyshev_colloc_10002`. -/
theorem compute_chebyshev_colloc_10002_dvd (x : Nat) : 10002 ∣ compute_chebyshev_colloc_10002 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_10002]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_10002_sum (x y : Nat) : compute_chebyshev_colloc_10002 x + compute_chebyshev_colloc_10002 y = (x + y) * 10002 + 20004 := by
  dsimp [compute_chebyshev_colloc_10002]
  omega

#guard compute_chebyshev_colloc_10002 0 == 10002
#guard compute_chebyshev_colloc_10002 1 == 20004
#guard compute_chebyshev_colloc_10002 2 == 30006
#eval compute_chebyshev_colloc_10002 2
