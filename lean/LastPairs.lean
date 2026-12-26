import BackSnake
namespace Gray

def lastPairs (r i : Nat) : Region := fun d j _ =>
  (d = r ∧ 1 ≤ j ∧ j ≤ i) ∨ (d = r+1 ∧ 2 ≤ j ∧ j ≤ i+1)

def lastPair (r i : Nat) : Region := fun d j _ =>
  (d = r ∧ j = i) ∨ (d = r+1 ∧ j = i+1)

theorem last_pairs {n r a : Nat} (ih : IH n) (hr : r = 2*a+3)
    (ha : 0 < a) (hn : n = r+1) :
    Walk n (lastPairs r a) (X n r a)
      (if a%2 = 1 then Y n (r+1) 2 else X n r 1) := by
  apply back_snake ha (lastPairs r) (lastPair r) (X n r) (fun i => Y n (r+1) (i+1))
  · intro i hi h
    have l := tile_walk (d := r) (by omega) hi (by omega) (ih.full (by omega) (by omega))
    have u := tile_walk (d := r+1) (j := i+1) (by omega) (by omega) (by omega)
      (ih.full (by omega) (by omega))
    have e := vertical (n := n) (d := r) (j := i) (by omega) (by omega)
    unfold X Y at e
    rw [show A (n-r) = E (n-r) by rw [show n-r = 1 by omega]; rfl,
        show E (n-(r+1)) = A (n-(r+1)) by rw [show n-(r+1) = 0 by omega]; rfl] at e
    apply l.weld u _ e
    intro d j w _
    simp only [tile,lastPair,and_true]
    exact ⟨trivial, by omega⟩
  · intro i hi h
    exact ⟨horizontal (by omega) _,horizontal (by omega) _⟩
  · intro d j w _; unfold lastPair lastPairs; omega
  · intro i _ _ d j w _; unfold lastPair lastPairs; omega

end Gray
