# Lean-Fassungen der Argumente / Lean formulations of the arguments

Hinzugefügt am 20. December 2026 (Eastern Time) auf die Weisung Drew Arrowoods: »Now go back and add formulations and explanations of the arguments in lean ... and remark upon modern notions of space and time as well.«

---

*Added on 20 December 2026 (Eastern Time) on Drew Arrowood's instruction: "Now go back and add formulations and explanations of the arguments in lean ... and remark upon modern notions of space and time as well."*

## Deutsch

Dieser Ordner enthält Fassungen der Argumente der zweiten *Kritik* in Lean 4, geschrieben im reinen Kern von Lean ohne Mathlib. Die Dateien sind:

| Datei | Inhalt |
|---|---|
| [`Analytik.lean`](Analytik.lean) | Bestimmungsgrund, Maxime, materielles Princip und allgemeine Gesetzgebung, kategorischer Imperativ, Satz der Reciprocität mit offen gelegten Voraussetzungen, *Factum der Vernunft* als gegebenes praktisches Datum, *Achtung* gegen Neigung und Belohnungssignal, die Strenge der Wahrhaftigkeit (1797), Wiedervergeltung gegen Glückseligkeitslehre |
| [`Dialektik.lean`](Dialektik.lean) | höchstes Gut (*supremum* und *consummatum*), Antinomie der praktischen Vernunft mit ihrer bedingten zweiten Seite, Postulate als eigener Typ gegen speculatives Wissen, Primat der praktischen Vernunft |
| [`Methodenlehre.lean`](Methodenlehre.lean) | Legalität und Moralität, Beobachtungsgleichheit der Ausgaben, keine Prüfung bloßer Ausgaben entscheidet die Moralität |
| [`KpV.lean`](KpV.lean) | Hauptdatei, welche die drei Module einbindet und für drei Hauptsätze ausgiebt, von welchen Axiomen sie abhängen |
| [`check.sh`](check.sh) | prüft alle Dateien und sucht nach `sorry` und `axiom` |

Prüfung mit Lean 4.37.1:

```bash
cd lean && bash check.sh
```

Jede praktische oder kritische Behauptung tritt als Voraussetzung auf, als Feld einer `structure` oder als Parameter eines Satzes, damit jeder Übergang sichtbar ist und scheitern kann (R5). Keine Datei enthält `sorry` oder eine `axiom`-Erklärung. Lean beweist das Sittengesetz nicht und beweist weder Gott noch Unsterblichkeit als Wissen; es zeigt nur, was aus den genannten Voraussetzungen folgt, und es hält die Grenze zwischen Postulat und Wissen fest (N1/Hu2).

Die Erläuterungen stehen zweisprachig in den Hauptstücken: [Analytik § 10](../01-analytik/analytik.md), [Dialektik § 10](../02-dialektik/dialektik.md), [Methodenlehre § 9](../03-methodenlehre/methodenlehre.md).

---

## English

This folder contains formulations of the arguments of the second *Critique* in Lean 4, written in the pure core of Lean without Mathlib. The files are:

| File | Content |
|---|---|
| [`Analytik.lean`](Analytik.lean) | determining ground, maxim, material principle and universal legislation, categorical imperative, reciprocity thesis with its premises exposed, *fact of reason* as a given practical datum, *respect* against inclination and reward signal, the austerity of truthfulness (1797), retribution against the doctrine of happiness |
| [`Dialektik.lean`](Dialektik.lean) | highest good (*supremum* and *consummatum*), antinomy of practical reason with its conditional second side, postulates as a type distinct from speculative knowledge, primacy of practical reason |
| [`Methodenlehre.lean`](Methodenlehre.lean) | legality and morality, observational equivalence of outputs, no test of mere outputs decides morality |
| [`KpV.lean`](KpV.lean) | master file importing the three modules and printing, for three principal theorems, on which axioms they depend |
| [`check.sh`](check.sh) | checks all files and searches for `sorry` and `axiom` |

Verification with Lean 4.37.1:

```bash
cd lean && bash check.sh
```

Every practical or critical claim enters as a premise, as a field of a `structure` or as a parameter of a theorem, so that every transition is visible and can fail (R5). No file contains `sorry` or an `axiom` declaration. Lean does not prove the moral law, and proves neither God nor immortality as knowledge; it shows only what follows from the named premises, and it holds fast the boundary between postulate and knowledge (N1/Hu2).

The explanations stand bilingually in the divisions: [Analytic § 10](../01-analytik/analytik.md), [Dialectic § 10](../02-dialektik/dialektik.md), [Doctrine of Method § 9](../03-methodenlehre/methodenlehre.md).
