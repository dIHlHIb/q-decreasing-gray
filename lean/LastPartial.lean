import LastPairs
namespace Gray

def partialRows (r : Nat) : Region := fun d j _ =>
  (r-1 ≤ d ∧ d ≤ r) ∨ (d = r+1 ∧ 2 ≤ j)

theorem partial_rows {n r a : Nat} (ih : IH n) (hr : r = 2*a+3)
    (ha : 0 < a) (hn : n = r+1) :
    Walk n (partialRows r) (T n (r-1))
      (if a%2 = 1 then Y n (r+1) 2 else X n r 1) := by
  have k := stripe_walk (d := r-1) (by omega) ha (by omega)
    (ih.full (by omega) (by omega)).rev
  have l := tile_walk (d := r) (j := a+1) (by omega) (by omega) (by omega)
    (ih.full (by omega) (by omega)).rev
  have e := vertical (n := n) (d := r-1) (j := a) (by omega) (by omega)
  rw [Nat.sub_add_cancel (by omega : 1 ≤ r)] at e
  have eq : E (n-(r-1)) = A (n-(r-1)) := by rw [show n-(r-1) = 2 by omega]; rfl
  rw [eq,ite_self] at k
  have u := k.weld l (fun d j _ => (d = r-1 ∧ 1 ≤ j ∧ j ≤ a) ∨ (d = r ∧ j = a+1)) e
    (by intro d j w _; simp only [stripe,tile,and_true]; exact ⟨trivial, by omega⟩)
  unfold T Y
  rw [eq]
  apply u.weld (last_pairs ih hr ha hn) _ (horizontal (d := r) (j := a) (by omega) _).symm
  intro d j w hw
  unfold partialRows lastPairs
  unfold Cell at hw
  omega

end Gray
