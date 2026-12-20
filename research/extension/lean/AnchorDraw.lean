import AnchorSquare

/-! Independent signed rounding at two or three cuts in source probability.
The same draw is used on both sides of a shared cut. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

def coord (i : ℤ) : ℝ := i / 8192

structure Draw where
    tick : Bool → ℤ
    mix : Center.Mix Bool

namespace Draw

variable (x y z : Draw)

def pos (i : Bool) := coord (x.tick i)

def avg (f : ℤ → ℝ) := x.mix.avg fun i => f (x.tick i)
def two (f : ℤ → ℤ → ℝ) := x.avg fun i => y.avg (f i)
def three (f : ℤ → ℤ → ℤ → ℝ) := x.avg fun i => y.two z (f i)

theorem mono {f g : ℤ → ℝ} (h : ∀ i, f (x.tick i) ≤ g (x.tick i)) :
        x.avg f ≤ x.avg g := x.mix.mono h

theorem mono₂ {f g : ℤ → ℤ → ℝ} (h : ∀ i j, f (x.tick i) (y.tick j) ≤
        g (x.tick i) (y.tick j)) : x.two y f ≤ x.two y g :=
    x.mono fun i => y.mono (h i)

theorem mono₃ {f g : ℤ → ℤ → ℤ → ℝ} (h : ∀ i j k,
        f (x.tick i) (y.tick j) (z.tick k) ≤ g (x.tick i) (y.tick j) (z.tick k)) :
        x.three y z f ≤ x.three y z g := x.mono fun i => y.mono₂ z (h i)

theorem const (c : ℝ) : x.avg (fun _ => c) = c := x.mix.const c

theorem add (f g : ℤ → ℝ) :
        x.avg (fun i => f i + g i) = x.avg f + x.avg g := x.mix.add _ _

theorem sub (f g : ℤ → ℝ) :
        x.avg (fun i => f i - g i) = x.avg f - x.avg g := x.mix.sub _ _

theorem mul (f : ℤ → ℝ) (c : ℝ) : x.avg (fun i => f i * c) = x.avg f * c := by
    simp only [avg,Center.Mix.avg,mul_assoc,Finset.sum_mul]

theorem add₂ (f g : ℤ → ℤ → ℝ) :
        x.two y (fun i j => f i j + g i j) = x.two y f + x.two y g := by
    simp only [two,add]

theorem sub₂ (f g : ℤ → ℤ → ℝ) :
        x.two y (fun i j => f i j - g i j) = x.two y f - x.two y g := by
    simp only [two,sub]

theorem mul₂ (f : ℤ → ℤ → ℝ) (c : ℝ) :
        x.two y (fun i j => f i j * c) = x.two y f * c := by
    simp only [two,mul]

theorem add₃ (f g : ℤ → ℤ → ℤ → ℝ) :
        x.three y z (fun i j k => f i j k + g i j k) = x.three y z f + x.three y z g := by
    simp only [three,add₂,add]

theorem sub₃ (f g : ℤ → ℤ → ℤ → ℝ) :
        x.three y z (fun i j k => f i j k - g i j k) = x.three y z f - x.three y z g := by
    simp only [three,sub₂,sub]

theorem front (f : ℤ → ℤ → ℝ) :
        x.three y z (fun i j _ => f i j) = x.two y f := by simp only [three,two,const]

theorem back (f : ℤ → ℤ → ℝ) :
        x.three y z (fun _ i j => f i j) = y.two z f := x.const _

theorem below (f : ℤ → ℝ) : ∃ i, f (x.tick i) ≤ x.avg f := by
    obtain ⟨i,_,h⟩ := Finset.exists_min_image Finset.univ (fun i => f (x.tick i))
        Finset.univ_nonempty
    refine ⟨i,?_⟩
    calc
        f (x.tick i) = x.avg (fun _ => f (x.tick i)) := (x.const _).symm
        _ ≤ _ := x.mono fun j => h j (Finset.mem_univ _)

theorem corner (f : ℤ → ℤ → ℝ) : ∃ i j, f (x.tick i) (y.tick j) ≤ x.two y f := by
    obtain ⟨i,h⟩ := x.below fun i => y.avg (f i)
    obtain ⟨j,k⟩ := y.below (f (x.tick i))
    exact ⟨i,j,k.trans h⟩

theorem exchange (f : ℤ → ℝ → ℝ) (h : ∀ i, Integrable (f (x.tick i)) uniform) :
        Integrable (fun t => x.avg fun i => f i t) uniform ∧
        (∫ t, (x.avg fun i => f i t) ∂uniform) = x.avg fun i => ∫ t, f i t ∂uniform := by
    have k (i : Bool) (_ : i ∈ Finset.univ) := (h i).const_mul (x.mix.w i)
    unfold avg Center.Mix.avg
    exact ⟨integrable_finset_sum _ k,by rw [integral_finset_sum _ k]; simp [integral_const_mul]⟩

theorem exchange₂ (f : ℤ → ℤ → ℝ → ℝ)
        (h : ∀ i j, Integrable (f (x.tick i) (y.tick j)) uniform) :
        Integrable (fun t => x.two y fun i j => f i j t) uniform ∧
        (∫ t, (x.two y fun i j => f i j t) ∂uniform) =
            x.two y fun i j => ∫ t, f i j t ∂uniform := by
    have k := x.exchange (fun i t => y.avg fun j => f i j t)
        fun i => (y.exchange _ (h i)).1
    refine ⟨k.1,k.2.trans ?_⟩
    exact le_antisymm (x.mono fun i => (y.exchange _ (h i)).2.le)
        (x.mono fun i => (y.exchange _ (h i)).2.ge)

def Centers (a : ℝ) := x.avg (fun i => F (coord i)) = F a
def Ordered := ∀ i j, x.pos i < y.pos j
def weight (i j : ℤ) := mass (coord i) (coord j)

theorem barycenter {a b : ℝ} (h : x.Centers a) (k : y.Centers b)
        (o : a < b) (r : x.Ordered y) :
        x.two y weight = mass a b := by
    have t : x.two y weight = x.two y (fun i j => F (coord j) - F (coord i)) :=
        le_antisymm (x.mono₂ y fun i j => (mass_eq (r i j).le).le)
            (x.mono₂ y fun i j => (mass_eq (r i j).le).ge)
    unfold Centers at h k
    rw [t,sub₂,mass_eq o.le]
    simp only [two,const,h,k]

end Draw

end Shape

end

end Witsenhausen.Anchor
