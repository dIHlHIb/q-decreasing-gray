import DecOne
namespace Gray

@[simp] theorem dec_ones (q b : Nat) (w : Word) :
    Decreasing q (O b ++ w) ↔ Decreasing q w := by
  induction b with
  | zero => rfl
  | succ b ih => exact (dec_one _ _).trans ih

end Gray
