namespace ModHom.Types
structure ModSpec where
  base : Nat
  modulus : Nat
def moduleSlug : String := "mod_mul_square_hom_d62"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end ModHom.Types
