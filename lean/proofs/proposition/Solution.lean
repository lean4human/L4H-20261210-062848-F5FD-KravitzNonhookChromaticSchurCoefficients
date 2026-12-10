-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Graph.Chromatic.KravitzNonhook.Result

open D5.S3.Combinatorics.Graph.Chromatic

theorem wishpool_solution : wishpool_target_prop := by
  intro n partition nonhook
  obtain ⟨k, parts, _, _, shore, parts_eq, _, _, _, _, card_eq, _, _, stable⟩ :=
    KravitzNonhook.result partition nonhook
  let G := SimpleGraph.completeMultipartiteGraph (fun i => Fin (shore i))
  refine ⟨k + 2, parts, parts_eq, (Σ i, Fin (shore i)), inferInstance, G, card_eq, ?_⟩
  obtain ⟨_, _, _, _, _, negative⟩ := stable 0
  change KravitzNonhook.schurCoefficient (KravitzNonhook.chromatic G (k + 2)) parts < 0
  exact negative
