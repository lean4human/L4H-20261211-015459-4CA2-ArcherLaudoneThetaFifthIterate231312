import Mathlib

def wishpool_target_prop : Prop :=
  let image (p : List ℕ) (x : ℕ) : ℕ :=
    p.getD (x - 1) 0
  let cycleFrom (p : List ℕ) (m : ℕ) : List ℕ :=
    m :: ((List.range p.length).map fun i => (image p)^[i + 1] m).takeWhile (· ≠ m)
  let theta (p : List ℕ) : List ℕ :=
    ((List.range' 1 p.length).filter fun m =>
      decide (∀ y ∈ cycleFrom p m, y ≤ m)).flatMap (cycleFrom p)
  let contains (σ p : List ℕ) : Prop :=
    ∃ x : ℕ → ℕ,
      (∀ i, 1 ≤ i → i < σ.length → x i < x (i + 1)) ∧
      (∀ i, 1 ≤ i → i ≤ σ.length → x i ∈ p) ∧
      (σ.map x).Sublist p
  let fixedAvoiders (n : ℕ) (σ : List ℕ) : Set (List ℕ) :=
    {p | p.Perm (List.range' 1 n) ∧
      ¬ contains σ p ∧ (theta^[5]) p = p}
  let series (σ : List ℕ) : PowerSeries ℤ :=
    PowerSeries.mk fun n => ((fixedAvoiders n σ).ncard : ℤ)
  ∀ σ ∈ ({[2, 3, 1], [3, 1, 2]} : Set (List ℕ)),
    series σ * (1 - PowerSeries.X - PowerSeries.X ^ 2) = 1
