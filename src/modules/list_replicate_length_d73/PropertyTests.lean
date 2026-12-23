namespace RepListD73.PropTests
def buildList (v : Nat) : Nat -> List Nat
  | 0 => []
  | n + 1 => v :: buildList v n
theorem length_law (v n : Nat) : (buildList v n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [buildList, ih]
theorem map_id_law (v n : Nat) :
    (buildList v n).map (fun x => x) = buildList v n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [buildList, ih]
end RepListD73.PropTests
