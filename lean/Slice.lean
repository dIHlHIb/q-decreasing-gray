import Rows
namespace Gray

theorem slice (f : Nat → Bool) (a n : Nat) (h : (List.range' a n).all f = true)
    (s : Nat) (lo : a ≤ s) (hi : s < a+n) : f s = true := by
  apply List.all_eq_true.mp h
  simp [List.mem_range']
  exact ⟨s-a, by omega, by omega⟩

end Gray
