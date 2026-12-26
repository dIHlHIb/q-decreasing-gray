import DecOnes
namespace Gray

def lead (c : Bool) : Word → Nat
  | [] => 0
  | b::w => if b == c then lead c w + 1 else 0

theorem lead_rep (c : Bool) (a : Nat) (w : Word) (h : lead c w = 0) :
    lead c (List.replicate a c ++ w) = a := by
  induction a <;> simp_all [List.replicate_succ,lead]

end Gray
