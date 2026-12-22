namespace PowAddD72.UnitTests
def powNat (b : Nat) : Nat -> Nat
  | 0 => 1
  | n + 1 => powNat b n * b
theorem p2_5 : powNat 2 5 = 32 := rfl
theorem p3_3 : powNat 3 3 = 27 := rfl
theorem p0_0 : powNat 0 0 = 1 := rfl
end PowAddD72.UnitTests
