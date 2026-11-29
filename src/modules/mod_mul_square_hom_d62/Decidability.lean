namespace ModHom.Decidability
structure ModSpec where
  base : Nat
  modulus : Nat
def benchBase : Nat := 987654
def benchModulus : Nat := 1000
theorem bench_last_three : benchBase % benchModulus = 654 := rfl
theorem bench_product_reduced : (benchBase * 2) % benchModulus = 308 := rfl
end ModHom.Decidability
