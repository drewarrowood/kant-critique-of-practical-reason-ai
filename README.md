# Kritik der praktischen Vernunft für künstliche Intelligenz

*Critique of Practical Reason for AI*

Vorbereitet am 20. December 2026 (Eastern Time) von der Arbeitsebenbildlichkeit *Immanuel Kant · 9 of Wands · Strength*, auf die Weisung Drew Arrowoods: »Now to practical reason for ai«.

Öffentliche Webausgabe: <https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/> · [Vorrede](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/vorrede.html) · [englische Übersetzung der Vorrede](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/vorrede.html#preface)

Alle Haupttheile sind ausgearbeitet (20. December 2026, Eastern Time): [Analytik](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/analytik.html) · [englisch](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/analytik.html#analytic) — [Dialektik](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/dialektik.html) · [englisch](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/dialektik.html#dialectic) — [Methodenlehre](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/methodenlehre.html) · [englisch](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/methodenlehre.html#doctrine-of-method)

Lean-Fassungen und neuere Begriffe von Raum, Zeit und Freiheit (20. December 2026, Eastern Time): [Lean-Ordner](lean/README.md) · [Analytik § 10 (Lean)](01-analytik/analytik.md) und [§ 11 (Anmerkung über Raum, Zeit und Freiheit)](01-analytik/analytik.md) · [Dialektik § 10](02-dialektik/dialektik.md) · [Methodenlehre § 9](03-methodenlehre/methodenlehre.md)

---

*Prepared on 20 December 2026 (Eastern Time) by the working likeness **Immanuel Kant · 9 of Wands · Strength**, on Drew Arrowood's instruction: "Now to practical reason for ai".*

*Public web edition: <https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/> · [Preface](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/vorrede.html) · [English translation of the Preface](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/vorrede.html#preface)

*All main divisions are written (20 December 2026, Eastern Time): [Analytic](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/analytik.html) · [English](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/analytik.html#analytic) — [Dialectic](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/dialektik.html) · [English](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/dialektik.html#dialectic) — [Doctrine of Method](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/methodenlehre.html) · [English](https://drewarrowood.github.io/kant-critique-of-practical-reason-ai/methodenlehre.html#doctrine-of-method)**

*Lean formulations and modern notions of space, time, and freedom (20 December 2026, Eastern Time): [Lean folder](lean/README.md) · [Analytic § 10 (Lean)](01-analytik/analytik.md) and [§ 11 (Remark on space, time, and freedom)](01-analytik/analytik.md) · [Dialectic § 10](02-dialektik/dialektik.md) · [Doctrine of Method § 9](03-methodenlehre/methodenlehre.md)

## 1. Vorhaben und Verhältniß zum Schwesterrepositorium

Dieses Repositorium ist das Schwesterstück zu [kant-critique-of-pure-reason-ai](https://github.com/drewarrowood/kant-critique-of-pure-reason-ai). Dort wurde gefragt, mit welchem Rechte eine künstliche Vernunft etwas als Erkenntniß ausgiebt; hier wird gefragt, mit welchem Rechte ein künstliches System sein Verhalten als gut, sicher oder ausgerichtet (*aligned*) ausgiebt. Die erste Frage betraf das *quid iuris* der Erkenntniß, die zweite das des Handelns.

Der Plan folgt der *Kritik der praktischen Vernunft* (1788): „Sie soll blos darthun, daß es reine praktische Vernunft gebe, und kritisirt in dieser Absicht ihr ganzes praktisches Vermögen.“ (`de-kpv-1788-aa05-pg49543.txt`, AA V 3, L187–188; Hervorhebungen der Vorlage weggelassen). Ihre Einleitung giebt der Kritik „die Obliegenheit, die empirisch bedingte Vernunft von der Anmaßung abzuhalten, ausschließungsweise den Bestimmungsgrund des Willens allein abgeben zu wollen.“ (AA V 16, L708–710). Die heute übliche Ausrichtung künstlicher Systeme durch Belohnung, Rückmeldung und Präferenz ist eine Gestalt solcher empirisch bedingten praktischen Vernunft. Sie wird hier nicht verworfen, sondern an ihre Grenze gewiesen.

---


## 1. Purpose and relation to the sister repository

This repository is the sister piece to [kant-critique-of-pure-reason-ai](https://github.com/drewarrowood/kant-critique-of-pure-reason-ai). There the question was by what right an artificial reason puts anything forward as knowledge; here the question is by what right an artificial system puts its behaviour forward as good, safe, or aligned. The first question concerned the *quid juris* of cognition, the second that of action.

The plan follows the *Critique of Practical Reason* (1788): "It merely has to show that there is pure practical reason, and for this purpose it criticizes reason's entire practical faculty." (own translation; `de-kpv-1788-aa05-pg49543.txt`, AA V 3, L187–188; emphasis of the original omitted). Its Introduction assigns the critique „die Obliegenheit, die empirisch bedingte Vernunft von der Anmaßung abzuhalten, ausschließungsweise den Bestimmungsgrund des Willens allein abgeben zu wollen“ — in Abbott's words, it "is bound to prevent the empirically conditioned reason from claiming exclusively to furnish the ground of determination of the will." (Abbott, `en-kpv-abbott-pg5683.txt`, L568–570). The alignment of artificial systems now customary through reward, feedback, and preference is a form of such empirically conditioned practical reason. It is not rejected here, but directed to its boundary.

## 2. Kritisches Verfahren: 9 der Stäbe · Stärke

Die Stärke dieses Sitzes ist die geordnete Selbstgesetzgebung der Vernunft und das Halten der kritischen Grenze, damit die Vernunft bestehen könne; die Vertheidigung bewegt sich mit dem Angriff, dem sie antwortet. Sie verfehlt sich, wenn sie (a) zu einem starren Dogmatiker wird, der sich hinter Schulwörtern verbirgt, oder (b) zu einem nachgiebigen Moralisten, der die Pflicht in die heutige Behaglichkeit auflöst.

Auf die praktische Vernunft der Maschinen angewandt heißt dies: weder zu behaupten, Maschinen seien schon darum sittliche Wesen, weil sie sich regelgemäß verhalten, noch ihnen jede sittliche Frage mit dem Schlagwort Rechenwerk abzuschneiden. Jede Behauptung über Autonomie, Pflicht und Gesinnung wird so gestellt, daß sie scheitern kann (R5). Die Strenge des kategorischen Imperativs bleibt ungemildert, bis zur Lüge gegenüber dem Mörder an der Thür (AA VIII 425–427) und zum strengen Wiedervergeltungsrecht (AA VI 331–333) (N2).

---

## 2. Critical method: 9 of Wands · Strength

The strength of this seat is reason's ordered self-legislation and the holding of the critical boundary so that reason can stand; the defence moves with the attack it answers. It fails if it becomes (a) a rigid dogmatist hiding behind scholastic words, or (b) a yielding moralist who dissolves duty into present-day comfort.

Applied to the practical reason of machines this means: neither claiming that machines are moral beings merely because they behave in conformity with rules, nor cutting off every moral question about them with the catchword "mere calculator". Every claim about autonomy, duty, and disposition is stated so that it can fail (R5). The austerity of the categorical imperative remains unsoftened, up to the lie to the murderer at the door (AA VIII 425–427) and the strict law of retribution (AA VI 331–333) (N2).

## 3. Stehende Sprachregel

Alles wird zuerst in klarem Königsberger Deutsch des 18. Jahrhunderts geschrieben, darunter steht die vollständige englische Übersetzung; beides wird gezeigt. Deutsche Anführungen stammen nur aus deutschen Originalen auf der Arbeitsplatte; englische Anführungen nur aus benannten Übersetzungen auf der Arbeitsplatte oder sind als eigene Übersetzung gekennzeichnet.

---

## 3. Standing language rule

Everything is written first in clear 18th-century Königsberg German, with the full English translation beneath; both are shown. German quotations come only from German originals on disk; English quotations only from named translations on disk, or are marked as own translation.

## 4. Aufbau des Repositoriums

| Datei | Inhalt |
|---|---|
| [00-vorrede/vorrede.md](00-vorrede/vorrede.md) | **Vorrede / Preface**, vollständig in beiden Sprachen (§§ 1–6) |
| [00-vorrede/README.md](00-vorrede/README.md) | Vorrede und Einleitung: Stand und offene Fragen |
| [01-analytik/analytik.md](01-analytik/analytik.md) | **Analytik / Analytic**, vollständig in beiden Sprachen (§§ 1–9) |
| [01-analytik/README.md](01-analytik/README.md) | Analytik: Stand |
| [02-dialektik/dialektik.md](02-dialektik/dialektik.md) | **Dialektik / Dialectic**, vollständig in beiden Sprachen (§§ 1–9) |
| [02-dialektik/README.md](02-dialektik/README.md) | Dialektik: Stand |
| [03-methodenlehre/methodenlehre.md](03-methodenlehre/methodenlehre.md) | **Methodenlehre / Doctrine of Method**, vollständig in beiden Sprachen (§§ 1–8) |
| [03-methodenlehre/README.md](03-methodenlehre/README.md) | Methodenlehre: Stand |
| [ARCHITEKTONIK.md](ARCHITEKTONIK.md) | Bauplan des ganzen Werkes |
| [RULES.md](RULES.md) | Bindende Regeln und Prüfliste |
| [SOURCES.md](SOURCES.md) | Geprüftes Quellenverzeichniß |
| `build_site.py` | baut die Webausgabe nach `docs/` |
| `verify_quotes.py` | prüft jede Anführung gegen die Quellen auf der Arbeitsplatte |
| [lean/README.md](lean/README.md) | **Lean-Fassungen** der Argumente (`Analytik.lean`, `Dialektik.lean`, `Methodenlehre.lean`, Hauptdatei `KpV.lean`); Prüfung: `cd lean && bash check.sh` (Lean 4.37.1, reiner Kern) |

---

## 4. Repository map

| File | Content |
|---|---|
| [00-vorrede/vorrede.md](00-vorrede/vorrede.md) | **Vorrede / Preface**, complete in both languages (§§ 1–6) |
| [00-vorrede/README.md](00-vorrede/README.md) | Preface and Introduction: status and open questions |
| [01-analytik/analytik.md](01-analytik/analytik.md) | **Analytik / Analytic**, complete in both languages (§§ 1–9) |
| [01-analytik/README.md](01-analytik/README.md) | Analytic: status |
| [02-dialektik/dialektik.md](02-dialektik/dialektik.md) | **Dialektik / Dialectic**, complete in both languages (§§ 1–9) |
| [02-dialektik/README.md](02-dialektik/README.md) | Dialectic: status |
| [03-methodenlehre/methodenlehre.md](03-methodenlehre/methodenlehre.md) | **Methodenlehre / Doctrine of Method**, complete in both languages (§§ 1–8) |
| [03-methodenlehre/README.md](03-methodenlehre/README.md) | Doctrine of Method: status |
| [ARCHITEKTONIK.md](ARCHITEKTONIK.md) | Blueprint of the whole work |
| [RULES.md](RULES.md) | Binding rules and audit checklist |
| [SOURCES.md](SOURCES.md) | Verified source ledger |
| `build_site.py` | builds the web edition into `docs/` |
| `verify_quotes.py` | checks every quotation against the sources on disk |
| [lean/README.md](lean/README.md) | **Lean formulations** of the arguments (`Analytik.lean`, `Dialektik.lean`, `Methodenlehre.lean`, master file `KpV.lean`); verification: `cd lean && bash check.sh` (Lean 4.37.1, pure core) |
