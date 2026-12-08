import Mathlib.Analysis.Convex.Function
import Mathlib.Analysis.SpecialFunctions.Pow.Real

open Set

/-- Binary Arimoto coordinate of order α. -/
noncomputable def HircheArimoto.k (α p : ℝ) : ℝ := (p ^ α + (1 - p) ^ α) ^ (1 / α)

/-- The value at the uniform binary distribution. -/
noncomputable def HircheArimoto.delta (α : ℝ) : ℝ := (2 : ℝ) ^ ((1 - α) / α)

/-- The closed range of the coordinate on [0, 1/2]. -/
def HircheArimoto.I (α : ℝ) : Set ℝ :=
  Icc (min 1 (HircheArimoto.delta α)) (max 1 (HircheArimoto.delta α))

/-- The inverse on the binary probability half interval. -/
noncomputable def HircheArimoto.kInv (α : ℝ) : ℝ → ℝ :=
  Function.invFunOn (HircheArimoto.k α) (Icc 0 (1 / 2))

/-- Binary convolution. -/
def HircheArimoto.star (p q : ℝ) : ℝ := p * (1 - q) + (1 - p) * q

/-- Combining in the Arimoto coordinate. -/
noncomputable def HircheArimoto.G (α x y : ℝ) : ℝ :=
  HircheArimoto.k α
    (HircheArimoto.star (HircheArimoto.kInv α x) (HircheArimoto.kInv α y))

/-- Hirche (2020), Conjecture IV.6, with the existential threshold. -/
def wishpool_target_prop : Prop :=
  ∃ αhat : ℝ, 1 < αhat ∧ αhat < (15783 : ℝ) / 10000 ∧
    (∀ α : ℝ, 0 < α → α < 1 → ∀ y ∈ HircheArimoto.I α,
      ConvexOn ℝ (HircheArimoto.I α) (fun x => HircheArimoto.G α x y)) ∧
    (∀ α : ℝ, 1 < α → α ≤ αhat → ∀ y ∈ HircheArimoto.I α,
      ConcaveOn ℝ (HircheArimoto.I α) (fun x => HircheArimoto.G α x y))
