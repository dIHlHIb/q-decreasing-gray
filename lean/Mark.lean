import Tree
namespace Gray

theorem mark_eq {L K r s x y h : Nat} (z : Bool) (hp : r % 2 = s % 2)
    (hr : Sync L K (r+1) (s+1) (h+1) (h+1))
    (hx : Sync L K x y 0 (h+1)) : mark L r x z = mark K s y z := by
  have a := hr 0 0 (by omega) (by omega)
  have b := hr 0 1 (by omega) (by omega)
  have c := hx 0 0 (by omega) (by omega)
  have d := hx 0 1 (by omega) (by omega)
  simp only [Nat.zero_mul, Nat.one_mul, Nat.sub_zero] at a b c d
  simp only [mark, a, b, c, d, hp]

end Gray
