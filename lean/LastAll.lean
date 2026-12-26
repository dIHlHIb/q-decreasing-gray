import LastPartial
namespace Gray

theorem last_all {n r a : Nat} (ih : IH n) (hr : r = 2*a+3) (hn : n = r+1)
    (ha : a%2 = 1) :
    Walk n (fun d _ _ => r-1 ≤ d) (T n (r-1)) (T n (r+1)) := by
  have p := partial_rows ih hr (by omega) hn
  rw [if_pos ha] at p
  have u := tile_walk (d := r+1) (j := 1) (by omega) (by omega) (by omega)
    (ih.full (by omega) (by omega))
  rw [show A (n-(r+1)) = E (n-(r+1)) by rw [show n-(r+1) = 0 by omega]; rfl] at u
  apply p.weld u _ (horizontal (d := r+1) (j := 1) (by omega) _).symm
  intro d j w hw
  simp only [partialRows,tile,and_true]
  unfold Cell at hw
  omega

end Gray
