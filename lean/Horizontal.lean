import Snake
namespace Gray

theorem horizontal {d j : Nat} (h : j < d) (v : Word) :
    Flip (stamp d j v) (stamp d (j+1) v) := by
  refine ⟨Z (d-(j+1)), O j ++ v, false, ?_, ?_⟩
  · unfold stamp
    rw [List.append_assoc,zero_extend,show d-(j+1)+1 = d-j by omega]
  · unfold stamp
    rw [List.append_assoc]
    rfl

end Gray
