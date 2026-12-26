import UnitWalk
namespace Gray

theorem unitTheorem (n : Nat) : ∃ xs, Listing 1 n xs := by
  obtain ⟨xs,h,_,_⟩ := toList (unit_walk n)
  exact ⟨xs,h⟩

end Gray
