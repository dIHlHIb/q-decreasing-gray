import AfterZero
namespace Gray

theorem after_zeros (q a : Nat) (w : Word) : After q (Z a ++ w) ↔ After q w := by
  induction a with
  | zero => rfl
  | succ a ih => exact (after_zero _ _).trans ih

end Gray
