import TwoRows
namespace Gray

theorem Span.tail {P x y} (h : Span P x y) (ne : x ≠ y) :
    ∃ v, Flip x v ∧ Span (fun w => P w ∧ w ≠ x) v y := by
  obtain ⟨ws,f,l,nd,c,m⟩ := h
  match ws with
  | [] => contradiction
  | [u] => simp at f l; exact False.elim (ne (f.symm.trans l))
  | u::v::vs =>
    simp at f
    subst u
    obtain ⟨nm,n⟩ := List.nodup_cons.mp nd
    refine ⟨v,c.1,v::vs,rfl,l,n,c.2,?_⟩
    intro w
    change _ ↔ P w ∧ w ≠ x
    rw [← m w]
    constructor
    · intro e
      exact ⟨List.mem_cons.mpr (.inr e),fun eq => nm (eq ▸ e)⟩
    · exact fun ⟨e,k⟩ => (List.mem_cons.mp e).resolve_left k

end Gray
