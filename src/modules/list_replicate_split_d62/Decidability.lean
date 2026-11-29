namespace RepSplit.Decidability
structure RepSpec where
  count : Nat
  value : Nat
def repN (n : Nat) (x : Nat) : List Nat :=
  match n with
  | 0 => []
  | k + 1 => x :: repN k x
def benchCount : Nat := 16
def benchValue : Nat := 3
theorem bench_length : (repN benchCount benchValue).length = 16 := rfl
theorem bench_split : repN 10 3 = repN 4 3 ++ repN 6 3 := rfl
end RepSplit.Decidability
