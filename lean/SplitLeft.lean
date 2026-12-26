import PickDefs
namespace Gray

theorem Split.left {P A B} (h : Split P A B) (Q : Lang) :
    Split (branch P Q) (pre false A) (branch B Q) := by
  constructor
  · rintro (_|⟨_|_,w⟩) <;> simp [branch, pre, h.1]
  · rintro _ ⟨w,rfl,hw⟩
    exact h.2 w hw

end Gray
