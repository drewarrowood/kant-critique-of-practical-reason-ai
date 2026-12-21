/-
  Dialektik.lean — Lean 4 (core only, no Mathlib) formulations for the
  "Dialektik der reinen praktischen Vernunft" in
  "Kritik der praktischen Vernunft für künstliche Intelligenz".

  Check:  cd lean && /home/box/.elan/bin/lean Dialektik.lean

  Boundary (N1/Hu2), machine-checked: speculative knowledge and practical postulates are
  distinct types. Holding a practical postulate (freedom, immortality, God) yields no term
  of speculative knowledge unless an explicit — and illegitimate — bridge is supplied as a
  premise. The clash between the First Critique's boundary and the Second Critique's
  postulates is kept open: nothing here proves God or immortality as 'Wissen'.
-/

namespace KpV.Dialektik

/-! ## 1. The highest good -/

/-- Degrees are represented by natural numbers: worthiness and happiness. -/
abbrev Degree := Nat

/-- A state of a finite rational being with respect to the two elements of the highest good. -/
structure State where
  virtue    : Degree
  happiness : Degree
deriving DecidableEq, Repr

/-- Proportion: happiness distributed exactly in proportion to morality.
    The model takes the simplest proportion, equality of degrees; any fixed proportion
    would serve the same purpose. -/
def Proportionate (s : State) : Prop := s.happiness = s.virtue

/-- The completed highest good ('consummatum'): virtue and proportionate happiness together. -/
def SummumBonum (s : State) : Prop := s.virtue > 0 ∧ Proportionate s

/-- The supreme good ('supremum') is virtue, the supreme condition; it is not yet the
    complete good, since happiness is also required (AA V 110). -/
def Supremum (s : State) : Prop := s.virtue > 0

theorem summum_implies_supremum (s : State) (h : SummumBonum s) : Supremum s := h.1

/-- Virtue alone does not yet constitute the highest good: a virtuous state without
    proportionate happiness is supreme but not completed. -/
theorem supremum_not_yet_summum : ∃ s : State, Supremum s ∧ ¬ SummumBonum s := by
  refine ⟨⟨1, 0⟩, Nat.succ_pos 0, ?_⟩
  intro h
  have : (0 : Nat) = 1 := h.2
  cases this

/-! ## 2. The antinomy of practical reason -/

/-- The two sides of the antinomy, as propositions about the world, left uninterpreted:
    what they mean is fixed by the premises that speak about them. -/
structure AntinomySides where
  /-- "The desire for happiness is the motive to maxims of virtue" (AA V 113). -/
  desireProducesVirtue : Prop
  /-- "The maxim of virtue is the efficient cause of happiness" — in the sensible world. -/
  virtueProducesHappinessInNature : Prop
  /-- The existence of the rational being in the sensible world is its only kind of existence. -/
  sensibleExistenceIsOnlyExistence : Prop

/-- Kant's critical premises for the antinomy (AA V 113–114), each stated explicitly. -/
structure AntinomyPremises (A : AntinomySides) where
  /-- The first side is absolutely impossible (AA V 113). -/
  first_absolutely_impossible : ¬ A.desireProducesVirtue
  /-- The second side is false only conditionally: only insofar as virtue is regarded as the
      form of causality in the sensible world and sensible existence is taken as the only
      kind of existence (AA V 114). -/
  second_conditionally_false :
    A.sensibleExistenceIsOnlyExistence → ¬ A.virtueProducesHappinessInNature

/-- The antinomy, as far as the sensible world goes: under the explicit premises, neither
    does the desire for happiness produce virtue, nor does virtue guarantee happiness in nature
    — the latter only on the condition that sensible existence is the only existence. -/
theorem antinomy (A : AntinomySides) (P : AntinomyPremises A)
    (hs : A.sensibleExistenceIsOnlyExistence) :
    ¬ A.desireProducesVirtue ∧ ¬ A.virtueProducesHappinessInNature :=
  ⟨P.first_absolutely_impossible, P.second_conditionally_false hs⟩

/-- The asymmetry is preserved: the formalization does not turn the conditional falsity of the
    second side into an absolute one. Without the condition, the premises say nothing about
    the second side. -/
theorem second_side_needs_its_condition (A : AntinomySides) (P : AntinomyPremises A) :
    A.sensibleExistenceIsOnlyExistence → ¬ A.virtueProducesHappinessInNature :=
  P.second_conditionally_false

/-! ## 3. Practical postulates are not speculative knowledge (N1/Hu2) -/

/-- The objects of the three postulates (AA V 132). -/
inductive Idea where
  | freedom
  | immortality
  | god
deriving DecidableEq, Repr

/-- Speculative knowledge ('Wissen'): a cognition warranted by theoretical grounds.
    Its constructor demands a theoretical warrant, represented by a proof of 'theoretical i'. -/
structure SpeculativeKnowledge (theoretical : Idea → Prop) (i : Idea) : Type where
  warrant : theoretical i

/-- A practical postulate: an assumption in a necessarily practical respect, resting on the
    moral law and the highest good — not a theoretical dogma (AA V 132). -/
structure PracticalPostulate (practicalWarrant : Idea → Prop) (i : Idea) : Type where
  assumption : practicalWarrant i

/-- If an idea has no theoretical warrant, there is no speculative knowledge of it.
    This is the First Critique's boundary, stated as a conditional on the absence of warrant. -/
theorem no_knowledge_without_theoretical_warrant
    (theoretical : Idea → Prop) (i : Idea) (h : ¬ theoretical i) :
    SpeculativeKnowledge theoretical i → False :=
  fun k => h k.warrant

/-- The machine-checked boundary: given that the ideas of freedom, immortality and God lack
    theoretical warrant (the premise taken from the First Critique's boundary), a practical
    postulate of such an idea does not yield speculative knowledge of it. -/
theorem postulate_does_not_yield_knowledge
    (theoretical practicalWarrant : Idea → Prop) (i : Idea)
    (boundary : ¬ theoretical i)
    (_postulate : PracticalPostulate practicalWarrant i) :
    SpeculativeKnowledge theoretical i → False :=
  no_knowledge_without_theoretical_warrant theoretical i boundary

/-- To pass from a postulate to knowledge one would need a bridge that the critique does not
    grant. If someone supplies such a bridge as a premise, the conclusion follows from *that
    premise* — which is exactly the step that sells postulates as proofs, and it is visible. -/
def knowledge_only_via_explicit_bridge
    (theoretical practicalWarrant : Idea → Prop) (i : Idea)
    (illegitimateBridge : PracticalPostulate practicalWarrant i → theoretical i)
    (p : PracticalPostulate practicalWarrant i) :
    SpeculativeKnowledge theoretical i :=
  ⟨illegitimateBridge p⟩

/-- A bridge from practical warrant to theoretical warrant contradicts the boundary. -/
theorem bridge_contradicts_boundary
    (theoretical practicalWarrant : Idea → Prop) (i : Idea)
    (boundary : ¬ theoretical i)
    (bridge : practicalWarrant i → theoretical i)
    (hp : practicalWarrant i) : False :=
  boundary (bridge hp)

/-! ## 4. The primacy of pure practical reason is not an extension of speculative knowledge -/

/-- Practical assent ('Fürwahrhalten in praktischer Absicht') is a third type, distinct from
    both. Primacy permits holding something in a practical respect; it does not produce knowledge. -/
structure PracticalAssent (practicalWarrant : Idea → Prop) (i : Idea) : Type where
  held : practicalWarrant i

theorem practical_assent_does_not_yield_knowledge
    (theoretical practicalWarrant : Idea → Prop) (i : Idea)
    (boundary : ¬ theoretical i)
    (_assent : PracticalAssent practicalWarrant i) :
    SpeculativeKnowledge theoretical i → False :=
  fun k => boundary k.warrant

end KpV.Dialektik
