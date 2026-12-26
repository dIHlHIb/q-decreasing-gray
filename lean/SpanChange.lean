import Pick
namespace Gray

theorem Span.change {P Q : Lang} {x y} (h : Span P x y) (e : ∀ w, P w ↔ Q w) :
    Span Q x y := by
  rwa [show Q = P from funext fun w => propext (e w).symm]

end Gray
