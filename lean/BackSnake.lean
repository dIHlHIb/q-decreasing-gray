import LongRows
namespace Gray

theorem back_snake {n m : Nat} (hm : 0 < m) (F G : Nat → Region) (X Y : Nat → Word)
    (blocks : ∀ i, 1 ≤ i → i ≤ m → Walk n (G i) (X i) (Y i))
    (adj : ∀ i, 1 ≤ i → i < m → Flip (X i) (X (i+1)) ∧ Flip (Y i) (Y (i+1)))
    (first : ∀ d j w, Cell n d j w → (G 1 d j w ↔ F 1 d j w))
    (part : ∀ i, 1 ≤ i → i < m → ∀ d j w, Cell n d j w →
      (F (i+1) d j w ↔ F i d j w ∨ G (i+1) d j w) ∧
      (F i d j w → G (i+1) d j w → False)) :
    Walk n (F m) (X m) (if m % 2 = 1 then Y 1 else X 1) := by
  split
  · rename_i h
    have s := snake hm F G Y X (fun i hi h => (blocks i hi h).rev)
      (fun i hi h => (adj i hi h).symm) first part
    rw [if_pos h] at s
    exact s.rev
  · rename_i h
    have s := snake hm F G X Y blocks adj first part
    rw [if_neg h] at s
    exact s.rev

end Gray
