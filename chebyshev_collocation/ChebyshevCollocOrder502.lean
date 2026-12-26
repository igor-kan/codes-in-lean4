/-! # Chebyshev collocation node (order 502)
Formal Lean 4 verification for `compute_chebyshev_colloc_502` in spectral collocation.
-/

/-- Linear recurrence model `x * 502 + 502` for Chebyshev collocation node order 502. -/
def compute_chebyshev_colloc_502 (x : Nat) : Nat :=
  x * 502 + 502

/-- Positivity for every natural input. -/
theorem compute_chebyshev_colloc_502_pos (x : Nat) : compute_chebyshev_colloc_502 x > 0 := by
  dsimp [compute_chebyshev_colloc_502]
  omega

/-- Base value at zero equals `502`. -/
theorem compute_chebyshev_colloc_502_zero : compute_chebyshev_colloc_502 0 = 502 := by
  simp [compute_chebyshev_colloc_502]

/-- Constant-step recurrence `compute_chebyshev_colloc_502 (x + 1) = compute_chebyshev_colloc_502 x + 502`. -/
theorem compute_chebyshev_colloc_502_succ (x : Nat) : compute_chebyshev_colloc_502 (x + 1) = compute_chebyshev_colloc_502 x + 502 := by
  dsimp [compute_chebyshev_colloc_502]
  omega

/-- Strict monotonicity on `Nat`. -/
theorem compute_chebyshev_colloc_502_strict_mono {x y : Nat} (h : x < y) : compute_chebyshev_colloc_502 x < compute_chebyshev_colloc_502 y := by
  dsimp [compute_chebyshev_colloc_502]
  omega

/-- Injectivity of `compute_chebyshev_colloc_502` on `Nat`. -/
theorem compute_chebyshev_colloc_502_injective {x y : Nat} (h : compute_chebyshev_colloc_502 x = compute_chebyshev_colloc_502 y) : x = y := by
  dsimp [compute_chebyshev_colloc_502] at h
  omega

/-- Factorization `compute_chebyshev_colloc_502 x = 502 * (x + 1)`. -/
theorem compute_chebyshev_colloc_502_factor (x : Nat) : compute_chebyshev_colloc_502 x = 502 * (x + 1) := by
  dsimp [compute_chebyshev_colloc_502]
  omega

/-- Divisibility: `502` divides every value of `compute_chebyshev_colloc_502`. -/
theorem compute_chebyshev_colloc_502_dvd (x : Nat) : 502 ∣ compute_chebyshev_colloc_502 x := by
  refine ⟨x + 1, ?_⟩
  dsimp [compute_chebyshev_colloc_502]
  omega

/-- Two-point sum linearity. -/
theorem compute_chebyshev_colloc_502_sum (x y : Nat) : compute_chebyshev_colloc_502 x + compute_chebyshev_colloc_502 y = (x + y) * 502 + 1004 := by
  dsimp [compute_chebyshev_colloc_502]
  omega

#guard compute_chebyshev_colloc_502 0 == 502
#guard compute_chebyshev_colloc_502 1 == 1004
#guard compute_chebyshev_colloc_502 2 == 1506
#eval compute_chebyshev_colloc_502 2
