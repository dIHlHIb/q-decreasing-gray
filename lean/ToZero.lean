import StampOne
namespace Gray

theorem to_zero {n d : Nat} (h : 0 < d) (hn : d ≤ n) (w : Word) (he : w = Z (n-d)) :
    Flip (stamp d 1 w) (Z n) := by
  subst w
  refine ⟨Z (d-1),Z (n-d),true,stamp_one _ _,?_⟩
  change Z n = Z (d-1) ++ Z (n-d+1)
  rw [← Zadd,show d-1+(n-d+1) = n by omega]

end Gray
