/-! Basic lemmas for the Law Steward package, proved by structural recursion so that the census theorems
depend on no axioms at all. -/

namespace LawSteward

/-- The length of an appended word list, proved without `propext` (core's `List.length_append` uses it). -/
theorem len_append : ∀ (a b : List String), (a ++ b).length = a.length + b.length
  | [], b => (Nat.zero_add b.length).symm
  | _ :: a, b => by
    show (a ++ b).length + 1 = (a.length + 1) + b.length
    rw [len_append a b, Nat.add_right_comm]

end LawSteward
