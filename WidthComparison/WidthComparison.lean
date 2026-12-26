import Init
/- Scalar steps after the external parsimonious property. -/
open Std Lean.Grind
namespace WidthComparison
section
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
-- Edge variables ordered 12,13,14,23,24,34.
theorem opposite (a b c d e f : R)
    (h1 : a + b + c = 1) (h2 : a + d + e = 1)
    (h3 : b + d + f = 1) (h4 : c + e + f = 1) :
    a = f ∧ b = e ∧ c = d := by
  grind

theorem cuts (x y z : R) (sum : x+y+z = 1) :
    (1 ≤ 2*(y+z) ∧ 1 ≤ 2*(x+z) ∧ 1 ≤ 2*(x+y)) ↔
    (2*x ≤ 1 ∧ 2*y ≤ 1 ∧ 2*z ≤ 1) := by
  grind

-- Barycentric coordinates at the three half-tours.
theorem mixture (x y z : R) (sum : x+y+z = 1)
    (hx : 2*x ≤ 1) (hy : 2*y ≤ 1) (hz : 2*z ≤ 1) :
    ∃ a b c : R, 0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ a+b+c = 1 ∧
      b+c = 2*x ∧ a+c = 2*y ∧ a+b = 2*z := by
  refine ⟨1-2*x, 1-2*y, 1-2*z, ?_⟩
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem tourCost (a b c x y z p q r : R)
    (h1 : b+c = 2*x) (h2 : a+c = 2*y) (h3 : a+b = 2*z) :
    a*(q+r)+b*(p+r)+c*(p+q) = 2*(x*p+y*q+z*r) := by
  grind
end

-- In the exchangeable average take i+1=j, k=(n-j)!, F=(j-1)!,
-- C = binomial(n,j), total=n!. Assume the binomial identity.
theorem subsetWeight (i k C F total : Nat)
    (h : C * ((i+1)*F) * k = total) :
    (i+1) * (C*F*k) = total := by
  grind

#print axioms opposite
#print axioms cuts
#print axioms mixture
#print axioms tourCost
#print axioms subsetWeight
end WidthComparison
