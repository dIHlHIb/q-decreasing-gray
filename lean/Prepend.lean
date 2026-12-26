import WalkReverse
namespace Gray

theorem Span.prepend {P x y} (h : Span P x y) (w : Word) :
    Span (fun t => ∃ v, P v ∧ t = w ++ v) (w ++ x) (w ++ y) := by
  induction w with
  | nil => simpa using h
  | cons b w ih =>
    apply (ih.cons b).change
    intro t
    simp [pre]
    constructor
    · rintro ⟨v,rfl,u,a,rfl⟩
      exact ⟨_,a,rfl⟩
    · rintro ⟨v,a,rfl⟩
      exact ⟨_,rfl,_,a,rfl⟩

end Gray
