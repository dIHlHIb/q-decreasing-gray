import Runs
namespace Gray

theorem after_zero (q : Nat) (w : Word) : After q (false::w) ↔ After q w := by
  constructor
  · exact fun h u v e => h (false::u) v (by simp [e])
  · rintro h (_|⟨b,u⟩) v e
    · simp at e
    · exact h u v (List.cons.inj e).2

end Gray
