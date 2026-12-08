import Mathlib.Combinatorics.SimpleGraph.CycleGraph
import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.SetTheory.Cardinal.Finite

/-- The third power of the cycle on the residues modulo n. -/
noncomputable def vasilevCycleCube (n : ℕ) : SimpleGraph (Fin n) where
  Adj x y := x ≠ y ∧ (SimpleGraph.cycleGraph n).edist x y ≤ 3
  symm.symm x y h := ⟨h.1.symm, by simpa only [(SimpleGraph.cycleGraph n).edist_comm] using h.2⟩
  loopless.irrefl x h := h.1 rfl

/-- The cardinality of the undirected edge set induced by U. -/
noncomputable def vasilevCycleCubeEdgeCount {n : ℕ} (U : Finset (Fin n)) : ℕ :=
  Nat.card (((vasilevCycleCube n).induce (U : Set (Fin n))).edgeSet)

/-- A translate of the first U.card residues modulo n. -/
def vasilevCycleCubeInterval {n : ℕ} (U : Finset (Fin n)) : Prop :=
  ∃ a : Fin n, ∀ i : Fin n, a + i ∈ U ↔ i.val < U.card

/-- The interior range of the cube case of Vasilev's classification question.
The length n is parameterized as m + 8. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ,
    (∀ U : Finset (Fin (m + 8)), 4 ≤ U.card → U.card ≤ m + 8 - 4 →
      vasilevCycleCubeEdgeCount U ≤ 3 * U.card - 6 ∧
        (vasilevCycleCubeEdgeCount U = 3 * U.card - 6 ↔
          (9 ≤ m + 8 ∧ vasilevCycleCubeInterval U) ∨
          (m + 8 = 8 ∧ ∀ x : Fin (m + 8), x ∈ U ↔ x + 4 ∉ U))) ∧
    (∀ k : ℕ, 4 ≤ k → k ≤ m + 8 - 4 →
      ∃ U : Finset (Fin (m + 8)), U.card = k ∧
        vasilevCycleCubeEdgeCount U = 3 * k - 6)
