import Mathlib

-- The group image is adapted from Lean4Human 77E2 (Apache-2.0), revision
-- d688dfa34f288ed8920eb6c42b6df70028438752. The finite sums are new.
def wishpool_target_prop : Prop :=
  let eligible := fun (n : ℕ) (b : Fin n → Fin n → Fin n) =>
    (∀ i j k, b (b i j) k = b i (b j k)) ∧
      (∀ i, Function.Bijective (b i)) ∧
      (∀ j, Function.Bijective (fun i => b i j))
  let score := fun (n : ℕ) (b : Fin n → Fin n → Fin n) =>
    Nat.card {g : Fin n → Option (Fin n) //
      (∃ i a, g i = some a) ∧
      (∀ i, g i ≠ none ↔ ∃ j, g j = some i) ∧
      (∀ i j a c, g i = some a → g j = some c →
        g (b i j) = some (b a c))}
  let moment := fun (x : ℝ) (N : ℕ) =>
    ∑ i ∈ Finset.range N,
      let n := i + 1
      let weight : ℝ := 1 / ((2 : ℝ) ^ n * (n : ℝ) ^ (n * n))
      ∑ᶠ b : {b : Fin n → Fin n → Fin n // eligible n b},
        let u := (x - (score n b.val : ℝ) / (n : ℝ)) ^ 2
        weight * u / (1 + u) ^ N
  let roots := fun (x : ℝ) (N : ℕ) =>
    Real.rpow (moment x (N + 1)) (((N + 1 : ℕ) : ℝ)⁻¹)
  let image : Set (Set.Ici (1 : ℝ)) :=
    {y | ∃ (G : Type) (groupG : Group G),
      letI : Group G := groupG
      Finite G ∧
        (∑ᶠ H : Subgroup G, (Nat.card (MulAut H) : ℝ)) / (Nat.card G : ℝ) = y.val}
  ∀ x : Set.Ici (1 : ℝ),
    let d := sInf {r : ℝ | ∃ y ∈ image, 0 < r ∧ r = |y.val - x.val|}
    Filter.Tendsto (roots x.val) Filter.atTop (nhds (1 / (1 + d ^ 2))) ∧
      (Filter.Tendsto (roots x.val) Filter.atTop (nhds (1 : ℝ)) ↔
        ∀ ε : ℝ, 0 < ε →
          ∃ y ∈ image, 0 < |y.val - x.val| ∧ |y.val - x.val| < ε)
