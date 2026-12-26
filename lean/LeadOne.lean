import Lead
namespace Gray

theorem lead_one (b : Nat) {w : Word} (h : Boundary w) :
    lead true (O b ++ w) = b := by
  apply lead_rep
  rcases h with rfl|⟨t,rfl⟩ <;> rfl

end Gray
