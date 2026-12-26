import DownRows
namespace Gray

theorem upper_pair {n r a : Nat} (ih : IH n) (hr : r = 2*a+3) (hn : r+2 ≤ n)
    (par : a%2 = 0) :
    Walk n (pairRows (r+2)) (T n (r+1)) (T n (r+2)) := by
  have h := normal_rows ih (a := a+1) (by omega) (by omega) hn (.inl (by omega))
  rw [if_pos (by omega)] at h
  exact h

end Gray
