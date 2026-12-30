import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace DenseRecursion

theorem completeStep (r k v s : ℝ) (pascal : r*v = (k-r+1)*s) :
    r*(k+1-r)*(v+s) - r*(k-r)*v = (r+1)*(k-r+1)*s := by
  linarith only [pascal]

theorem complement (x y cross d m v : ℝ)
    (hx : 2*x + cross = d*m) (hy : 2*y + cross = d*(v-m)) :
    2*y = 2*x + d*(v-2*m) := by
  linarith only [hx,hy]

theorem kernelIdentity (b u v : ℝ) :
    (u+v)^2*b*(1-b) - (u^2*b*(1-b) + v^2*b*(1-b) + 2*u*v*(1-b)^2)
    = 2*u*v*(1-b)*(2*b-1) := by ring

theorem kernelStrict (b u v : ℝ) (hb : 1/2 < b) (ht : b < 1)
    (hu : 0 < u) (hv : 0 < v) :
    u^2*b*(1-b) + v^2*b*(1-b) + 2*u*v*(1-b)^2 < (u+v)^2*b*(1-b) := by
  have hh : 0 < 2*b-1 := by linarith
  have pos := mul_pos (mul_pos (mul_pos (mul_pos (show (0:ℝ) < 2 by linarith) hu) hv)
    (sub_pos.mpr ht)) hh
  linarith only [pos,kernelIdentity b u v]

theorem ratioTest (x s : ℝ) (hx : 1/2 < x) (hi : x < 1) (hs : 0 < s) :
    s*(1-x) < 2*s*x*(1-x) := by
  have a : 0 < 2*x-1 := by linarith
  linarith only [mul_pos (mul_pos hs a) (sub_pos.mpr hi)]

theorem mixedSaving (j v p q f : ℝ) (hj : 0 ≤ j)
    (reflection : 2*v-1+q ≤ f)
    (concave : j*(p-q) ≤ 2*(j+1)*v) :
    j*(p-1) ≤ (j+2)*v-j*(v-f) := by
  linarith only [mul_le_mul_of_nonneg_left reflection hj,concave]

theorem exteriorFirst (j n w : ℝ) (h : j*(n-w) < n) :
    (j-2)*n + (n-w) < (j-1)*w := by linarith

theorem exteriorSecond (j n w : ℝ) (h : j*(n-w) < n) :
    (j-1)*n+w < (j+1)*w := by linarith

theorem transfers (a t n y r : ℝ) (h : a*(t*n) ≤ r*y)
    (ht : 0 ≤ t) (hn : 0 ≤ n) :
    a*n*(t^2*n) ≤ r*y*t*n := by
  linarith only [mul_le_mul_of_nonneg_right h (mul_nonneg ht hn)]

theorem roundedCost (r w h y f e g : ℝ) :
    f-2*r*(w-r)*h+e+g =
    f+(r+1)*w*(y-h)-((r-1)*w*h-e)-((r+1)*w*y-g)+2*r^2*h := by ring

theorem derivativeBound (j u f v : ℝ)
    (hj : 0 ≤ j) (hu : 0 ≤ u) (hf : f ≤ u) (hv : j-1 ≤ j*v) :
    (j+1)*f-j*u*v ≤ 2*u := by
  have a : 0 ≤ j+1 := by linarith
  linarith only [mul_le_mul_of_nonneg_left hf a, mul_le_mul_of_nonneg_left hv hu]

theorem insertionMargin (j l w b : ℝ) (h : j+1 ≤ l) (hb : b ≤ w) :
    2*(w-b) ≤ 2*l*(w-b)-2*j*(w-b) := by
  linarith only [mul_le_mul_of_nonneg_right h (sub_nonneg.mpr hb)]

theorem linkDegree (k r : ℝ) :
    (r-1)*(k-r+1)+(k-r+1)=r*(k-r)+r := by ring

theorem closeErrors (z h y link before after smallH smallY k r c m : ℝ)
    (hc : c = k-r+1)
    (a : link-2*((r-1)*c)*h+smallH+m*h ≤ before)
    (b : before+smallY+m*y ≤ after) :
    2*c*z+link-2*r*(k-r)*h+smallH+2*c*y+smallY ≤
      2*c*(z-h+y)+after-m*(h+y)+2*r*h := by
  subst c
  linarith only [a,b]

theorem tieMargin (r w n : ℝ) (h : r*n < (r+1)*w) (hr : 0 ≤ r) :
    r*(n-r) < (r+1)*w := by
  linarith only [h, mul_nonneg hr hr]

end DenseRecursion

#print axioms DenseRecursion.completeStep
#print axioms DenseRecursion.complement
#print axioms DenseRecursion.kernelIdentity
#print axioms DenseRecursion.kernelStrict
#print axioms DenseRecursion.ratioTest
#print axioms DenseRecursion.mixedSaving
#print axioms DenseRecursion.exteriorFirst
#print axioms DenseRecursion.exteriorSecond
#print axioms DenseRecursion.transfers
#print axioms DenseRecursion.roundedCost
#print axioms DenseRecursion.derivativeBound
#print axioms DenseRecursion.insertionMargin
#print axioms DenseRecursion.linkDegree
#print axioms DenseRecursion.closeErrors
#print axioms DenseRecursion.tieMargin
