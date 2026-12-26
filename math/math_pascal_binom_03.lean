/-! # math_pascal_binom_03
Binomial coefficient and Pascal triangle identities module #3.
-/
def binom_3 : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom_3 n k + binom_3 n (k + 1)

theorem binom_3_zero_right (n : Nat) : binom_3 n 0 = 1 := by
  cases n <;> rfl

theorem binom_3_self (n : Nat) : binom_3 n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hgt : ∀ m r, m < r → binom_3 m r = 0 := by
      intro m
      induction m with
      | zero =>
        intro r hr; cases r with | zero => omega | succ r' => rfl
      | succ m ihm =>
        intro r hr
        cases r with
        | zero => omega
        | succ r' =>
          simp [binom_3, ihm r' (by omega), ihm (r' + 1) (by omega)]
    simp [binom_3, ih, hgt n (n + 1) (by omega)]

theorem binom_3_pascal (n r : Nat) :
    binom_3 (n + 1) (r + 1) = binom_3 n r + binom_3 n (r + 1) := rfl
