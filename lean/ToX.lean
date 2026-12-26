import ToT
namespace Gray

theorem X_zero {n d : Nat} (h : 0 < d) (hn : d ≤ n) (hs : n ≤ d+3) :
    Flip (X n d 1) (Z n) := by
  apply to_zero h hn
  rcases (by omega : n-d = 0 ∨ n-d = 1 ∨ n-d = 2 ∨ n-d = 3) with e|e|e|e <;> rw [e] <;> rfl

end Gray
