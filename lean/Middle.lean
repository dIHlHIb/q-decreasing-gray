import StampFlip
namespace Gray

/-- Pair a tail in row r with the full cell just above it. -/
def middle (n r i : Nat) : Region := fun d j w =>
  (d = r ∧ 2 ≤ j ∧ j ≤ i+1 ∧ w ≠ A (n-r)) ∨ (d = r-1 ∧ 1 ≤ j ∧ j ≤ i)

def column (n r i : Nat) : Region := fun d j w =>
  (d = r ∧ j = i+1 ∧ w ≠ A (n-r)) ∨ (d = r-1 ∧ j = i)

theorem middle_walk {n r a : Nat} (ih : IH n) (hr : r = 2*a+3)
    (ha : 0 < a) (hn : r ≤ n) (par : a % 2 = 0) {v : Word}
    (tail : Span (fun w => Starts (n-r) w ∧ w ≠ A (n-r)) v (E (n-r))) :
    Walk n (middle n r a) (stamp r 2 v) (stamp r (a+1) v) := by
  have res := snake (n := n) ha (middle n r) (column n r)
    (fun i => stamp r (i+1) v) (fun i => Y n (r-1) i)
  rw [if_neg (by omega : ¬ a%2 = 1)] at res
  apply res
  · intro i hi h
    have lo := tile_walk (d := r-1) (j := i) (by omega) hi (by omega)
      (ih.full (by omega) (by omega))
    have up := tile_walk hn (j := i+1) (by omega) (by omega) tail
    have e := vertical (n := n) (d := r-1) (j := i) (by omega) (by omega)
    rw [Nat.sub_add_cancel (by omega : 1 ≤ r)] at e
    apply up.weld lo _ e.symm
    intro d j w _
    simp only [tile,column,and_true]
    by_cases hw : w = A (n-r) <;> simp [hw] <;> omega
  · intro i _ _
    exact ⟨horizontal (by omega) _,horizontal (by omega) _⟩
  · intro d j w _
    unfold column middle
    by_cases hw : w = A (n-r) <;> simp [hw] <;> omega
  · intro i _ _ d j w _
    unfold column middle
    by_cases hw : w = A (n-r) <;> simp [hw] <;> omega

end Gray
