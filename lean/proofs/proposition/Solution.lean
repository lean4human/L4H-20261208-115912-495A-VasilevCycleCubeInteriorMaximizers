-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Combinatorics.Graph.PowerGraphs.CycleCubeIsoperimetry

open D5.S3.Combinatorics.Graph.PowerGraphs

private theorem vasilevCubeEdgeCount_eq {m : ℕ} (U : Finset (Fin (m + 8))) :
    vasilevCycleCubeEdgeCount U = CycleCubeIsoperimetry.edgeCount U := by
  let := CycleCubeIsoperimetry.instCubeAdj (m := m)
  let G := (CycleCubeIsoperimetry.cube m).induce (U : Set (Fin (m + 8)))
  change Nat.card G.edgeSet = G.edgeFinset.card
  rw [Nat.card_eq_fintype_card, SimpleGraph.edgeFinset_card]

theorem wishpool_solution : wishpool_target_prop := by
  intro m
  constructor
  · intro U hU hU'
    rw [vasilevCubeEdgeCount_eq]
    have hLong : (0 < m) ↔ (9 ≤ m + 8) := by omega
    have hEight : (m = 0) ↔ (m + 8 = 8) := by omega
    simpa only [CycleCubeIsoperimetry.IsAntipodalTransversal, hLong, hEight,
      show CycleSquareIsoperimetry.IsInterval U = vasilevCycleCubeInterval U from rfl] using
      CycleCubeIsoperimetry.classification U hU hU'
  · intro k hk hk'
    obtain ⟨U, hCard, hEdges⟩ := CycleCubeIsoperimetry.attains_bound m k hk hk'
    exact ⟨U, hCard, (vasilevCubeEdgeCount_eq U).trans hEdges⟩
