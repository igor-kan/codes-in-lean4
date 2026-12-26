/-! # alg_monoid_ring_laws_08
Abstract monoid, group, and ring homomorphism identities module #8.
-/
structure AddMon_8 (α : Type) where
  zero : α
  add : α → α → α
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  zero_add : ∀ a, add zero a = a
  add_zero : ∀ a, add a zero = a

def natAddMon_8 : AddMon_8 Nat where
  zero := 0
  add := (· + ·)
  add_assoc := Nat.add_assoc
  zero_add := Nat.zero_add
  add_zero := Nat.add_zero

theorem addMon_8_zero_unique {α : Type} (M : AddMon_8 α) (e : α)
    (he : ∀ a, M.add e a = a) : e = M.zero := by
  have h1 := M.add_zero e
  have h2 := he M.zero
  rw [h1] at h2
  exact h2

theorem addMon_8_left_id_eval (a : Nat) : natAddMon_8.add 0 a = a :=
  natAddMon_8.zero_add a
