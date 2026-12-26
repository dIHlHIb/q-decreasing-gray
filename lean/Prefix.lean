import Reverse
namespace Gray

theorem Span.cons {P x y} (h : Span P x y) (b : Bool) :
    Span (pre b P) (b::x) (b::y) := by
  obtain ⟨ws,f,l,n,c,m⟩ := h
  refine ⟨ws.map (List.cons b), by simp [f], by simp [l], ?_, c.map b, ?_⟩
  · apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun {_ _} h e => h (List.cons.inj e).2) n
  · intro w
    simp only [List.mem_map, m, pre]
    exact ⟨fun ⟨v,a,b'⟩ => ⟨v,b'.symm,a⟩, fun ⟨v,b',a⟩ => ⟨v,a,b'.symm⟩⟩

end Gray
