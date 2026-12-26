import Lift
namespace Gray

theorem short_code (k : Nat) (w : Word) (h : code w < 2^k) : Short k w := by
  induction w generalizing k with
  | nil => simp [Short]
  | cons b w ih =>
    rw [code_cons] at h
    cases k with
    | zero =>
      simp only [Nat.pow_zero] at h
      have e : b = false := by cases b <;> simp_all only [Bool.toNat_true] <;> omega
      have t := ih 0 (by rw [Nat.pow_zero]; omega)
      simp [Short] at t
      simp [Short,e,t]
    | succ k =>
      rw [Nat.pow_succ] at h
      exact ih k (by omega)

end Gray
