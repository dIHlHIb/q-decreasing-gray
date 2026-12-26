import Reduce
namespace Gray

def matchesClock (L x y : Nat) : Bool :=
  (List.range 8).all fun j => pulse L (x-j*(L-1)) == pulse L (y-j*(L-1))

def clockCover (L : Nat) (xs : List Nat) : Bool :=
  (List.range (9*L+8)).all fun x => xs.any (matchesClock L x)

theorem pattern {L : Nat} (h : 4 ≤ L) {xs : List Nat}
    (e : clockCover (smallPeriod L) xs) (x : Nat) :
    ∃ y ∈ xs, Sync L (smallPeriod L) x y 0 7 := by
  let K := smallPeriod L
  have H : ∃ t, t < 9*K+8 ∧ Sync L K x t 0 7 := by
    cases x with
    | zero =>
      refine ⟨0, by omega, ?_⟩
      intro d j _ _
      simp [pulse]
    | succ r =>
      obtain ⟨s,hs,_,_,hr⟩ := reduce L r h
      exact ⟨s+1, by change s+1 < 9*smallPeriod L+8; omega,
        fun d j hd hj => hr d j (by omega) hj⟩
  obtain ⟨t,ht,he⟩ := H
  obtain ⟨y,hy,hm⟩ := List.any_eq_true.mp (List.all_eq_true.mp e t (List.mem_range.mpr ht))
  refine ⟨y,hy,?_⟩
  intro d j hd hj
  rw [he d j hd hj, show d = 0 by omega, Nat.sub_zero, Nat.sub_zero]
  exact eq_of_beq (List.all_eq_true.mp hm j (List.mem_range.mpr (by omega)))

end Gray
