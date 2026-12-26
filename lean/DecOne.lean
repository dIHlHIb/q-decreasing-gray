import AfterOne
namespace Gray

@[simp] theorem dec_one (q : Nat) (w : Word) : Decreasing q (true::w) ↔ Decreasing q w := by
  rw [runs,after_one]
  refine and_iff_right ?_
  rintro v (_|a) b ha hv e
  · contradiction
  · simp [Z,List.replicate_succ] at e

end Gray
