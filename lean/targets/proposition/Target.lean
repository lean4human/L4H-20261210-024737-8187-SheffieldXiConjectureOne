import Mathlib.Combinatorics.SimpleGraph.Cayley
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.SetTheory.Cardinal.Finite

/-- Every open neighborhood has r vertices and induces c unordered edges. -/
def sheffieldXiTriangleRegular {V : Type} (G : SimpleGraph V) (r c : ℕ) : Prop :=
  ∀ v : V, Nat.card (G.neighborSet v) = r ∧
    Nat.card (G.induce (G.neighborSet v)).edgeSet = c

/-- Sheffield–Xi Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ r c : ℕ,
    (∃ (V : Type) (_ : Finite V) (_ : Nonempty V) (G : SimpleGraph V),
      sheffieldXiTriangleRegular G r c) →
    ∃ (B : Type) (_ : Finite B) (instB : AddCommGroup B),
      letI : AddCommGroup B := instB
      ∃ S : Set B, 0 ∉ S ∧ (∀ x ∈ S, -x ∈ S) ∧
        sheffieldXiTriangleRegular (SimpleGraph.addCayley S) r c
