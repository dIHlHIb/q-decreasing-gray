import Distinct
namespace Gray

theorem IH.head {n d : Nat} (ih : IH n) (h : 0 < d) (hn : d ≤ n) :
    Span (fun w => Starts (n-d) w ∧ w = A (n-d)) (A (n-d)) (A (n-d)) := by
  apply (single _).change
  intro w
  exact ⟨fun e => ⟨e.symm ▸ (ih _ (by omega : n-d < n)).ends.1,e⟩,And.right⟩

end Gray
