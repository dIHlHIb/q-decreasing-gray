import UpLink
namespace Gray

theorem down_link {n d : Nat} (hd : 1 ≤ d) (hn : d+4 ≤ n) :
    Flip (T n (d+4)) (X n d 1) := by
  apply Flip.symm
  refine ⟨Z (d-1),A (n-d),true,stamp_one _ _,?_⟩
  unfold T Y
  rw [stamp_one,show d+4-1 = d-1+4 by omega,Zadd,List.append_assoc,
    show n-d = n-(d+4)+4 by omega]
  rfl

end Gray
