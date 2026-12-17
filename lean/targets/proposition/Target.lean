import Mathlib

def wishpool_target_prop : Prop := by
  classical
  let Plane := EuclideanSpace ℝ (Fin 2)
  let IsConfiguration : ℕ → Finset Plane → Prop := fun n P =>
    let pairs := P.offDiag
    let distances := pairs.image (fun pair => dist pair.1 pair.2)
    let multiplicity := fun (d : ℝ) => (pairs.filter (fun pair => dist pair.1 pair.2 = d)).card / 2
    P.card = n ∧
      (∀ T : Finset Plane, T ⊆ P → T.card = 3 → ¬ Collinear ℝ (T : Set Plane)) ∧
      (∀ T : Finset Plane, T ⊆ P → T.card = 4 →
        ¬ (∃ c : Plane, ∃ r : ℝ, ∀ x ∈ T, dist x c = r)) ∧
      distances.card = n - 1 ∧
      distances.image multiplicity = Finset.Icc 1 (n - 1)
  exact ∃ P : Finset Plane, IsConfiguration 5 P ∧
    (∀ a ∈ P, ∀ b ∈ P, ∀ c ∈ P, a ≠ b → b ≠ c → c ≠ a →
      ¬ (dist a b = dist b c ∧ dist b c = dist c a))
