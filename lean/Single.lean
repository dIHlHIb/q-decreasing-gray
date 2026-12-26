import SpanChange
namespace Gray

theorem single (x : Word) : Span (fun w => w = x) x x :=
  ⟨[x],rfl,rfl,by simp,by trivial,by simp⟩

end Gray
