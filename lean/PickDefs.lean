import CodePrefix
namespace Gray

def branch (A B : Lang) : Lang
  | [] => False
  | false::w => A w
  | true::w => B w

def Solved (T : Table) (k : Nat) (P : Lang) : Prop :=
  ∀ c ∈ T k, Codes P c.1 c.2.1

def Request (T : Table) (k x y : Nat) : Prop :=
  ((T k).any fun c => (x == c.1 && y == c.2.1) || (y == c.1 && x == c.2.1)) = true

/-- Every available proper piece has paths. Only the root is exempt. -/
inductive Ready (T : Table) : Bool → Pool → Lang → Prop
  | empty (top) : Ready T top .empty (fun _ => False)
  | tip {top k P} (ok : top = false → k ≠ 0 → Solved T k P) : Ready T top (.tip k) P
  | node {top k a b A B} (ok : top = false → k ≠ 0 → Solved T k (branch A B))
      (l : Ready T false a A) (r : Ready T false b B) :
      Ready T top (.node k a b) (branch A B)

theorem Solved.get {T k P x y} (h : Solved T k P) (e : Request T k x y) : Codes P x y := by
  obtain ⟨c,hc,d⟩ := List.any_eq_true.mp e
  simp only [Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq] at d
  rcases d with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact h c hc
  · obtain ⟨u,v,s,a,b⟩ := h c hc
    exact ⟨v,u,s.rev,b,a⟩

end Gray
