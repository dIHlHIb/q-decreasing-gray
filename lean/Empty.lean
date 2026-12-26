import Forbidden
namespace Gray

theorem emptyListing (q : Nat) : Listing q 0 [[]] := by
  refine ⟨by simp,by simp,by trivial,?_⟩
  intro w
  simp
  intro e
  subst w
  exact zero_word q 0

end Gray
