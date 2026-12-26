import Scan
namespace Gray

theorem lead_length (w : Word) : lead true w ≤ w.length := by
  obtain ⟨v,_,e⟩ := lead_split w
  have eq := congrArg List.length e
  simp [O] at eq
  omega

end Gray
