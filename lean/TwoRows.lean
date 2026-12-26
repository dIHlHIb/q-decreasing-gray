import AllTail
namespace Gray

def pairRows (r : Nat) : Region := fun d _ _ => r-1 ≤ d ∧ d ≤ r

theorem normal_rows {n r a : Nat} (ih : IH n) (hr : r = 2*a+3) (ha : 0 < a)
    (hn : r ≤ n) (h : a%2 = 1 ∨ A (n-r) = E (n-r)) :
    Walk n (pairRows r) (if a%2 = 1 then T n (r-1) else X n (r-1) 1) (T n r) := by
  have k := ih.full (d := r-1) (by omega) (by omega)
  have l := ih.full (d := r) (by omega) hn
  have lo : Walk n (stripe (r-1) a (fun _ => True))
      (if a%2 = 1 then T n (r-1) else X n (r-1) 1) (X n (r-1) a) := by
    split
    · simpa only [if_pos (by assumption : a%2 = 1)] using
        stripe_walk (by omega) ha (by omega) k.rev
    · simpa only [if_neg (by assumption : ¬a%2 = 1)] using
        stripe_walk (by omega) ha (by omega) k
  have up : Walk n (stripe r (a+1) (fun _ => True)) (T n r) (Y n r (a+1)) := by
    have t := stripe_walk hn (Nat.succ_pos a) (by omega) l.rev
    split at t
    · have e := h.resolve_left (by omega)
      rw [e] at t
      exact t
    · exact t
  have e := vertical (n := n) (d := r-1) (j := a) (by omega) (by omega)
  rw [Nat.sub_add_cancel (by omega : 1 ≤ r)] at e
  apply lo.weld up.rev _ e
  intro d j w hw
  simp only [pairRows,stripe,and_true]
  unfold Cell at hw
  omega

end Gray
