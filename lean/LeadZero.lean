import LeadOne
namespace Gray

theorem lead_zero (a b : Nat) (w : Word) (h : 0 < b) :
    lead false (Z a ++ O b ++ w) = a := by
  rw [List.append_assoc]
  apply lead_rep
  cases b; contradiction; rfl

end Gray
