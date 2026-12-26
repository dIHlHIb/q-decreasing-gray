import ToX
namespace Gray

theorem up_link {n d : Nat} (hd : 1 ≤ d) (hn : d+3 ≤ n) :
    Flip (T n d) (T n (d+3)) := by
  refine ⟨Z (d-1),E (n-d),true,stamp_one _ _,?_⟩
  unfold T Y
  rw [stamp_one,show d+3-1 = d-1+3 by omega,Zadd,List.append_assoc,
    show n-d = n-(d+3)+3 by omega]
  rfl

end Gray
