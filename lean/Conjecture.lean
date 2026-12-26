import Main
namespace Gray

theorem conjecture (q n : Nat) (hq : 1 ≤ q) : ∃ xs, Listing q n xs := by
  obtain ⟨xs,h,_⟩ := theorem1 q n hq
  exact ⟨xs,h⟩

end Gray
