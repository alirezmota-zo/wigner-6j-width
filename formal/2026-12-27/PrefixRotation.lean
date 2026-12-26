import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.IntegrableOn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Scalar projections of a chain and the effect of rotating one prefix. -/
set_option autoImplicit false
noncomputable section
namespace WidthWalk
open MeasureTheory Finset

variable {Ω : Type*} (z : ℕ → Ω → ℝ)

def partialSum (n : ℕ) (ω : Ω) := ∑ i ∈ range n, z i ω

/-- Running maximum with the origin included. -/
def running : ℕ → Ω → ℝ
  | 0 => fun _ => 0
  | n+1 => fun ω => max (running n ω) (partialSum z (n+1) ω)

def good (n : ℕ) := {ω | 0 ≤ partialSum z (n+1) ω}

structure Rotation (n : ℕ) (τ : Ω → Ω) : Prop where
  step : ∀ i, i < n → ∀ ω, z i (τ ω) = z (i+1) ω
  last : ∀ ω, z n (τ ω) = z 0 ω

variable {z} {n : ℕ} {τ : Ω → Ω}

theorem running_next (z : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) :
    running z (n+1) ω = max (running z n ω) (partialSum z (n+1) ω) := rfl

theorem run_nonneg (z : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) : 0 ≤ running z n ω := by
  induction n with
  | zero => exact le_rfl
  | succ _ ih => exact ih.trans (le_max_left _ _)

theorem Rotation.shift (h : Rotation z n τ) {k : ℕ} (hk : k ≤ n) (ω : Ω) :
    partialSum z (k+1) ω = z 0 ω + partialSum z k (τ ω) := by
  unfold partialSum
  rw [sum_range_succ', add_comm]
  congr 1
  exact sum_congr rfl (fun i hi => (h.step i ((mem_range.mp hi).trans_le hk) ω).symm)

theorem Rotation.total (h : Rotation z n τ) (ω : Ω) :
    partialSum z (n+1) (τ ω) = partialSum z (n+1) ω := by
  rw [h.shift le_rfl ω]
  unfold partialSum
  rw [sum_range_succ, h.last, add_comm]

theorem Rotation.prefix (h : Rotation z n τ) {k : ℕ} (hk : k ≤ n) (ω : Ω) :
    running z (k+1) ω = max 0 (z 0 ω + running z k (τ ω)) := by
  induction k with
  | zero => simp [running, partialSum]
  | succ k ih =>
    rw [running_next, ih (by omega), h.shift hk, running_next z k (τ ω),
      ← max_add_add_left, max_assoc]

theorem Rotation.increment (h : Rotation z n τ) (ω : Ω) :
    running z (n+1) ω - running z n ω =
    (good z n).indicator (z 0) ω +
      ((good z n).indicator (running z n) (τ ω) - (good z n).indicator (running z n) ω) := by
  have ht : τ ω ∈ good z n ↔ ω ∈ good z n := by simp [good,h.total]
  by_cases ha : ω ∈ good z n
  · rw [Set.indicator_of_mem ha, Set.indicator_of_mem (ht.mpr ha), Set.indicator_of_mem ha]
    have hp := h.prefix le_rfl ω
    have hz : 0 ≤ z 0 ω + running z n (τ ω) := by
      have hb : 0 ≤ partialSum z (n+1) ω := ha
      rw [h.shift le_rfl] at hb
      cases n with
      | zero => simpa [partialSum, running] using hb
      | succ j => exact hb.trans (add_le_add_right (le_max_right _ _) _)
    rw [hp,max_eq_right hz]
    ring
  · rw [Set.indicator_of_notMem ha, Set.indicator_of_notMem (mt ht.mp ha),
      Set.indicator_of_notMem ha]
    have hu : partialSum z (n+1) ω ≤ running z n ω :=
      (le_of_not_ge (show ¬0 ≤ partialSum z (n+1) ω from ha)).trans (run_nonneg z n ω)
    rw [running_next, max_eq_left hu]; ring

#print axioms running_next
#print axioms run_nonneg
#print axioms Rotation.shift
#print axioms Rotation.total
#print axioms Rotation.prefix
#print axioms Rotation.increment
end WidthWalk
