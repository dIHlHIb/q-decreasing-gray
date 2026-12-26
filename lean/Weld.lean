import CellInj
namespace Gray

theorem Walk.weld {n F G x y u v} (a : Walk n F x y) (b : Walk n G u v)
    (H : Region) (link : Flip y u)
    (s : ∀ d j w, Cell n d j w →
      (H d j w ↔ F d j w ∨ G d j w) ∧ (F d j w → G d j w → False)) :
    Walk n H x v := by
  apply Span.join a b _ link
  constructor
  · intro w
    constructor
    · rintro ⟨d,j,t,h,c,rfl⟩
      rcases (s d j t h).1.mp c with f|g
      · exact .inl ⟨_,_,_,h,f,rfl⟩
      · exact .inr ⟨_,_,_,h,g,rfl⟩
    · rintro (⟨d,j,t,h,c,rfl⟩|⟨d,j,t,h,c,rfl⟩)
      · exact ⟨_,_,_,h,(s d j t h).1.mpr (.inl c),rfl⟩
      · exact ⟨_,_,_,h,(s d j t h).1.mpr (.inr c),rfl⟩
  · rintro _ ⟨d,j,t,h,c,rfl⟩ ⟨r,i,u,k,g,e⟩
    obtain ⟨rfl,rfl,rfl⟩ := cell_inj h k e
    exact (s d j t h).2 c g

end Gray
