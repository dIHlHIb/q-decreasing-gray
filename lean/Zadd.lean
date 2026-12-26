import ZeroWalk
namespace Gray

theorem Zadd (a b : Nat) : Z (a+b) = Z a ++ Z b := by
  induction a with
  | zero => simp [Z]
  | succ a ih =>
    rw [Nat.succ_add]
    exact congrArg (List.cons false) ih

end Gray
