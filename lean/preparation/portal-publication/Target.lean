import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range
import Mathlib.Data.Set.Defs

/-- A proper numerical set encoded by its complete, nonempty set of positive gaps. -/
structure DelgadoSuerYesilSymmetrization.NumericalSet where
  gaps : Finset ℕ
  proper : gaps.Nonempty
  zero_not_gap : 0 ∉ gaps

open DelgadoSuerYesilSymmetrization

def DelgadoSuerYesilSymmetrization.members (U : NumericalSet) : Set ℕ :=
  {n | n ∉ U.gaps}

noncomputable def DelgadoSuerYesilSymmetrization.frobenius (U : NumericalSet) : ℕ :=
  U.gaps.max' U.proper

def DelgadoSuerYesilSymmetrization.Semigroup (U : NumericalSet) : Prop :=
  ∀ a b : ℕ, a ∈ members U → b ∈ members U → a + b ∈ members U

def DelgadoSuerYesilSymmetrization.PseudoFrobenius (U : NumericalSet) (f : ℕ) : Prop :=
  f ∈ U.gaps ∧ ∀ s : ℕ, 0 < s → s ∈ members U → f + s ∈ members U

def DelgadoSuerYesilSymmetrization.AlmostSymmetric (U : NumericalSet) : Prop := by
  classical
  exact Semigroup U ∧ 2 * U.gaps.card = frobenius U +
    (U.gaps.filter (PseudoFrobenius U)).card

def DelgadoSuerYesilSymmetrization.Symmetric (U : NumericalSet) : Prop :=
  ∀ a : ℕ, a ≤ frobenius U → (a ∈ members U ↔ frobenius U - a ∉ members U)

/-- Keep the Frobenius row and the original rows that are not pseudo-Frobenius. -/
noncomputable def DelgadoSuerYesilSymmetrization.retainedRows (U : NumericalSet) : Finset ℕ := by
  classical
  exact U.gaps.filter (fun r => r = frobenius U ∨ ¬ PseudoFrobenius U r)

/-- Each retained row label shifts by the number of deleted rows below it. -/
noncomputable def DelgadoSuerYesilSymmetrization.deleteRows (U : NumericalSet) (rows : Finset ℕ) : Finset ℕ :=
  rows.image (fun r => r - ((U.gaps \ rows).filter (fun q => q < r)).card)

noncomputable def DelgadoSuerYesilSymmetrization.phi (U : NumericalSet) : Set ℕ :=
  {n | n ∉ deleteRows U (retainedRows U)}

/-- Delgado, Süer and Yeşil, §5, final paragraph. -/
def wishpool_target_prop : Prop :=
  ∀ T : NumericalSet, Symmetric T →
    ∃ S : NumericalSet, AlmostSymmetric S ∧ phi S = members T
