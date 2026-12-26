import UpRows
namespace Gray

def upper (n r : Nat) : Region := fun d j _ =>
  d = 0 ∨ (r+1 ≤ d ∧ (n = r+1 → j = 1))
def beginAt (n r : Nat) := if n = r then Z n else T n (r+1)

theorem short_upper {n r a : Nat} (ih : IH n) (hr : r = 2*a+3) (hn : r ≤ n)
    (par : a%2 = 0) (hs : n < r+4) :
    Walk n (upper n r) (beginAt n r) (Z n) := by
  have z := zero_walk n
  unfold beginAt
  split
  · apply z.reframe
    intro d j w h
    unfold Cell at h
    unfold zeroCell upper
    omega
  rcases (by omega : n = r+1 ∨ n = r+2 ∨ n = r+3) with e|e|e
  · have p := tile_walk (d := r+1) (j := 1) (by omega) (by omega) (by omega)
      (ih.full (by omega) (by omega))
    rw [show A (n-(r+1)) = E (n-(r+1)) by rw [show n-(r+1) = 0 by omega]; rfl] at p
    apply p.weld z _ (T_zero (d := r+1) (by omega) (by omega) (by omega))
    intro d j w h
    unfold Cell at h
    simp only [zeroCell,tile,upper,and_true]
    omega
  · apply (upper_pair ih hr (by omega) par).weld z _ (T_zero (by omega) (by omega) (by omega))
    intro d j w h
    unfold Cell at h
    unfold pairRows zeroCell upper
    omega
  · have p := last_all (r := r+2) (a := a+1) ih (by omega) e (by omega)
    apply p.weld z _ (T_zero (by omega) (by omega) (by omega))
    intro d j w _
    unfold zeroCell upper
    omega

end Gray
