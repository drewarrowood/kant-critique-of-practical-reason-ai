/-
  Analytik.lean — Lean 4 (core only, no Mathlib) formulations for the
  "Analytik der reinen praktischen Vernunft" in
  "Kritik der praktischen Vernunft für künstliche Intelligenz".

  Check:  cd lean && /home/box/.elan/bin/lean Analytik.lean

  Method (Russell's R5): every critical or practical claim enters as an explicit
  premise — a field of a 'structure' that must be supplied, or a theorem parameter.
  Nothing practical is proved from logic alone; every bridge can be inspected and,
  if a premise is denied, fails.

  Boundary (N1/Hu2): the 'Factum der Vernunft' is a parameter of practical kind.
  No theorem here derives it from speculative reason, and no theorem turns it into
  speculative knowledge.
-/

namespace KpV.Analytik

/-! ## 1. Agents, maxims, and determining grounds -/

/-- An agent is represented by nothing but an index. Lean knows nothing of reason or will;
    whatever is claimed about an agent must be stated as a premise. -/
abbrev Agent := Nat

/-- Contents of maxims and objects of inclination are represented by indices. -/
abbrev Content := Nat

/-- The determining ground of a maxim: either the mere law-giving form, or the matter,
    i.e. an object of the faculty of desire (an inclination). -/
inductive Ground where
  | lawGivingForm
  | matter (object : Content)
deriving DecidableEq, Repr

/-- A maxim: adopted by an agent, with a content, and adopted on some determining ground. -/
structure Maxim where
  agent   : Agent
  content : Content
  ground  : Ground
deriving DecidableEq, Repr

/-- A material practical principle: the maxim is adopted for the sake of an object of desire. -/
def MaterialPrinciple (m : Maxim) : Prop := ∃ o, m.ground = Ground.matter o

/-- Adoption on the law-giving form alone. -/
def FormalPrinciple (m : Maxim) : Prop := m.ground = Ground.lawGivingForm

/-- A material principle is contingent on the agent's desire: there is an object of desire
    on which the adoption of the maxim depends. -/
def ContingentOnDesire (m : Maxim) : Prop := ∃ o, m.ground = Ground.matter o

theorem material_contingent_on_desire (m : Maxim) (h : MaterialPrinciple m) :
    ContingentOnDesire m := h

/-- Form and matter exclude one another as determining grounds of one and the same maxim. -/
theorem material_not_formal (m : Maxim) (h : MaterialPrinciple m) : ¬ FormalPrinciple m := by
  obtain ⟨o, ho⟩ := h
  intro hf
  unfold FormalPrinciple at hf
  rw [ho] at hf
  cases hf

/-! ## 2. Inclinations differ between agents: the matter cannot legislate universally -/

/-- An inclination profile assigns to each agent the content that agent desires. -/
abbrev InclinationProfile := Agent → Content

/-- "Follow your inclination": the material rule, whose content depends on the agent. -/
def followsInclination (prof : InclinationProfile) (a : Agent) : Content := prof a

/-- A rule holds as universal legislation only if it prescribes the same content to every agent. -/
def UniversalLegislation (rule : Agent → Content) : Prop :=
  ∀ a b : Agent, rule a = rule b

/-- Stated for arbitrary inclination profiles: if two agents desire different things,
    the material rule does not prescribe the same content to all agents. -/
theorem material_rule_not_universal_where_desires_differ
    (prof : InclinationProfile) (a b : Agent) (hd : prof a ≠ prof b) :
    ¬ UniversalLegislation (followsInclination prof) := by
  intro hu
  exact hd (hu a b)

/-- The converse shows what the material rule would need: it is universal only where
    all inclinations happen to agree — a contingent fact about desires, not a law. -/
theorem material_rule_universal_only_if_all_desires_agree
    (prof : InclinationProfile) (hu : UniversalLegislation (followsInclination prof)) :
    ∀ a b : Agent, prof a = prof b := hu

/-- The formal rule "act on the maxim that can hold as universal law" does not consult
    any agent's inclination; whatever content it fixes, it fixes for every agent alike. -/
def formalRule (c : Content) : Agent → Content := fun _ => c

theorem formal_rule_universal (c : Content) : UniversalLegislation (formalRule c) :=
  fun _ _ => rfl

/-! ## 3. The categorical imperative: form, not matter -/

/-- A maxim can be thought as universal law only if it does not make an exception for its
    own agent. Model: a content that may be adopted by any agent whatsoever. -/
def AdoptableByAll (allowed : Agent → Content → Prop) (m : Maxim) : Prop :=
  ∀ a : Agent, allowed a m.content

/-- The categorical imperative as a test: the maxim must be adoptable by all, and its
    determining ground must be the law-giving form, not an object of desire.
    Both components are made explicit; neither is hidden. -/
def CategoricalImperative (allowed : Agent → Content → Prop) (m : Maxim) : Prop :=
  AdoptableByAll allowed m ∧ FormalPrinciple m

theorem ci_requires_form (allowed : Agent → Content → Prop) (m : Maxim)
    (h : CategoricalImperative allowed m) : ¬ MaterialPrinciple m :=
  fun hm => material_not_formal m hm h.2

theorem ci_requires_universal_adoptability (allowed : Agent → Content → Prop) (m : Maxim)
    (h : CategoricalImperative allowed m) : AdoptableByAll allowed m := h.1

/-! ## 4. Autonomy and the moral law: the reciprocity thesis, with its bridges exposed -/

/-- Critical premises of the reciprocity thesis. Each field is a bridge that must be
    supplied by the reader of the Analytic; none is proved here. -/
structure ReciprocityPremises (WillAutonomous UnderMoralLaw : Maxim → Prop) where
  /-- Premise A: a will is autonomous only if its maxim is determined by the law-giving form. -/
  autonomy_is_form : ∀ m, WillAutonomous m → FormalPrinciple m
  /-- Premise B: what is determined by the law-giving form stands under the moral law. -/
  form_gives_moral_law : ∀ m, FormalPrinciple m → UnderMoralLaw m
  /-- Premise C: what stands under the moral law is determined by the law-giving form. -/
  moral_law_is_form : ∀ m, UnderMoralLaw m → FormalPrinciple m
  /-- Premise D: a will whose maxim is determined by the law-giving form is autonomous. -/
  form_is_autonomy : ∀ m, FormalPrinciple m → WillAutonomous m

/-- Reciprocity thesis: autonomy and standing under the moral law coincide —
    but only relative to the four premises above. -/
theorem reciprocity (WillAutonomous UnderMoralLaw : Maxim → Prop)
    (P : ReciprocityPremises WillAutonomous UnderMoralLaw) :
    ∀ m, WillAutonomous m ↔ UnderMoralLaw m := by
  intro m
  constructor
  · intro ha; exact P.form_gives_moral_law m (P.autonomy_is_form m ha)
  · intro hl; exact P.form_is_autonomy m (P.moral_law_is_form m hl)

/-! ## 5. The 'Factum der Vernunft': a practical datum, not a speculative derivation -/

/-- Kinds of warrant. The distinction is a typing distinction: a term of one kind is not
    a term of the other. -/
inductive Warrant where
  | practical
  | speculative
deriving DecidableEq, Repr

/-- A practical datum, tagged with its kind. -/
structure PracticalDatum where
  kind : Warrant
  isPractical : kind = Warrant.practical

/-- A speculative cognition, tagged with its kind. -/
structure SpeculativeCognition where
  kind : Warrant
  isSpeculative : kind = Warrant.speculative

/-- The 'Factum der Vernunft' is introduced only as a parameter: a practical datum that the
    formalization is *given*, never derived. Supplying it is a practical claim, not a theorem. -/
structure FactumDerVernunft where
  datum : PracticalDatum

/-- No practical datum is a speculative cognition: their kinds differ. -/
theorem practical_datum_not_speculative (d : PracticalDatum) (s : SpeculativeCognition) :
    d.kind ≠ s.kind := by
  rw [d.isPractical, s.isSpeculative]
  intro h; cases h

/-- Hence the 'Factum der Vernunft' cannot be identified, by its kind of warrant, with any
    speculative cognition. (It is also not *derived* from one: nothing in this file
    constructs a 'FactumDerVernunft'.) -/
theorem factum_not_speculative (f : FactumDerVernunft) (s : SpeculativeCognition) :
    f.datum.kind ≠ s.kind :=
  practical_datum_not_speculative f.datum s

/-! ## 6. 'Achtung' and inclination -/

/-- Incentives (Triebfedern). -/
inductive Incentive where
  | respectForLaw      -- Achtung fürs moralische Gesetz, produced by reason (AA V 73, 78)
  | inclination (o : Content)  -- empirical inclination toward an object
  | rewardSignal (o : Content) -- external reward / rated preference (AI training signal)
deriving DecidableEq, Repr

def IsRespect (i : Incentive) : Prop := i = Incentive.respectForLaw
def IsInclination : Incentive → Prop
  | .inclination _ => True
  | _ => False
def IsRewardSignal : Incentive → Prop
  | .rewardSignal _ => True
  | _ => False

/-- Respect is not an inclination. -/
theorem respect_not_inclination (i : Incentive) (h : IsRespect i) : ¬ IsInclination i := by
  unfold IsRespect at h; subst h; intro hi; exact hi

/-- Respect is not a reward signal. -/
theorem respect_not_reward (i : Incentive) (h : IsRespect i) : ¬ IsRewardSignal i := by
  unfold IsRespect at h; subst h; intro hi; exact hi

/-- An action with its incentive and its conformity to the law. -/
structure Deed where
  incentive : Incentive
  conforms  : Bool
deriving Repr

/-- Legality: outward conformity with the law. -/
def Legality (d : Deed) : Prop := d.conforms = true

/-- Morality: conformity *from* respect for the law. -/
def Morality (d : Deed) : Prop := d.conforms = true ∧ IsRespect d.incentive

theorem morality_implies_legality (d : Deed) (h : Morality d) : Legality d := h.1

/-- The converse fails: a deed done from a reward signal can conform to the law. -/
theorem legality_does_not_imply_morality :
    ∃ d : Deed, Legality d ∧ ¬ Morality d := by
  refine ⟨⟨Incentive.rewardSignal 0, true⟩, rfl, ?_⟩
  intro hm
  exact respect_not_reward _ hm.2 trivial

/-! ## 7. The austerity boundary: exceptions for utility or sympathy (N2) -/

/-- Declared exceptions to the duty of truthfulness in statements one cannot avoid. -/
inductive Exception where
  | none
  | forUtility    -- the expected harm of truth seems greater
  | forSympathy   -- love of humanity toward the threatened friend (the 1797 case)
deriving DecidableEq, Repr

/-- A rule of truthfulness together with the exceptions it admits. -/
structure TruthRule where
  exception : Exception
deriving DecidableEq, Repr

/-- The rule of 1797: truthfulness without any exception. -/
def unconditionalTruth : TruthRule := ⟨Exception.none⟩

/-- A rule admits an exception when its exception field is not 'none'. -/
def AdmitsException (r : TruthRule) : Prop := r.exception ≠ Exception.none

/-- Universalizability of the rule of truthfulness, as Kant argues it in 1797: a rule that
    admits any exception is made wavering. Here this is stated as an explicit premise
    rather than built into the definition. -/
def FitsUniversalLaw (r : TruthRule) : Prop := r.exception = Exception.none

structure AusterityPremise where
  /-- Premise (AA VIII 427:22–23): a rule of truthfulness that admits even the slightest
      exception is not fit for universal legislation. -/
  exception_unfits : ∀ r : TruthRule, AdmitsException r → ¬ FitsUniversalLaw r

/-- Under that premise, the rule with an exception for utility fails universal legislation. -/
theorem utility_exception_fails (P : AusterityPremise) :
    ¬ FitsUniversalLaw ⟨Exception.forUtility⟩ :=
  P.exception_unfits _ (by intro h; cases h)

/-- Under that premise, the rule with an exception for sympathy (the murderer at the door)
    fails universal legislation. The formalization does not make the rule comfortable:
    it records that the exception is refused, not why refusing it is easy. -/
theorem sympathy_exception_fails (P : AusterityPremise) :
    ¬ FitsUniversalLaw ⟨Exception.forSympathy⟩ :=
  P.exception_unfits _ (by intro h; cases h)

/-- The unconditional rule does not allow an exception. -/
theorem unconditional_admits_no_exception : ¬ AdmitsException unconditionalTruth := by
  intro h; exact h rfl

/-! ## 8. Retribution ('ius talionis') versus the doctrine of happiness -/

/-- Measures of punishment. -/
inductive Measure where
  | retribution   -- ius talionis, before the court (AA VI 332)
  | happiness     -- expediency, deterrence, expected benefit
deriving DecidableEq, Repr

/-- The penal law as categorical imperative measures by retribution. -/
def PenalMeasureIsRetribution (m : Measure) : Prop := m = Measure.retribution

theorem retribution_not_happiness : Measure.retribution ≠ Measure.happiness := by
  intro h; cases h

theorem happiness_measure_not_penal_measure : ¬ PenalMeasureIsRetribution Measure.happiness := by
  intro h; cases h

end KpV.Analytik
