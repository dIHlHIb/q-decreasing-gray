import MainNew
import UnitTheorem
namespace Gray

/-- Every positive integer parameter, all lengths, including the empty word. -/
theorem theorem1 (q n : Nat) (hq : 1 ≤ q) :
    ∃ xs : List Word, Listing q n xs ∧
      (2 ≤ q → ∀ x, xs.head? = some x ∨ xs.getLast? = some x →
        Short (if q = 2 then 4 else 3) x) := by
  by_cases h : 2 ≤ q
  · obtain ⟨xs,l,s⟩ := main_new q n h
    exact ⟨xs,l,fun _ => s⟩
  · have e : q = 1 := by omega
    subst q
    obtain ⟨xs,l⟩ := unitTheorem n
    exact ⟨xs,l,by omega⟩

end Gray
