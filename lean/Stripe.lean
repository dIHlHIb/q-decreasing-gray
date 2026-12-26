import Horizontal
namespace Gray

def stripe (d m : Nat) (H : Lang) : Region :=
  fun r j w => r = d ∧ 1 ≤ j ∧ j ≤ m ∧ H w

theorem stripe_walk {n d m : Nat} (hd : d ≤ n) (hm : 0 < m) (he : 2*m < d)
    {H x y} (a : Span (fun w => Starts (n-d) w ∧ H w) x y) :
    Walk n (stripe d m H) (stamp d 1 x)
      (if m%2 = 1 then stamp d m y else stamp d m x) := by
  exact snake hm (fun i => stripe d i H) (fun i => tile d i H)
    (fun i => stamp d i x) (fun i => stamp d i y)
    (fun i hi h => tile_walk hd hi (by omega) a)
    (fun i _ h => ⟨horizontal (by omega) _,horizontal (by omega) _⟩)
    (by intro r j w _; unfold tile stripe; by_cases e : H w <;> simp [e] <;> omega)
    (by intro i _ _ r j w _; unfold tile stripe; by_cases e : H w <;> simp [e] <;> omega)

end Gray
