import ChainMap
namespace Gray

theorem Span.rev {P x y} (h : Span P x y) : Span P y x := by
  obtain ⟨ws,f,l,n,c,m⟩ := h
  refine ⟨ws.reverse, by simp [l], by simp [f], ?_, c.rev, by simpa using m⟩
  exact List.pairwise_reverse.mpr (List.Pairwise.imp (fun ne => Ne.symm ne) n)

end Gray
