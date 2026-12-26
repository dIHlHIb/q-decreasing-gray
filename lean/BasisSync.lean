import BasisOK
namespace Gray

theorem basis_sync {L K x : Nat} (hl : 9 ≤ L) (hl' : L ≤ 18)
    (hk : 9 ≤ K) (hk' : K ≤ 18) (hx : x ∈ basis L) :
    ∃ y ∈ basis K, Sync L K x y 0 7 := by
  have a : L ∈ List.range' 9 10 := by simp [List.mem_range']; exact ⟨L-9,by omega,by omega⟩
  have b : K ∈ List.range' 9 10 := by simp [List.mem_range']; exact ⟨K-9,by omega,by omega⟩
  have e := List.all_eq_true.mp (List.all_eq_true.mp basisOK L a) K b
  obtain ⟨y,hy,h⟩ := List.any_eq_true.mp (List.all_eq_true.mp e x hx)
  refine ⟨y,hy,?_⟩
  intro d j hd hj
  rw [show d = 0 by omega,Nat.sub_zero,Nat.sub_zero]
  exact eq_of_beq (List.all_eq_true.mp h j (List.mem_range.mpr (by omega)))

end Gray
