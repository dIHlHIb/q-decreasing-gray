import Period
namespace Gray

/-- Budget p allows strictly fewer than p ones. In zero mode a zero adds q
to the budget, otherwise it resets the budget to q. -/
inductive Tree where
  | stop
  | cut (mark : Nat)
  | fork (mark : Nat) (left : Tree) (right : Option Tree)

def mark (L r x : Nat) (zero : Bool) : Nat :=
  let test := fun u => pulse L u || (!zero && pulse L (u-(L-1)))
  if test (r+1) == test x then 2 else if test (r+1) == (r%2 == 0) then 3 else 4

/-- At an actual node x = r + 1 - p. Keep x separate to classify large budgets. -/
def tree (L : Nat) : Nat → Nat → Bool → Nat → Nat → Tree
  | _, 0, _, _, _ => .stop
  | 0, r+1, z, _, x => .cut (mark L (r+1) x z)
  | h+1, r+1, z, p, x =>
    .fork (mark L (r+1) x z)
      (tree L h r true ((if z then p else 0) + (L-2))
        ((if z then x else r+2) - (L-1)))
      (if p ≤ 1 then none else some (tree L h r false (p-1) x))

def actual (L r : Nat) (z : Bool) (p : Nat) := tree L 6 r z p (r+1-p)

def smallPeriod (L : Nat) := if L ≤ 18 then L else 18 - L%2

def close (L K : Nat) : Prop := L = K ∨ (9 ≤ L ∧ 9 ≤ K)

end Gray
