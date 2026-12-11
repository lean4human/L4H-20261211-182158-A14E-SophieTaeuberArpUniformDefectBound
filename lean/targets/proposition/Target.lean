import Mathlib

def wishpool_target_prop : Prop :=
  let triangle : (ℤ × ℤ × Bool) → Set (ℝ × ℝ) := fun cell =>
    let x : ℝ := (cell.1 : ℝ)
    let y : ℝ := (cell.2.1 : ℝ)
    {p | x ≤ p.1 ∧ p.1 ≤ x + 1 ∧ y ≤ p.2 ∧ p.2 ≤ y + 1 ∧
      (if cell.2.2 = true then x + y + 1 ≤ p.1 + p.2 else p.1 + p.2 ≤ x + y + 1)}
  let region : Finset (ℤ × ℤ × Bool) → Set (ℝ × ℝ) := fun cells =>
    {p | ∃ cell ∈ cells, p ∈ triangle cell}
  let hexagon : ℕ → Set (ℝ × ℝ) := fun n =>
    {p | |p.1| ≤ (n : ℝ) ∧ |p.2| ≤ (n : ℝ) ∧ |p.1 + p.2| ≤ (n : ℝ)}
  let squaredDistance : (ℝ × ℝ) → (ℝ × ℝ) → ℝ := fun p q =>
    let dx := p.1 - q.1
    let dy := p.2 - q.2
    dx ^ 2 + dx * dy + dy ^ 2
  let congruent : Set (ℝ × ℝ) → Set (ℝ × ℝ) → Prop := fun a b =>
    ∃ f : (ℝ × ℝ) ≃ (ℝ × ℝ),
      (∀ p q : ℝ × ℝ, squaredDistance (f p) (f q) = squaredDistance p q) ∧
        Set.image (fun p => f p) a = b
  ∃ C : ℕ, ∀ n : ℕ, 1 ≤ n →
    ∃ (r : ℕ) (pieces : Fin r → Finset (ℤ × ℤ × Bool)),
      2 ≤ r ∧
      (∀ i : Fin r, (pieces i).Nonempty ∧ Convex ℝ (region (pieces i))) ∧
      (∀ i j : Fin r, i ≠ j → Disjoint (pieces i) (pieces j)) ∧
      (⋃ i : Fin r, region (pieces i)) = hexagon n ∧
      (∀ i j : Fin r, i ≠ j →
        ¬ congruent (region (pieces i)) (region (pieces j))) ∧
      (∀ i j : Fin r, (pieces i).card ≤ (pieces j).card + C)
