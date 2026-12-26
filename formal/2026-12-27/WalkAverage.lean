import PrefixRotation

/-! Averaging the rotation identity for integrable steps. -/
set_option autoImplicit false
noncomputable section
namespace WidthWalk
open MeasureTheory Finset

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {z : ℕ → Ω → ℝ}
variable {τ : Ω → Ω} {n : ℕ}

theorem int_rotate {f : Ω → ℝ} (h : MeasurePreserving τ μ μ) (hf : Integrable f μ) :
    ∫ ω, f (τ ω) ∂μ = ∫ ω, f ω ∂μ := by
  have hu : Integrable f (Measure.map τ μ) := by rwa [h.map_eq]
  rw [← integral_map h.measurable.aemeasurable hu.aestronglyMeasurable,h.map_eq]

theorem run_int (hi : ∀ i < n, Integrable (z i) μ) : Integrable (running z n) μ := by
  induction n with
  | zero => simp [running]
  | succ k ih =>
    exact (ih (fun i h => hi i (by omega))).sup
      (integrable_finsetSum (range (k+1)) fun i h => hi i (mem_range.mp h))

theorem Rotation.indicator_int (h : Rotation z n τ) (ht : MeasurePreserving τ μ μ)
    (hme : MeasurableSet (good z n)) (hi : ∀ i ≤ n, Integrable (z i) μ)
    {i : ℕ} (hh : i ≤ n) :
    ∫ ω, (good z n).indicator (z i) ω ∂μ = ∫ ω, (good z n).indicator (z 0) ω ∂μ := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [← ih (by omega), ← int_rotate ht ((hi i (by omega)).indicator hme)]
    apply integral_congr_ae
    filter_upwards with ω
    have he : τ ω ∈ good z n ↔ ω ∈ good z n := by simp [good, h.total]
    by_cases ha : ω ∈ good z n
    · rw [Set.indicator_of_mem ha, Set.indicator_of_mem (he.mpr ha), h.step i (by omega)]
    · rw [Set.indicator_of_notMem ha, Set.indicator_of_notMem (mt he.mp ha)]

theorem Rotation.positive (h : Rotation z n τ) (ht : MeasurePreserving τ μ μ)
    (hme : MeasurableSet (good z n)) (hi : ∀ i ≤ n, Integrable (z i) μ) :
    (∫ ω, max 0 (partialSum z (n+1) ω) ∂μ) =
    ((n:ℝ)+1) * ∫ ω, (good z n).indicator (z 0) ω ∂μ := by
  have he (ω : Ω) : max 0 (partialSum z (n+1) ω) =
      ∑ i ∈ range (n+1), (good z n).indicator (z i) ω := by
    by_cases ha : ω ∈ good z n
    · simp only [Set.indicator_of_mem ha, max_eq_right (show 0 ≤ partialSum z (n+1) ω from ha)]
      rfl
    · simp [Set.indicator_of_notMem ha,
        max_eq_left (le_of_not_ge (show ¬0 ≤ partialSum z (n+1) ω from ha))]
  simp_rw [he]
  rw [integral_finsetSum _ (fun i hi' => (hi i (Nat.le_of_lt_succ (mem_range.mp hi'))).indicator hme)]
  trans ∑ _i ∈ range (n+1), ∫ ω, (good z n).indicator (z 0) ω ∂μ
  · exact sum_congr rfl fun i hi' => h.indicator_int ht hme hi (Nat.le_of_lt_succ (mem_range.mp hi'))
  · simp

theorem Rotation.average (h : Rotation z n τ) (ht : MeasurePreserving τ μ μ)
    (hme : MeasurableSet (good z n)) (hi : ∀ i ≤ n, Integrable (z i) μ) :
    (∫ ω, running z (n+1) ω ∂μ) = (∫ ω, running z n ω ∂μ) +
      (∫ ω, max 0 (partialSum z (n+1) ω) ∂μ) / ((n:ℝ)+1) := by
  have hm := run_int (n := n) (fun i h' => hi i h'.le)
  have hu := run_int (n := n+1) (fun i h' => hi i (Nat.le_of_lt_succ h'))
  have hg := hm.indicator hme
  have hv : Integrable ((good z n).indicator (running z n)) (Measure.map τ μ) := by
    rwa [ht.map_eq]
  have hw : Integrable (fun ω => (good z n).indicator (running z n) (τ ω)) μ :=
    hv.comp_measurable ht.measurable
  have hd : Integrable (fun ω => (good z n).indicator (running z n) (τ ω) -
      (good z n).indicator (running z n) ω) μ := hw.sub hg
  have he := congrArg (fun f : Ω → ℝ => ∫ ω, f ω ∂μ) (funext h.increment)
  rw [integral_sub hu hm, integral_add ((hi 0 (Nat.zero_le _)).indicator hme)
    hd, integral_sub hw hg,
    int_rotate ht hg] at he
  rw [h.positive ht hme hi, mul_div_cancel_left₀ _ (by positivity : (n:ℝ)+1 ≠ 0)]
  linarith

/-- Every prefix admits a measure-preserving left rotation. -/
def CyclicPrefixes (μ : Measure Ω) (z : ℕ → Ω → ℝ) (N : ℕ) : Prop :=
  ∀ k < N, ∃ τ : Ω → Ω, MeasurePreserving τ μ μ ∧ Rotation z k τ

theorem spitzer_average (hm : ∀ i < n, Measurable (z i)) (hi : ∀ i < n, Integrable (z i) μ)
    (hc : CyclicPrefixes μ z n) :
    (∫ ω, running z n ω ∂μ) =
      ∑ k ∈ range n, (∫ ω, max 0 (partialSum z (k+1) ω) ∂μ) / ((k:ℝ)+1) := by
  induction n with
  | zero => simp [running]
  | succ n ih =>
    obtain ⟨τ,ht,h⟩ := hc n (by omega)
    have hs : MeasurableSet (good z n) :=
      measurableSet_le measurable_const
        (Finset.measurable_fun_sum _ (fun i h' => hm i (mem_range.mp h')))
    rw [h.average ht hs (fun i h' => hi i (by omega)),
      ih (fun i h' => hm i (by omega)) (fun i h' => hi i (by omega))
        (fun i h' => hc i (by omega)), sum_range_succ]

/-- A scaled version for the support function in a random direction. -/
theorem mean_width (hm : ∀ i < n, Measurable (z i)) (hi : ∀ i < n, Integrable (z i) μ)
    (hc : CyclicPrefixes μ z n) (a : ℝ) (length : ℕ → ℝ)
    (hproj : ∀ k < n, a * (∫ ω, max 0 (partialSum z (k+1) ω) ∂μ) = length (k+1)) :
    a * (∫ ω, running z n ω ∂μ) = ∑ k ∈ range n, length (k+1) / ((k:ℝ)+1) := by
  rw [spitzer_average hm hi hc, mul_sum]
  exact sum_congr rfl fun k h => by rw [← hproj k (mem_range.mp h), mul_div_assoc]

#print axioms int_rotate
#print axioms run_int
#print axioms Rotation.indicator_int
#print axioms Rotation.positive
#print axioms Rotation.average
#print axioms spitzer_average
#print axioms mean_width
end WidthWalk
