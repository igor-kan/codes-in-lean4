namespace RepSplit.UnitTests
structure RepSpec where
  count : Nat
  value : Nat
def repN (n : Nat) (x : Nat) : List Nat :=
  match n with
  | 0 => []
  | k + 1 => x :: repN k x
theorem triple_seven : repN 3 7 = [7, 7, 7] := rfl
theorem zero_copy : repN 0 5 = [] := rfl
theorem single_zero : repN 1 0 = [0] := rfl
theorem four_twos_length : (repN 4 2).length = 4 := rfl
end RepSplit.UnitTests
