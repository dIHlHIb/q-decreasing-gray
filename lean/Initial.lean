import ShortCode
namespace Gray

theorem initial {L k : Nat} {T : Table} {xs : List Nat} (hl : 4 ≤ L)
    (e : clockCover (smallPeriod L) xs)
    (g : Grid (smallPeriod L) xs (fun top t => passes T (2^k) top t = true))
    (n : Nat) :
    ∃ x y, Span (words L n false (n+1)) x y ∧ Short k x ∧ Short k y := by
  have H := cover hl e g
  have pass := (H n).1
  change passes T (2^k) true (actual L n false (n+1)) = true at pass
  unfold passes at pass
  dsimp only at pass
  have start := (Bool.and_eq_true_iff.mp pass).1
  simp only [Bool.not_true, Bool.false_or] at start
  obtain ⟨c,hc,hb⟩ := List.any_eq_true.mp start
  have all := lift hl (fun r => (H r).2) n false (n+1) ⟨by omega,by simp⟩
  obtain ⟨x,y,s,hx,hy⟩ := all c hc
  simp only [Bool.and_eq_true,decide_eq_true_eq] at hb
  exact ⟨x,y,s,short_code k x (hx ▸ hb.1),short_code k y (hy ▸ hb.2)⟩

end Gray
