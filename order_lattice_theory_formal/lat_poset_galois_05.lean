/-! # lat_poset_galois_05
Galois connection and monotone adjunction laws module #5.
-/
/-- A monotone pair `(l, u)` forming a Galois connection on `Nat`. -/
def isGalois_5 (l u : Nat → Nat) : Prop :=
  ∀ a b, l a ≤ b ↔ a ≤ u b

/-- The lower adjoint `l` is always monotone. -/
theorem galois_5_lower_mono (l u : Nat → Nat) (hg : isGalois_5 l u)
    {a b : Nat} (h : a ≤ b) : l a ≤ l b := by
  have hb : b ≤ u (l b) := (hg b (l b)).1 (Nat.le_refl _)
  exact (hg a (l b)).2 (Nat.le_trans h hb)

/-- The upper adjoint `u` is always monotone. -/
theorem galois_5_upper_mono (l u : Nat → Nat) (hg : isGalois_5 l u)
    {a b : Nat} (h : a ≤ b) : u a ≤ u b := by
  have ha : l (u a) ≤ a := (hg (u a) a).2 (Nat.le_refl _)
  exact (hg (u a) b).1 (Nat.le_trans ha h)

/-- Unit law: `a ≤ u (l a)`. -/
theorem galois_5_unit (l u : Nat → Nat) (hg : isGalois_5 l u) (a : Nat) :
    a ≤ u (l a) := (hg a (l a)).1 (Nat.le_refl _)

/-- Counit law: `l (u b) ≤ b`. -/
theorem galois_5_counit (l u : Nat → Nat) (hg : isGalois_5 l u) (b : Nat) :
    l (u b) ≤ b := (hg (u b) b).2 (Nat.le_refl _)

/-- Concrete example: `(· - 5, · + 5)` is a Galois connection on `Nat`. -/
theorem galois_5_shift_example : isGalois_5 (fun x => x - 5) (fun y => y + 5) := by
  intro a b
  dsimp
  omega
