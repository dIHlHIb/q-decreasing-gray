import Tile
namespace Gray

/-- Alternating orientations of blocks indexed from one. -/
theorem snake {n m : Nat} (hm : 0 < m) (F G : Nat → Region) (X Y : Nat → Word)
    (blocks : ∀ i, 1 ≤ i → i ≤ m → Walk n (G i) (X i) (Y i))
    (adj : ∀ i, 1 ≤ i → i < m → Flip (X i) (X (i+1)) ∧ Flip (Y i) (Y (i+1)))
    (first : ∀ d j w, Cell n d j w → (G 1 d j w ↔ F 1 d j w))
    (part : ∀ i, 1 ≤ i → i < m → ∀ d j w, Cell n d j w →
      (F (i+1) d j w ↔ F i d j w ∨ G (i+1) d j w) ∧
      (F i d j w → G (i+1) d j w → False)) :
    Walk n (F m) (X 1) (if m % 2 = 1 then Y m else X m) := by
  suffices ∀ t, t ≤ m → Walk n (F (t+1)) (X 1)
      (if (t+1)%2 = 1 then Y (t+1) else X (t+1)) ∨ t = m by
    have h := (this (m-1) (by omega)).resolve_right (by omega)
    rwa [Nat.sub_add_cancel hm] at h
  intro t
  induction t with
  | zero => exact fun _ => .inl ((blocks 1 (by decide) hm).reframe _ first)
  | succ t ih =>
    intro ht
    by_cases h : t+1 = m
    · exact .inr h
    have p := (ih (by omega)).resolve_right (by omega)
    have b := blocks (t+1+1) (by omega) (by omega)
    have e := adj (t+1) (by omega) (by omega)
    have s := part (t+1) (by omega) (by omega)
    left
    by_cases h' : (t+1)%2 = 1
    · rw [if_pos h'] at p
      rw [if_neg (by omega)]
      exact p.weld b.rev _ e.2 s
    · rw [if_neg h'] at p
      rw [if_pos (by omega)]
      exact p.weld b _ e.1 s

end Gray
