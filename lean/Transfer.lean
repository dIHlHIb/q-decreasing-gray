import Mapped
namespace Gray

theorem transfer {L : Nat} {is : List Nat} (hl : 9 ≤ L) (hl' : L ≤ 18)
    (e : mapped L is = true) : Grid L (basis L) (fun top t => passes many 8 top t = true) :=
  fun s hs => follows_sound hl hl' e s (Nat.zero_le s) hs

end Gray
