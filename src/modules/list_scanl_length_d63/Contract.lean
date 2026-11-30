namespace ScanLen.Contract
def idNat (x : Nat) : Nat := x
theorem idNat_eq (x : Nat) : idNat x = x := rfl
def constUnit (x : Nat) : Unit := ()
end ScanLen.Contract
