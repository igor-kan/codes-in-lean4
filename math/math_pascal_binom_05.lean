/-! # math_pascal_binom_05
Binomial coefficient and Pascal triangle identities module #5.
-/
def binom_5 : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom_5 n k + binom_5 n (k + 1)

theorem binom_5_zero_right (n : Nat) : binom_5 n 0 = 1 := by
  cases n <;> rfl

theorem binom_5_self (n : Nat) : binom_5 n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hgt : ∀ m r, m < r → binom_5 m r = 0 := by
      intro m
      induction m with
      | zero =>
        intro r hr; cases r with | zero => omega | succ r' => rfl
      | succ m ihm =>
        intro r hr
        cases r with
        | zero => omega
        | succ r' =>
          simp [binom_5, ihm r' (by omega), ihm (r' + 1) (by omega)]
    simp [binom_5, ih, hgt n (n + 1) (by omega)]

theorem binom_5_pascal (n r : Nat) :
    binom_5 (n + 1) (r + 1) = binom_5 n r + binom_5 n (r + 1) := rfl
