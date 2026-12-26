import ToZero
namespace Gray

theorem T_zero {n d : Nat} (h : 0 < d) (hn : d ≤ n) (hs : n ≤ d+2) :
    Flip (T n d) (Z n) := by
  apply to_zero h hn
  rcases (by omega : n-d = 0 ∨ n-d = 1 ∨ n-d = 2) with e|e|e <;> rw [e] <;> rfl

end Gray
