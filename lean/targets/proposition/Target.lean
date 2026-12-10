import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex
import Mathlib.Data.List.GetD
import Mathlib.LinearAlgebra.Vandermonde

open Finset MvPolynomial
open scoped BigOperators

private noncomputable def kravitzColoringExponent {V : Type} [Fintype V] {m : ℕ}
    (G : SimpleGraph V) (c : G.Coloring (Fin m)) : Fin m →₀ ℕ :=
  open Classical in
  Finsupp.equivFunOnFinite.symm fun i => (univ.filter fun v : V => c v = i).card

/-- Specializing to the first `m` variables retains the proper colorings in those colors. -/
noncomputable def kravitzChromaticPolynomial {V : Type} [Fintype V]
    (G : SimpleGraph V) (m : ℕ) : MvPolynomial (Fin m) ℤ :=
  ∑ c : G.Coloring (Fin m), monomial (kravitzColoringExponent G c) 1

/-- The descending Vandermonde turns each Schur polynomial into its alternant. -/
noncomputable def kravitzSchurCoefficient {m : ℕ}
    (p : MvPolynomial (Fin m) ℤ) (parts : Fin m → ℕ) : ℤ :=
  let staircase (i : Fin m) := m - 1 - i.val
  let vandermonde :=
    (Matrix.of fun i j => (X j : MvPolynomial (Fin m) ℤ) ^ staircase i).det
  (vandermonde * p).coeff (Finsupp.equivFunOnFinite.symm (fun i => parts i + staircase i))

/-- Each nonhook partition has a graph with a negative chromatic Schur coefficient. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (partition : Nat.Partition n),
    2 ≤ (partition.parts.sort (· ≥ ·)).getD 1 0 →
      ∃ (m : ℕ) (parts : Fin m → ℕ),
        List.ofFn parts = partition.parts.sort (· ≥ ·) ∧
          ∃ (V : Type) (vertices : Fintype V) (G : SimpleGraph V),
            @Fintype.card V vertices = n ∧
              kravitzSchurCoefficient (@kravitzChromaticPolynomial V vertices G m) parts < 0
