import ZeroOne
namespace Gray

theorem zero_extend (a : Nat) (w : Word) :
    Z a ++ false::w = Z (a+1) ++ w := by
  induction a with
  | zero => rfl
  | succ a ih => exact congrArg (List.cons false) ih

end Gray
