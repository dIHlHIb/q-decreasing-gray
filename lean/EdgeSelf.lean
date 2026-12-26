import CodeInj
namespace Gray

theorem edge_self (n a : Nat) : edge n a a = false := by
  induction n generalizing a <;> simp_all [edge]

end Gray
