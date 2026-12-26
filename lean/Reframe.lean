import Weld
namespace Gray

theorem Walk.reframe {n F x y} (a : Walk n F x y) (H : Region)
    (s : ∀ d j w, Cell n d j w → (F d j w ↔ H d j w)) :
    Walk n H x y := by
  apply Span.change a
  intro w
  constructor <;> rintro ⟨d,j,t,h,c,rfl⟩
  · exact ⟨_,_,_,h,(s d j t h).mp c,rfl⟩
  · exact ⟨_,_,_,h,(s d j t h).mpr c,rfl⟩

end Gray
