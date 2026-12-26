import ManyGrid
import TwoTheorem
namespace Gray

/-- Theorem 1 for the two certificate families, including the bound on both ends. -/
theorem main_new (q n : Nat) (hq : 2 ≤ q) :
    ∃ xs, Listing q n xs ∧ ∀ x, xs.head? = some x ∨ xs.getLast? = some x →
      Short (if q = 2 then 4 else 3) x := by
  by_cases e : q = 2
  · subst q
    exact twoTheorem n
  · have lo : 5 ≤ smallPeriod (q+2) := by unfold smallPeriod; split <;> omega
    have hi : smallPeriod (q+2) ≤ 18 := by unfold smallPeriod; split <;> omega
    obtain ⟨xs,h,g⟩ := many_grid _ lo hi
    rw [if_neg e]
    exact certified (q := q) (k := 3) (T := many) hq h g n

end Gray
