import Mathlib

open scoped BigOperators Kronecker ComplexOrder MatrixOrder
open Matrix

/-- The trace of the real spectral power of a Hermitian matrix. -/
noncomputable def UnifiedEntropyTriangle.genPurity {α : Type} [Fintype α] [DecidableEq α]
    (q : ℝ) (σ : Matrix α α ℂ) : ℝ :=
  (cfc (fun t : ℝ => t ^ q) σ).trace.re

/-- Unified entropy for the nonlimiting indices. -/
noncomputable def UnifiedEntropyTriangle.unifiedEntropy {α : Type} [Fintype α] [DecidableEq α]
    (q s : ℝ) (σ : Matrix α α ℂ) : ℝ :=
  (UnifiedEntropyTriangle.genPurity q σ ^ s - 1) / ((1 - q) * s)

noncomputable def UnifiedEntropyTriangle.rankOneProjector {n : Type} [Fintype n]
    (v : n → ℂ) : Matrix n n ℂ :=
  vecMulVec v (star v)

/-- Sum over all outcomes of a projective measurement. -/
noncomputable def UnifiedEntropyTriangle.unreadState {n κ : Type}
    [Fintype n] [Fintype κ] (P : κ → Matrix n n ℂ) (ρ : Matrix n n ℂ) : Matrix n n ℂ :=
  ∑ k, P k * ρ * P k

noncomputable def UnifiedEntropyTriangle.measureA
    {α β : Type} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
    (u : Matrix.unitaryGroup α ℂ) (ρ : Matrix (α × β) (α × β) ℂ) :=
  UnifiedEntropyTriangle.unreadState
    (fun i => UnifiedEntropyTriangle.rankOneProjector (fun a => u a i) ⊗ₖ (1 : Matrix β β ℂ)) ρ

noncomputable def UnifiedEntropyTriangle.measureB
    {α β : Type} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
    (v : Matrix.unitaryGroup β ℂ) (ρ : Matrix (α × β) (α × β) ℂ) :=
  UnifiedEntropyTriangle.unreadState
    (fun j => (1 : Matrix α α ℂ) ⊗ₖ UnifiedEntropyTriangle.rankOneProjector (fun b => v b j)) ρ

noncomputable def UnifiedEntropyTriangle.measureAB
    {α β : Type} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
    (u : Matrix.unitaryGroup α ℂ) (v : Matrix.unitaryGroup β ℂ)
    (ρ : Matrix (α × β) (α × β) ℂ) :=
  ∑ i, UnifiedEntropyTriangle.unreadState (fun j =>
    UnifiedEntropyTriangle.rankOneProjector (fun a => u a i) ⊗ₖ
    UnifiedEntropyTriangle.rankOneProjector (fun b => v b j)) ρ

/-- The entropy change divided by the generalized purity factor of the original state. -/
noncomputable def UnifiedEntropyTriangle.disturbance {α : Type} [Fintype α] [DecidableEq α]
    (q s : ℝ) (σ ρ : Matrix α α ℂ) : ℝ :=
  (UnifiedEntropyTriangle.unifiedEntropy q s σ - UnifiedEntropyTriangle.unifiedEntropy q s ρ) /
    UnifiedEntropyTriangle.genPurity q ρ ^ s

noncomputable def UnifiedEntropyTriangle.correlationA
    {α β : Type} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
    (q s : ℝ) (ρ : Matrix (α × β) (α × β) ℂ) : ℝ :=
  sInf (Set.range fun u : Matrix.unitaryGroup α ℂ =>
    UnifiedEntropyTriangle.disturbance q s (UnifiedEntropyTriangle.measureA u ρ) ρ)

noncomputable def UnifiedEntropyTriangle.correlationB
    {α β : Type} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
    (q s : ℝ) (ρ : Matrix (α × β) (α × β) ℂ) : ℝ :=
  sInf (Set.range fun v : Matrix.unitaryGroup β ℂ =>
    UnifiedEntropyTriangle.disturbance q s (UnifiedEntropyTriangle.measureB v ρ) ρ)

noncomputable def UnifiedEntropyTriangle.correlationAB
    {α β : Type} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
    (q s : ℝ) (ρ : Matrix (α × β) (α × β) ℂ) : ℝ :=
  sInf (Set.range fun uv : Matrix.unitaryGroup α ℂ × Matrix.unitaryGroup β ℂ =>
    UnifiedEntropyTriangle.disturbance q s (UnifiedEntropyTriangle.measureAB uv.1 uv.2 ρ) ρ)

/-- Bosyk et al., arXiv:1604.00329v1, Eq. (38) for every admissible nonlimiting index and state. -/
def wishpool_target_prop : Prop :=
  ∀ q s : ℝ, 0 < q → q ≠ 1 → s ≠ 0 →
    ∀ (α β : Type) [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
      (ρ : Matrix (α × β) (α × β) ℂ),
      ρ.PosSemidef → ρ.trace = 1 →
      UnifiedEntropyTriangle.correlationAB q s ρ ≤
        UnifiedEntropyTriangle.correlationA q s ρ + UnifiedEntropyTriangle.correlationB q s ρ
