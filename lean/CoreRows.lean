import LongUpper
namespace Gray

/-- Inwards from row r, include all remaining rows and the zero word. -/
theorem core_rows {n : Nat} (ih : IH n) (r a : Nat) (hr : r = 2*a+3)
    (hn : r ≤ n) (par : a%2 = 0) :
    Walk n (region r) (beginAt n r) (T n r) := by
  have lo := lower_walk ih hr hn par
  have part : ∀ d j w, Cell n d j w →
      (region r d j w ↔ upper n r d j w ∨ lower n r d j w) ∧
      (upper n r d j w → lower n r d j w → False) := by
    intro d j w h
    unfold Cell at h
    unfold region upper lower
    split <;> simp only [partialRows,pairRows] <;> omega
  by_cases hs : n < r+4
  · apply (short_upper ih hr hn par hs).weld lo _ _ part
    apply Flip.symm
    unfold enter
    split <;> exact X_zero (by omega) (by omega) (by omega)
  · have rec := core_rows ih (r+4) (a+2) (by omega) (by omega) (by omega)
    rw [enter,if_pos (by omega)] at lo
    exact (long_upper ih hr par (by omega) rec).weld lo _ (down_link (by omega) (by omega)) part
termination_by n-r

end Gray
