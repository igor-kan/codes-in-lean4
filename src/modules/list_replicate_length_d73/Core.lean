namespace RepListD73.Core
def buildList (v : Nat) : Nat -> List Nat
  | 0 => []
  | n + 1 => v :: buildList v n
theorem buildList_length (v n : Nat) : (buildList v n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [buildList, ih]
theorem buildList_map_id (v n : Nat) :
    (buildList v n).map (fun x => x) = buildList v n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [buildList, ih]
end RepListD73.Core
