import Edge
namespace Gray

theorem Span.ends {P x y} (h : Span P x y) : P x ∧ P y := by
  obtain ⟨ws,f,l,_,_,m⟩ := h
  rw [← m, ← m]
  constructor
  · exact List.mem_of_mem_head? f
  · exact List.mem_of_mem_getLast? l

end Gray
