namespace RevInvD68.PropTests
theorem involutive_law (xs : List Nat) : xs.reverse.reverse = xs := List.reverse_reverse xs
theorem nil_law : ([] : List Nat).reverse = [] := rfl
theorem singleton_law (x : Nat) : ([x] : List Nat).reverse = [x] := rfl
end RevInvD68.PropTests
