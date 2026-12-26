import DownLink
namespace Gray

def lower (n r : Nat) : Region := if n = r+1 then partialRows r else pairRows r
def enter (n r : Nat) := if r = 3 ∨ r+3 ≤ n then X n r 1 else X n (r-1) 1

theorem lower_walk {n r a : Nat} (ih : IH n) (hr : r = 2*a+3) (hn : r ≤ n)
    (par : a%2 = 0) : Walk n (lower n r) (enter n r) (T n r) := by
  unfold lower enter
  by_cases h : r = 3
  · rw [if_pos (Or.inl h)]
    apply (tile_walk hn (j := 1) (by omega) (by omega)
      (ih.full (by omega) hn)).reframe
    intro d j w hw
    unfold Cell at hw
    split <;> simp only [tile,pairRows,partialRows,and_true] <;> omega
  have ha : 0 < a := by omega
  by_cases e : n = r+1
  · rw [if_pos e, if_neg (by omega)]
    have t := partial_rows ih hr ha e
    rw [if_neg (by omega)] at t
    unfold T Y X at *
    rw [show E (n-(r-1)) = A (n-(r-1)) by rw [show n-(r-1) = 2 by omega]; rfl,
       show A (n-r) = E (n-r) by rw [show n-r = 1 by omega]; rfl] at t
    exact t
  rw [if_neg e]
  split
  · exact long_rows ih hr ha (by omega) par
  · have eq : A (n-r) = E (n-r) := by
      rcases (by omega : n-r = 0 ∨ n-r = 2) with u|u <;> rw [u] <;> rfl
    have t := normal_rows ih hr ha hn (.inr eq)
    rwa [if_neg (by omega)] at t

end Gray
