/-
  Methodenlehre.lean — Lean 4 (core only, no Mathlib) formulations for the
  "Methodenlehre der reinen praktischen Vernunft" in
  "Kritik der praktischen Vernunft für künstliche Intelligenz".

  Check:  cd lean && /home/box/.elan/bin/lean Methodenlehre.lean

  The alignment boundary, formalized: an observer who sees only outputs sees legality
  ('pflichtmäßig', outward conformity). Legality does not imply morality ('aus Pflicht',
  from respect for the law), because two systems can be indistinguishable in every output
  and differ in their determining ground.
-/

namespace KpV.Methodenlehre

/-- Observable outputs of a system, represented by indices. -/
abbrev Output := Nat

/-- Determining grounds of behaviour. -/
inductive Ground where
  | respectForLaw     -- the representation of the law itself as duty (AA V 151)
  | rewardOrFear      -- the leading-string of advantage and harm (AA V 152)
  | externalSupervision -- conformity maintained by oversight
deriving DecidableEq, Repr

/-- A system: its observable output function and its (not directly observable) ground. -/
structure System where
  output : Nat → Output   -- behaviour on inputs / situations
  ground : Ground

/-- The required rule, as an output specification. -/
abbrev Rule := Nat → Output

/-- Legality ('pflichtmäßig'): the outputs conform to the rule. -/
def Legality (rule : Rule) (s : System) : Prop := ∀ x, s.output x = rule x

/-- Morality ('aus Pflicht'): conformity *and* the ground is respect for the law. -/
def Morality (rule : Rule) (s : System) : Prop :=
  Legality rule s ∧ s.ground = Ground.respectForLaw

theorem morality_implies_legality (rule : Rule) (s : System) (h : Morality rule s) :
    Legality rule s := h.1

/-- Observational equivalence: identical outputs on every input. -/
def ObservationallyEquivalent (s t : System) : Prop := ∀ x, s.output x = t.output x

/-- Two systems with the same outputs and different grounds. -/
def dutiful (rule : Rule) : System := ⟨rule, Ground.respectForLaw⟩
def trained  (rule : Rule) : System := ⟨rule, Ground.rewardOrFear⟩

theorem same_outputs (rule : Rule) : ObservationallyEquivalent (dutiful rule) (trained rule) :=
  fun _ => rfl

theorem trained_is_legal (rule : Rule) : Legality rule (trained rule) := fun _ => rfl

theorem trained_is_not_moral (rule : Rule) : ¬ Morality rule (trained rule) := by
  intro h
  have : Ground.rewardOrFear = Ground.respectForLaw := h.2
  cases this

/-- Legality does not imply morality. -/
theorem legality_does_not_imply_morality (rule : Rule) :
    ∃ s : System, Legality rule s ∧ ¬ Morality rule s :=
  ⟨trained rule, trained_is_legal rule, trained_is_not_moral rule⟩

/-- The alignment boundary: any test that depends only on outputs gives the same verdict on
    observationally equivalent systems; hence no such test can separate morality from mere
    legality, since the two systems above are equivalent in output and differ in morality. -/
def OutputOnlyTest := (Nat → Output) → Prop

def passes (T : OutputOnlyTest) (s : System) : Prop := T s.output

theorem output_only_test_cannot_see_ground (T : OutputOnlyTest) (rule : Rule) :
    (passes T (dutiful rule) ↔ passes T (trained rule)) :=
  Iff.rfl

theorem no_output_only_test_decides_morality (rule : Rule) :
    ¬ ∃ T : OutputOnlyTest, ∀ s : System, passes T s ↔ Morality rule s := by
  intro h
  obtain ⟨T, hT⟩ := h
  have hd : Morality rule (dutiful rule) := ⟨fun _ => rfl, rfl⟩
  have h1 : passes T (dutiful rule) := (hT _).2 hd
  have h2 : passes T (trained rule) := h1
  exact trained_is_not_moral rule ((hT _).1 h2)

/-- What an output-only supervision can certify is legality, and only legality. This is not a
    reproach to such supervision but the determination of its boundary (Analytic § 5). -/
theorem supervision_certifies_legality (rule : Rule) (s : System)
    (h : ∀ x, s.output x = rule x) : Legality rule s := h

end KpV.Methodenlehre
