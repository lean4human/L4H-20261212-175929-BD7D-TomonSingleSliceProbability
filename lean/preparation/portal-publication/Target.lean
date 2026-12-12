import Mathlib

def TomonIsIndependent {n : ℕ} (adj : Fin n → Fin n → Prop) (s : Finset (Fin n)) : Prop :=
  ∀ i ∈ s, ∀ j ∈ s, ¬ adj i j

def TomonPermutationCover {n : ℕ} (π : Fin n → ℕ) (i j : Fin n) : Prop :=
  i < j ∧ π i < π j ∧ ∀ a, i < a → a < j → ¬ (π i < π a ∧ π a < π j)

def TomonPermutationAdjacent {n : ℕ} (π : Fin n → ℕ) (i j : Fin n) : Prop :=
  TomonPermutationCover π i j ∨ TomonPermutationCover π j i

/-- The first class has smaller values. Both classes are ranked in descending order. -/
def TomonNoiseRank {m : ℕ} (label : Fin m → Bool) (i : Fin m) : ℕ :=
  ((Finset.univ : Finset (Fin m)).filter fun a =>
    (label a = false ∧ label i = true) ∨ (label a = label i ∧ i < a)).card

noncomputable def TomonUniformProbability {Ω : Type} [Fintype Ω] (event : Ω → Prop) : ℝ := by
  classical
  exact ((Finset.univ.filter event).card : ℝ) / (Fintype.card Ω : ℝ)

def TomonSingleSliceProbability : Prop :=
  ∀ (m : ℕ) (I : Finset (Fin m)),
    TomonUniformProbability (fun label : Fin m → Bool =>
      TomonIsIndependent (TomonPermutationAdjacent (TomonNoiseRank label)) I) =
      (I.card + 1 : ℝ) * (2 : ℝ) ^ (-(I.card : ℝ))

def wishpool_target_prop : Prop := TomonSingleSliceProbability
