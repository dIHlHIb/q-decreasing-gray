import PeriodWord
namespace Gray

theorem IH.full {n : Nat} (ih : IH n) {d : Nat} (h : 0 < d) (hn : d ≤ n) :
    Span (fun w => Starts (n-d) w ∧ True) (A (n-d)) (E (n-d)) :=
  (ih _ (by omega)).change (by simp)

end Gray
