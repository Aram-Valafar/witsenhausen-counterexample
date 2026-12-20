import Discharge.ShapeCert.Charts.Crossing
import Discharge.ShapeCert.Charts.Corners
import Discharge.ShapeCert.Income.Pay
import Discharge.ShapeCert.Trials.ShapeBound

/-!
# From polygon tests to the shape ledger

Each scaled integer trace is used in both orientations. Lower estimates
are transported from a computed mass interval to the exact band mass.
Only the grade forced by a contact needs to be paid at the outer end.
-/

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Charts

open Shape Transform.Fixed.Debit Set

noncomputable section

set_option maxHeartbeats 1200000

private def real68 (x : ℤ) : ℝ := (x : ℝ) / 2^68

private theorem cover_segment {l r : Transform.Fixed.Debit.Point} {P : Set Vertex}
        (meml : l.vertex ∈ P) (memr : r.vertex ∈ P)
        {lo : ℤ} (a : l.mass ≤ lo) (b : lo ≤ r.mass) (s : l.mass < r.mass) :
        Vertex.Covers P ⟨real68 lo,real68 (interpolate l r lo)⟩ := by
    apply Vertex.segment meml memr
    · exact (div_lt_div_iff_of_pos_right (by positivity : (0:ℝ) < 2^68)).mpr
          (Int.cast_lt.mpr s)
    · exact ⟨div_le_div_of_nonneg_right (Int.cast_le.mpr a) (by positivity),
          div_le_div_of_nonneg_right (Int.cast_le.mpr b) (by positivity)⟩
    have w : (r.mass-l.mass) * interpolate l r lo ≤
            (r.mass-lo)*l.debt + (lo-l.mass)*r.debt := by
        rw [mul_comm]
        exact Int.ediv_mul_le _ (sub_pos.mpr s).ne'
    have e := (Int.cast_le (R := ℝ)).mpr w
    push_cast at e
    change (real68 r.mass-real68 l.mass) * real68 (interpolate l r lo) ≤
        (real68 r.mass-real68 lo) * real68 l.debt + (real68 lo-real68 l.mass) * real68 r.debt
    unfold real68
    linarith only [e]

private theorem cover_interval {P : Set Vertex} {lo hi c : ℤ} {m : ℝ}
        (cov : Vertex.Covers P ⟨real68 lo,real68 c⟩)
        (h : real68 lo ≤ m ∧ m ≤ real68 hi) :
        Vertex.Covers P ⟨m,real68 (c-(hi-lo))⟩ := by
    intro u hu
    obtain ⟨x,hx,hp⟩ := cov u hu
    refine ⟨x,hx,?_⟩
    have t := mul_le_mul_of_nonneg_right hu (sub_nonneg.mpr h.1)
    simp only [real68,Int.cast_sub] at t h hp ⊢
    linarith only [hp,t,h.1,h.2]

theorem cover {h g : Grade} {lo hi z : ℤ} {m : ℝ} {s : Trace}
        (ok : bound h lo hi s = some z) (fits : real68 lo ≤ m ∧ m ≤ real68 hi)
        (le : ratio h ≤ ratio g) : Vertex.Covers (vertices s g) ⟨m,real68 z⟩ := by
    induction s with
    | nil => simp [bound] at ok
    | cons l tail ih =>
        cases tail with
        | nil => simp [bound] at ok
        | cons r rest =>
            rw [bound] at ok
            split at ok
            · rename_i b
              split at ok
              · rename_i e
                obtain ⟨a,s,u,v⟩ := e
                cases Option.some.inj ok
                exact cover_interval (cover_segment (l := l.point) (r := r.point)
                    (P := vertices (l :: r :: rest) g)
                    ⟨l,by simp,u.trans le,rfl⟩ ⟨r,by simp,v.trans le,rfl⟩ a b s) fits
              contradiction
            intro t ht
            obtain ⟨x,⟨p,hp,ax,e⟩,f⟩ := ih ok t ht
            exact ⟨x,⟨p,List.mem_cons_of_mem _ hp,ax,e⟩,f⟩

private theorem tail_nonneg (x : ℝ) : 0 ≤ 1 - F x := by
    rw [Cal.F_tail, sub_sub_cancel]
    exact MeasureTheory.measureReal_nonneg

private theorem test_tail {z : Gate} {n f : ℕ} (e : z.test n f = true)
        (p : 0 < z.bar n) :
        (f : ℝ) * (1 - F (coord z.y)) < 1 - F (coord (z.bar n)) := by
    simp only [Gate.test, Bool.or_eq_true, Bool.and_eq_true, Nat.beq_eq,
        Nat.ble_eq, Nat.blt_eq] at e
    obtain ⟨⟨y,x⟩,v⟩ := e.resolve_left p.ne'
    have a := (Gauss.atTick_ok (z.bar n) (by simpa using x)).2.2
    have b := (Gauss.atTick_ok z.y (by simpa using y)).2.1
    have q : (Gauss.atTick z.y).pl ≤ Gauss.unit := by
        have h : ((Gauss.atTick z.y).pl:ℝ) ≤ Gauss.unit :=
            b.trans (mul_le_of_le_one_left (Nat.cast_nonneg _) (sub_nonneg.mp (tail_nonneg _)))
        exact_mod_cast h
    have h := (Nat.cast_lt (α := ℝ)).mpr v
    rw [Nat.cast_add,Nat.cast_mul,Nat.cast_sub q] at h
    apply lt_of_mul_lt_mul_right _ (by positivity : 0 ≤ (Gauss.unit:ℝ))
    linarith only [a,h,mul_le_mul_of_nonneg_left b (Nat.cast_nonneg f : (0:ℝ) ≤ f)]

private theorem forced {z : Gate} {n f : ℕ} {x y : ℤ} {a b : ℝ} {h : Grade}
        (ax : a ≤ coord x) (by' : coord y ≤ b)
        (bound : 1 - F a ≤ (h.ratio + 1) * (1 - F b))
        (e : z.test n f = true) (ex : z.excludes x n = true) (ey : (z.y : ℤ) ≤ y) :
        (f : ℝ) < h.ratio + 1 := by
    rw [Gate.excludes,decide_eq_true_eq] at ex
    have mono : Monotone coord := fun _ _ p =>
        div_le_div_of_nonneg_right (Int.cast_le.mpr p) (by norm_num : (0:ℝ) ≤ 8192)
    by_contra! hle
    have u := F_strict.monotone (ax.trans (mono ex.2))
    have v := F_strict.monotone ((mono ey).trans by')
    exact (test_tail e ex.1).not_ge <| calc
        1 - F (coord ↑(z.bar n)) ≤ 1 - F a := sub_le_sub_left u _
        _ ≤ (h.ratio + 1) * (1 - F b) := bound
        _ ≤ f * (1 - F b) := mul_le_mul_of_nonneg_right hle (tail_nonneg _)
        _ ≤ f * (1 - F (coord z.y)) :=
            mul_le_mul_of_nonneg_left (sub_le_sub_left v _) (Nat.cast_nonneg _)

private theorem small_le (h : Grade) : ratio .small ≤ ratio h := by
    cases h <;> decide

theorem minimum_le {z : Gate} {x y : ℤ} {a b : ℝ} {h : Grade} (ok : z.guarded = true)
        (ax : a ≤ coord x) (by' : coord y ≤ b)
        (bnd : 1 - F a ≤ (h.ratio + 1) * (1 - F b)) :
        ratio (z.minimum x y) ≤ ratio h := by
    simp only [Gate.guarded,Bool.and_eq_true] at ok
    unfold Gate.minimum
    split
    · exact small_le _
    rename_i e
    have step {n f : ℕ} (p : z.test n f = true) (q : z.excludes x n = true) :=
        forced ax by' bnd p q (le_of_not_gt e)
    split
    · have t := step ok.2 (by assumption)
      cases h <;> norm_num [Grade.ratio] at t
      all_goals decide
    split
    · have t := step ok.1.2 (by assumption)
      cases h <;> norm_num [Grade.ratio] at t
      all_goals decide
    split
    · have t := step ok.1.1.2 (by assumption)
      cases h <;> norm_num [Grade.ratio] at t
      all_goals decide
    split
    · have t := step ok.1.1.1 (by assumption)
      cases h <;> norm_num [Grade.ratio] at t
      all_goals decide
    exact small_le _

private theorem tail_rate {a b c : ℝ} {h : Grade} (u : a ≤ b) (v : b ≤ c)
        (r : mass a b ≤ h.ratio * mass b c) :
        1 - F a ≤ (h.ratio+1) * (1-F b) := by
    rw [Shape.mass_eq u,Shape.mass_eq v] at r
    have p : 0 ≤ h.ratio := by cases h <;> norm_num [Grade.ratio]
    linarith only [r,mul_nonneg p (tail_nonneg c)]

private theorem high_tick {i s : ℤ} {a : ℝ} (h : Regions.Align a i s) :
        a ≤ coord (i+s) := by
    rw [coord,Int.cast_add,le_div_iff₀ (by norm_num : (0:ℝ) < 8192)]
    linarith only [(abs_lt.mp h.1).2]

private theorem low_tick {i s : ℤ} {a : ℝ} (h : Regions.Align a i s) :
        coord (i-s) ≤ a := by
    rw [coord,Int.cast_sub,div_le_iff₀ (by norm_num : (0:ℝ) < 8192)]
    linarith only [(abs_lt.mp h.1).1]

variable {g : Pass} {k : Layer} {e : Bool} {i j : ℤ} {h : Grade}

private theorem direct_grade (guards : (lookup g k j).guarded = true)
        (adj : ∃ y, Contact g (⟨k,false,e⟩,i,j) y h) :
        ratio (allowance g k e i j) ≤ ratio h := by
    obtain ⟨y,_,_,a,b,c,⟨m,⟨l,hl⟩,⟨r,hr⟩⟩,⟨n,_⟩,rel⟩ := adj
    let t : Tag := ⟨k,false,e⟩
    have hx := Regions.of_draw (t.regular g).1 a l
    have hy := Regions.of_draw (t.regular g).2.2.1 b r
    change (Draw.grid (t.dx g) a).tick l = i at hl
    change (Draw.grid (t.dy g) b).tick r = j at hr
    rw [hl] at hx
    rw [hr] at hy
    exact minimum_le guards (high_tick hx) (low_tick hy) (tail_rate
        (by linarith only [Tag.length _ m]) (by linarith only [Tag.length _ n]) rel.1)

private theorem reverse_grade (guards : (lookup g k j).guarded = true)
        (adj : ∃ y, Contact g y (⟨k,true,e⟩,-j,-i) h) :
        ratio (allowance g k e i j) ≤ ratio h := by
    obtain ⟨y,_,_,a,b,c,⟨m,_⟩,⟨n,⟨l,hl⟩,⟨r,hr⟩⟩,rel⟩ := adj
    let t : Tag := ⟨k,true,e⟩
    have hx := (Regions.of_draw (t.regular g).2.2.1 c r).neg
    have hy := (Regions.of_draw (t.regular g).1 b l).neg
    change (Draw.grid (t.dx g) b).tick l = -j at hl
    change (Draw.grid (t.dy g) c).tick r = -i at hr
    rw [hr,neg_neg] at hx
    rw [hl,neg_neg] at hy
    have v : mass (-c) (-b) ≤ h.ratio * mass (-b) (-a) := by
        rw [mass_flip,mass_flip]
        exact rel.2
    exact minimum_le guards (high_tick hx) (low_tick hy) (tail_rate
        (by linarith only [Tag.length _ n]) (by linarith only [Tag.length _ m]) v)

def Sound (g : Pass) := ∀ k j, Linked j (lookup g k j)

private theorem vacant_linked (j : ℤ) : Linked j (vacant j) := by
    have emp (h : Grade) (x : Vertex) : x ∉ vertices [] h := by simp [vertices]
    refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,?_⟩
    · exact fun h x p => (emp h x p).elim
    · exact fun h x p => (emp h x p).elim
    · exact fun h _ _ y p => (emp h y p).elim
    · exact fun h _ _ y p => (emp h y p).elim
    have f (n m : ℕ) : (vacant j).test n m = true := by
        simp [Gate.test,Gate.bar,vacant]
    simp only [Gate.guarded,f,Bool.true_and]

theorem sound (rows : RowData.Span 0 27456) (cuts : Crossing.Span 0 49152) (g : Pass) :
        Sound g := by
    intro k j
    unfold lookup
    dsimp only
    split
    · rename_i e
      obtain ⟨p,q,u⟩ := cuts _ (Nat.zero_le _) (e.2.1.trans (by decide)) e.2.1
      have h := Crossing.linked rows u
      rwa [e.2.2] at h
    exact vacant_linked _

private theorem same_side (g : Pass) :
        (lookup g .central 0).left = (lookup g .central 0).right := by
    unfold lookup
    dsimp only
    split
    · rename_i e
      exact gate_origin e.2.2
    simp [vacant]

def outgoing (g : Pass) (t : Tag) (j : ℤ) :=
    if t.neg then inner g t.layer (-j) else outer g t.layer t.last j

def incoming (g : Pass) (t : Tag) (j : ℤ) :=
    if t.neg then outer g t.layer t.last (-j) else inner g t.layer j

private theorem across (ok : Sound g) {t u : Tag} (adj : Neighbors g t u) (j : ℤ) :
        Joint j (outgoing g t j) (incoming g u j) := by
    have rev (k : Layer) : Joint j (lookup g k (-j)).right (lookup g k (-j)).left := by
        simpa only [neg_neg] using (ok k (-j)).reverse
    cases adj with
    | split a =>
        change Joint j (inner g .first (-j)) (inner g .first j)
        rcases lt_trichotomy j 0 with h|rfl|h
        · simp only [inner,a,Bool.true_and,decide_eq_true_eq,if_pos h,
              if_neg (by omega : ¬ -j < 0)]
          exact rev .central
        · simp only [neg_zero,inner,a,Bool.true_and,decide_eq_true_eq,lt_self_iff_false,if_false]
          simpa only [same_side g] using (ok .central 0).direct
        simp only [inner,a,Bool.true_and,decide_eq_true_eq,if_pos (by omega : -j < 0),
            if_neg (by omega : ¬ j < 0),neg_neg]
        exact (ok .central j).direct
    | left a =>
        change Joint j (inner g .first (-j)) (lookup g .central (-j)).left
        simp only [inner,a,Bool.false_and,Bool.false_eq_true,if_false]
        exact rev .central
    | right a =>
        change Joint j (lookup g .central j).left (inner g .first j)
        simp only [inner,a,Bool.false_and,Bool.false_eq_true,if_false]
        exact (ok .central j).direct
    | firstL => exact rev .first
    | firstR => exact (ok .first j).direct
    | secondL => exact rev .second
    | secondR => exact (ok .second j).direct
    | thirdL => exact rev .third
    | thirdR => exact (ok .third j).direct

def left (g : Pass) (t : Tag) (j : ℤ) (h : Grade) (rev : Bool) :=
    let s := outgoing g t j
    vertices (if rev then s.receive else s.demand) h

def right (g : Pass) (t : Tag) (j : ℤ) (h : Grade) (rev : Bool) :=
    let s := incoming g t j
    vertices (if rev then s.demand else s.receive) h

/-- Four debts at one band. They are shared between the two orientations. -/
private structure PricesAt (g : Pass) (k : Layer) (e : Bool) (i j lo hi u f b a d : ℤ) :
        Prop where
    recvIn : bound .small lo hi (inner g k i).receive = some f
    recvOut : bound (allowance g k e i j) lo hi (outer g k e j).receive = some b
    needOut : bound (allowance g k e i j) lo hi (outer g k e j).demand = some a
    needIn : bound .small lo hi (inner g k i).demand = some d
    start : real68 f - units 1 ≤ 100
    stop : real68 b - units 1 ≤ if e then 0 else 100
    fore : 3 * units 1 ≤ real68 u + (real68 f - units 1) + real68 a
    rear : 3 * units 1 ≤ real68 u + (real68 b - units 1) + real68 d
    total : g.uses k → units (2*target g k i j) + 3*units 1 ≤
        (real68 f - units 1) + real68 u + (real68 b - units 1)

private theorem prices {lo hi u : ℤ} (v : extra g k e i j lo hi u = true) :
        ∃ f b a d, PricesAt g k e i j lo hi u f b a d := by
    unfold extra at v
    dsimp only at v
    split at v
    · rename_i f b a d p q r s
      simp only [tests,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at v
      obtain ⟨last,⟨fc,bc,fr,rr⟩,fin⟩ := v
      have m {x y : ℤ} (h : x ≤ y) : (x:ℝ) ≤ y := Int.cast_le.mpr h
      refine ⟨f,b,a,d,p,q,r,s,?_,?_,?_,?_,?_⟩
      · have h := m fc
        norm_num [real68,units,scale] at h ⊢
        linarith only [h]
      · split
        · rename_i he
          have h : (b : ℝ) ≤ 0 := by exact_mod_cast last.resolve_left (by simp [he])
          norm_num [real68,units,scale]
          linarith only [h]
        have h := m bc
        norm_num [real68,units,scale] at h ⊢
        linarith only [h]
      · have h := m fr
        norm_num [real68,units,scale] at h ⊢
        linarith only [h]
      · have h := m rr
        norm_num [real68,units,scale] at h ⊢
        linarith only [h]
      intro used
      have h := m (fin.resolve_left (by
          rintro ⟨rfl,bad⟩
          rcases used with rfl|rfl <;> contradiction))
      norm_num [real68,units,scale] at h ⊢
      linarith only [h]
    contradiction

private theorem target_le {l : Bool} (hl : l = false ∨ k = .central) :
        targetScore g k (outX l i j) (outY l i j) ≤ target g k i j := by
    unfold target
    split
    · cases l
      · exact le_max_left _ _
      exact le_max_right _ _
    rename_i ne
    rw [hl.resolve_right ne]
    exact le_rfl

private theorem target_rev {l : Bool} (hl : l = true ∨ k = .central) :
        targetScore g k (outX l (-j) (-i)) (outY l (-j) (-i)) ≤ target g k i j := by
    have z : (!l) = false ∨ k = .central := hl.imp_left (by simp +contextual)
    cases l <;> simpa [outX,outY] using target_le (g := g) (i := i) (j := j) z

def Funded (g : Pass) := ∀ k e i j,
    Regions.Contains g k e i j → Income.Earns extra g k e i j

private theorem unit_nonneg : 0 ≤ units 1 := by norm_num [units,scale]

private theorem cap (t : Bool) :
        units (if t then 0 else 100*2^46) = if t then 0 else 100 := by
    cases t <;> norm_num [units,scale]

private theorem lower_target {a b : ℤ} (h : a ≤ b) :
        units (2*a) + 3*units 1 ≤ units (2*b) + 3*units 1 :=
    add_le_add (units_mono (by omega)) le_rfl

/-- One outward income check covers the original band and its reflection. -/
theorem polygons (ok : Sound g) (fund : Funded g) :
        Nonempty (capture.inputs.Polygons g) := by
    refine ⟨⟨left g, right g, ?_, ?_⟩⟩
    · intro t u neighbors j h rev
      cases rev
      · exact (across ok neighbors j).front h
      exact (across ok neighbors j).back h
    rintro ⟨⟨k,sign,e⟩,i,j⟩ ⟨p,q,hx⟩
    cases sign
    · obtain ⟨lo,hi,u,⟨⟨mass,cost⟩,_⟩,v⟩ := fund k e i j (Regions.positive hx)
      obtain ⟨f,b,a,d,h⟩ := prices v
      refine band_from_prices (u := real68 u) (f := real68 f - units 1)
          (b := real68 b - units 1) (a := real68 a) (d := real68 d)
          cost ?_ ?_ ?_ ?_ h.fore ?_ ?_
      · change _ ≤ units (if (⟨k,false,e⟩ : Tag).atLeft then 0 else 100*2^46)
        rw [cap]
        exact h.start
      · change _ ≤ units (if (⟨k,false,e⟩ : Tag).atRight then 0 else 100*2^46)
        rw [cap]
        exact h.stop
      · intro grade adj
        have le := direct_grade (ok k j).guards adj
        rw [sub_add_cancel]
        exact ⟨cover h.needOut mass le,cover h.recvOut mass le⟩
      · intro grade _
        have le := small_le grade
        exact ⟨Vertex.reduce (cover h.recvIn mass le) (sub_le_self _ unit_nonneg),
            cover h.needIn mass le⟩
      · linarith only [h.rear,unit_nonneg]
      intro l hl hu
      exact (lower_target (target_le hl)).trans (h.total hu)
    obtain ⟨y,rfl⟩ : ∃ y, i = -y := ⟨-i,(neg_neg _).symm⟩
    obtain ⟨x,rfl⟩ : ∃ x, j = -x := ⟨-j,(neg_neg _).symm⟩
    have dom := Regions.negative hx
    rw [neg_neg,neg_neg] at dom
    obtain ⟨lo,hi,u,⟨_,⟨mass,cost⟩⟩,v⟩ := fund k e x y dom
    obtain ⟨f,b,a,d,h⟩ := prices v
    refine band_from_prices (u := real68 u) (f := real68 b - units 1)
        (b := real68 f - units 1) (a := real68 d) (d := real68 a)
        cost ?_ ?_ ?_ ?_ h.rear ?_ ?_
    · change _ ≤ units (if (⟨k,true,e⟩ : Tag).atLeft then 0 else 100*2^46)
      rw [cap]
      exact h.stop
    · change _ ≤ units (if (⟨k,true,e⟩ : Tag).atRight then 0 else 100*2^46)
      rw [cap]
      exact h.start
    · intro grade _
      have le := small_le grade
      rw [sub_add_cancel]
      simp only [left,outgoing,if_true, Bool.false_eq_true,if_false,neg_neg]
      exact ⟨cover h.needIn mass le,cover h.recvIn mass le⟩
    · intro grade adj
      have le := reverse_grade (ok k y).guards adj
      simp only [right,incoming,if_true,Bool.false_eq_true,if_false,neg_neg]
      exact ⟨Vertex.reduce (cover h.recvOut mass le) (sub_le_self _ unit_nonneg),
          cover h.needOut mass le⟩
    · linarith only [h.fore,unit_nonneg]
    intro l hl hu
    have t := (lower_target (target_rev (g := g) (k := k) (i := x) (j := y) hl)).trans
        (h.total hu)
    exact t.trans_eq (by ring)

theorem tables (rows : RowData.Span 0 27456) (cuts : Crossing.Span 0 49152)
        (bands : ∀ g, Funded g) : Tables :=
    fun g => polygons (sound rows cuts g) (bands g)

end

end Witsenhausen.Anchor.Discharge.ShapeCert.Charts
