import Block
namespace Gray

theorem zero_word (q n : Nat) : Decreasing q (Z n) := by
  intro u v a b _ _ _ h hb
  have t : true ∈ Z n := by
    rw [h]
    cases b with
    | zero => contradiction
    | succ b => simp [O,List.replicate_succ]
  simp [Z] at t

end Gray
