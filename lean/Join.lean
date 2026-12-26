import Prefix
namespace Gray

theorem Span.join {P A B x y u v} (a : Span A x y) (b : Span B u v)
    (s : Split P A B) (e : Flip y u) : Span P x v := by
  obtain ⟨xs,f,l,n,c,m⟩ := a
  obtain ⟨ys,g,k,o,d,t⟩ := b
  refine ⟨xs ++ ys, by simp [f], by simp [k], ?_, c.append d l g e, ?_⟩
  · apply List.pairwise_append.mpr
    exact ⟨n,o,fun w hw _ hw' eq => s.2 w ((m w).mp hw) ((t w).mp (eq.symm ▸ hw'))⟩
  · intro w
    rw [List.mem_append, m, t, s.1]

end Gray
