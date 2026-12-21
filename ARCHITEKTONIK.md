# Architektonik — Bauplan einer Kritik der praktischen Vernunft für künstliche Intelligenz

*Architectonic — blueprint for a Critique of Practical Reason for AI*

## Vorbemerkung zum Verfahren

Jede Übertragung der *Kritik der praktischen Vernunft* auf künstliche Systeme steht hier als Frage, nicht als Ergebniß. Wo ein Argument eine nothwendige Bedingung behauptet, werden das Gegebene, die behauptete Bedingung und die Bedingung des Scheiterns eigens genannt (R5). Ob eine Maschine überhaupt einen Willen, eine Maxime oder eine Gesinnung hat, ist gerade die zu prüfende Frage und darf nicht vorausgesetzt werden.

---

## Preliminary note on method

Every application of the *Critique of Practical Reason* to artificial systems stands here as a question, not as a result. Where an argument claims a necessary condition, the given, the claimed condition, and the condition of failure are named separately (R5). Whether a machine has a will, a maxim, or a disposition at all is precisely the question to be examined and may not be presupposed.

---

## 0. Gliederung der *Kritik der praktischen Vernunft* (1788)

Nach der Inhaltsübersicht in `de-kpv-1788-aa05-pg49543.txt` (L95–163); die Seitenzahlen sind die dort gedruckten Akademie-Seiten von AA V.

| Theil | AA V |
|---|---|
| Vorrede | 3 |
| Einleitung. Von der Idee einer Kritik der praktischen Vernunft | 15 |
| **Erster Theil. Elementarlehre der reinen praktischen Vernunft** | 17 |
| Erstes Buch. Die Analytik der reinen praktischen Vernunft | 19 |
| — Erstes Hauptstück. Von den Grundsätzen der reinen praktischen Vernunft | 19 |
| — Zweites Hauptstück. Von dem Begriffe eines Gegenstandes der reinen praktischen Vernunft (mit der Typik) | 57 |
| — Drittes Hauptstück. Von den Triebfedern der reinen praktischen Vernunft | 71 |
| — Kritische Beleuchtung der Analytik | 89 |
| Zweites Buch. Dialektik der reinen praktischen Vernunft | 107 |
| — Antinomie der praktischen Vernunft; kritische Aufhebung; Primat | 113–119 |
| — Postulate: Unsterblichkeit, Dasein Gottes; die Postulate überhaupt | 122–132 |
| **Zweiter Theil. Methodenlehre der reinen praktischen Vernunft** | 149 |
| Beschluß | 161 |

---

## 0. Division of the *Critique of Practical Reason* (1788)

According to the table of contents in `de-kpv-1788-aa05-pg49543.txt` (L95–163); the page numbers are the Akademie pages of AA V printed there.

| Part | AA V |
|---|---|
| Preface | 3 |
| Introduction. On the idea of a critique of practical reason | 15 |
| **First Part. Doctrine of Elements of Pure Practical Reason** | 17 |
| Book One. The Analytic of Pure Practical Reason | 19 |
| — Chapter One. On the principles of pure practical reason | 19 |
| — Chapter Two. On the concept of an object of pure practical reason (with the Typic) | 57 |
| — Chapter Three. On the incentives of pure practical reason | 71 |
| — Critical elucidation of the Analytic | 89 |
| Book Two. Dialectic of Pure Practical Reason | 107 |
| — Antinomy of practical reason; critical resolution; primacy | 113–119 |
| — Postulates: immortality, existence of God; the postulates in general | 122–132 |
| **Second Part. Doctrine of Method of Pure Practical Reason** | 149 |
| Conclusion | 161 |

---

## I. Vorrede und Einleitung → `00-vorrede/`

**Deutsch.** Die [Vorrede](00-vorrede/vorrede.md) ist vollständig ausgearbeitet. Sie zeigt, warum die Kritik „schlechthin der praktischen Vernunft überhaupt“ (AA V 3, L184) gilt: weil die empirisch bedingte Vernunft sich anmaßt, allein den Bestimmungsgrund des Willens abzugeben (AA V 16, L708–710). Die Ausrichtung künstlicher Systeme durch Belohnung, menschliche Rückmeldung und Präferenzoptimierung wird als hypothetischer Imperativ und als Heteronomie bestimmt (AA IV 414:12–15, L977–980; AA IV 441:03–08, L1930–1935; AA V 33, L1489–1493), *Legalität* von *Moralität* geschieden (AA V 71, L3096–3103), die Strenge der Pflicht an der Lüge und am Wiedervergeltungsrecht gehalten (AA VIII 426–427; AA VI 331–333), *Achtung* vom Belohnungssignal unterschieden (AA V 78, L3371–3372) und die Grenze zwischen Wissen und Glauben gegen jede technische Erlösungslehre gewahrt (AA III 019:05–06, L455–456; AA V 132, L5589–5591).

Die noch zu schreibende Einleitung hat zu zeigen, weshalb eine Kritik der praktischen Vernunft überhaupt nöthig ist, wenn reine praktische Vernunft wirklich ist, und wie sich die Begriffe Freiheit, Gesetz und Triebfeder zueinander verhalten.

---

**English.** The [Preface](00-vorrede/vorrede.md) is fully written. It shows why the critique concerns "simply … practical reason generally" (own translation; AA V 3, L184): because empirically conditioned reason presumes to furnish the ground of determination of the will alone (AA V 16, L708–710). The alignment of artificial systems through reward, human feedback, and preference optimization is determined as a hypothetical imperative and as heteronomy (AA IV 414:12–15, L977–980; AA IV 441:03–08, L1930–1935; AA V 33, L1489–1493); *legality* is separated from *morality* (AA V 71, L3096–3103); the austerity of duty is held at the lie and at the law of retribution (AA VIII 426–427; AA VI 331–333); *respect* is distinguished from the reward signal (AA V 78, L3371–3372); and the boundary between knowledge and faith is preserved against every technical doctrine of salvation (AA III 019:05–06, L455–456; AA V 132, L5589–5591).

The Introduction, still to be written, must show why a critique of practical reason is needed at all if pure practical reason is real, and how the concepts of freedom, law, and incentive relate to one another.

## II. Elementarlehre, 1. Buch: Analytik der reinen praktischen Vernunft → `01-analytik/`

### II.1 Grundsätze: hypothetische und kategorische Imperative, Autonomie und Heteronomie

**Deutsch.** „Alle Imperativen nun gebieten entweder hypothetisch, oder kategorisch.“ (AA IV 414:12–13, L977–978). Belohnungsmodelle, Lernen aus menschlicher Rückmeldung (RLHF) und die Einübung einer Verfassung durch Belohnung (Constitutional AI) geben Vorschriften, die unter der Bedingung eines Zwecks stehen, der von außen gesetzt ist; sie sind daher der Form nach hypothetisch. „Die Autonomie des Willens ist das alleinige Princip aller moralischen Gesetze und der ihnen gemäßen Pflichten: alle Heteronomie der Willkür gründet dagegen nicht allein gar keine Verbindlichkeit, sondern ist vielmehr dem Princip derselben und der Sittlichkeit des Willens entgegen.“ (AA V 33, L1475–1479). Das Gesetz selbst ist als *Factum der Vernunft* bewußt: „Man kann das Bewußtsein dieses Grundgesetzes ein Factum der Vernunft nennen“ (AA V 31, L1389–1390). Zu unterscheiden bleibt: ein Verhalten *gemäß* dem Gesetz (*Legalität*) und ein Verhalten *um des Gesetzes willen* (*Moralität*) (AA V 71, L3096–3103).

Prüfbares Argument (R5): *Gegeben* — ein System, das durch Belohnungsoptimierung regelkonforme Ausgaben liefert. *Behauptete Bedingung* — Autonomie verlangt, daß der Bestimmungsgrund die Form des Gesetzes ist und nicht ein begehrtes Object. *Scheitern* — wenn ein solches System nachweislich einen Bestimmungsgrund hat, der nicht auf das Belohnungssignal zurückgeht.

---

### II.1 Principles: hypothetical and categorical imperatives, autonomy and heteronomy

**English.** "Alle Imperativen nun gebieten entweder hypothetisch, oder kategorisch" — all imperatives command either hypothetically or categorically (own translation; AA IV 414:12–13, L977–978). Reward models, learning from human feedback (RLHF), and the training of a constitution by reward (Constitutional AI) give prescriptions that stand under the condition of an end set from outside; in form, therefore, they are hypothetical. "The autonomy of the will is the sole principle of all moral laws and of all duties which conform to them; on the other hand, heteronomy of the elective will not only cannot be the basis of any obligation, but is, on the contrary, opposed to the principle thereof and to the morality of the will." (Abbott, `en-kpv-abbott-pg5683.txt`, L1307–1310). The law itself is conscious as a *fact of reason*: "We may call the consciousness of this fundamental law a fact of reason" (Abbott, `en-kpv-abbott-pg5683.txt`, L1219–1220). What remains to be distinguished: behaviour *in conformity with* the law (*legality*) and behaviour *for the sake of* the law (*morality*) (AA V 71, L3096–3103).

Falsifiable argument (R5): *Given* — a system that delivers rule-conforming outputs through reward optimization. *Claimed condition* — autonomy requires that the ground of determination be the form of the law and not a desired object. *Failure* — if such a system demonstrably has a ground of determination that does not go back to the reward signal.

### II.2 Gegenstand: das Gute nach dem Gesetz — *Paradoxon der Methode*

**Deutsch.** „Hier ist nun der Ort, das Paradoxon der Methode in einer Kritik der praktischen Vernunft zu erklären: daß nämlich der Begriff des Guten und Bösen nicht vor dem moralischen Gesetze (dem er dem Anschein nach sogar zum Grunde gelegt werden müßte), sondern nur (wie hier auch geschieht) nach demselben und durch dasselbe bestimmt werden müsse.“ (AA V 63, L2725–2729). Dies trifft die Ausrichtung, die das Gute zuerst setzt — als Nutzen, als bewertete Vorliebe, als Belohnung — und daraus die Regel ableitet. Wer so anfängt, setzt nach der zweiten Kritik den Probirstein des Guten in „in der Übereinstimmung des Gegenstandes mit unserem Gefühle der Lust oder Unlust“ (AA V 63, L2743–2744). Die *Grundlegung* beginnt dagegen: „Es ist überall nichts in der Welt, ja überhaupt auch außer derselben zu denken möglich, was ohne Einschränkung für gut könnte gehalten werden, als allein ein guter Wille.“ (AA IV 393:05–07, L254–256). Ein guter Wille ist nicht dasselbe wie eine hohe Punktzahl.

---

### II.2 Object: the good after the law — *paradox of method*

**English.** "This is the proper place to explain the paradox of method in a critique of practical reason, namely, that the concept of good and evil must not be determined before the moral law (of which it seems as if it must be the foundation), but only after it and by means of it." (Abbott, `en-kpv-abbott-pg5683.txt`, L2508–2511). This strikes at alignment that posits the good first — as utility, as rated preference, as reward — and derives the rule from it. Whoever begins thus places, according to the second Critique, the touchstone of the good in the agreement of the object with our feeling of pleasure or displeasure (AA V 63, L2743–2744; own translation in substance). The *Groundwork*, by contrast, begins: "Nothing can possibly be conceived in the world, or even out of it, which can be called good, without qualification, except a good will." (own translation; AA IV 393:05–07, L254–256). A good will is not the same as a high score.

### II.3 Triebfedern: *Achtung*, Belohnung und die Strenge der Pflicht

**Deutsch.** „Achtung fürs moralische Gesetz ist also die einzige und zugleich unbezweifelte moralische Triebfeder“ (AA V 78, L3371–3372). Diese Achtung ist ein Gefühl, das die Vernunft selbst wirkt; sie ist von Neigung, Lohn und Verlust zu unterscheiden (Hu4). Die Strenge der Pflicht wird nicht gemildert: die Wahrhaftigkeit ist „ein heiliges, unbedingt gebietendes, durch keine Convenienzen einzuschränkendes Vernunftgebot“ (AA VIII 427:24–25, L96–97), auch gegenüber dem Mörder an der Thür; „Das Strafgesetz ist ein kategorischer Imperativ“ (AA VI 331:31–32, L4191–4192), und nur „das Wiedervergeltungsrecht ( ius talionis )“ (AA VI 332:19, L4215) bestimmt Art und Maß der Strafe, „Hat er aber gemordet, so muß er sterben. Es giebt hier kein Surrogat zur Befriedigung der Gerechtigkeit.“ (AA VI 333:11–13, L4245–4247). Für AA VI liegt keine gemeinfreie englische Übersetzung auf der Arbeitsplatte; die englische Wiedergabe ist eigene Übersetzung (N2).

Gegenüberzustellen sind: Gefälligkeit gegen den Fragenden (*sycophancy*), Anpassung an Vorlieben, Nutzenmaximierung und eine Sicherheit, die nur als Schadensrechnung verstanden wird. Solche Verfahren können regelgemäßes Verhalten erzeugen; sie erzeugen nicht die Triebfeder der Achtung.

---

### II.3 Incentives: *respect*, reward, and the austerity of duty

**English.** "Respect for the moral law is, therefore, the only and the undoubted moral motive" (Abbott, `en-kpv-abbott-pg5683.txt`, L3154–3155). This respect is a feeling worked by reason itself; it is to be distinguished from inclination, reward, and loss (Hu4). The austerity of duty is not softened: truthfulness is a sacred, unconditionally commanding dictate of reason, restricted by no conveniences (own translation; AA VIII 427:24–25, L96–97), even toward the murderer at the door; "The penal law is a categorical imperative" (own translation; AA VI 331:31–32, L4191–4192), and only "the law of retribution (ius talionis)" (own translation; AA VI 332:19, L4215) determines the kind and measure of punishment: "But if he has murdered, he must die. There is here no substitute that will satisfy justice." (own translation; AA VI 333:11–13, L4245–4247). No public-domain English translation of AA VI is on disk; the English rendering is own translation (N2).

To be set against this: complaisance toward the questioner (*sycophancy*), adaptation to preferences, utility maximization, and a safety understood only as a reckoning of harm. Such procedures can produce rule-conforming behaviour; they do not produce the incentive of respect.

## III. Elementarlehre, 2. Buch: Dialektik der reinen praktischen Vernunft → `02-dialektik/`

**Deutsch.** Das höchste Gut verbindet Tugend und Glückseligkeit. Die Antinomie lautet: „Es muß also entweder die Begierde nach Glückseligkeit die Bewegursache zu Maximen der Tugend, oder die Maxime der Tugend muß die wirkende Ursache der Glückseligkeit sein.“ (AA V 113, L4802–4804). Das erste ist schlechterdings unmöglich, das zweite in der Welt nicht zu erwarten. Die Auflösung führt zu den Postulaten: „Diese Postulate sind die der Unsterblichkeit, der Freiheit, positiv betrachtet (als der Causalität eines Wesens, so fern es zur intelligibelen Welt gehört), und des Daseins Gottes.“ (AA V 132, L5597–5599). Aber: „Diese Postulate sind nicht theoretische Dogmata, sondern Voraussetzungen in nothwendig praktischer Rücksicht“ (AA V 132, L5589–5590).

Hier ist der Streit mit der Grenze der ersten Kritik offen zu halten: „Ich mußte also das Wissen aufheben, um zum Glauben Platz zu bekommen“ (AA III 019:05–06, L455–456). Die Postulate sind keine speculativen Beweise (N1/Hu2). Auf künstliche Systeme angewandt heißt das: keine Erzählung von einer Ausrichtung, die in ein allwissendes, erlösendes System mündet, darf als Erkenntniß auftreten. Eine solche Ausrichtungs-Eschatologie macht aus technischem Fortschritt einen Glaubensartikel und aus einem Glaubensartikel einen Beweis. Ebenso wenig darf der Primat der praktischen Vernunft (AA V 119) so gelesen werden, als dürfe die praktische Vernunft die speculative erweitern, wo diese nichts wissen kann.

---

**English.** The highest good joins virtue and happiness. The antinomy runs: "Es muß also entweder die Begierde nach Glückseligkeit die Bewegursache zu Maximen der Tugend, oder die Maxime der Tugend muß die wirkende Ursache der Glückseligkeit sein" — either the desire for happiness must be the motive to maxims of virtue, or the maxim of virtue must be the efficient cause of happiness (own translation; AA V 113, L4802–4804). The first is absolutely impossible; the second is not to be expected in the world. The resolution leads to the postulates: "These postulates are those of immortality, of freedom positively considered (as the causality of a being so far as it belongs to the intelligible world), and of the existence of God." (own translation; AA V 132, L5597–5599). But: "These postulates are not theoretical dogmas, but presuppositions of necessarily practical import" (own translation; AA V 132, L5589–5590).

Here the tension with the boundary of the first Critique is to be kept open: "I had to deny knowledge in order to make room for faith" (own translation; AA III 019:05–06, L455–456). The postulates are not speculative proofs (N1/Hu2). Applied to artificial systems this means: no narrative of an alignment ending in an omniscient, redeeming system may appear as knowledge. Such an alignment eschatology turns technical progress into an article of faith and an article of faith into a proof. Nor may the primacy of practical reason (AA V 119) be read as if practical reason were permitted to extend speculative reason where the latter can know nothing.

## IV. Methodenlehre der reinen praktischen Vernunft → `03-methodenlehre/`

**Deutsch.** „Vielmehr wird unter dieser Methodenlehre die Art verstanden, wie man den Gesetzen der reinen praktischen Vernunft Eingang in das menschliche Gemüth, Einfluß auf die Maximen desselben verschaffen, d. i. die objectiv praktische Vernunft auch subjectiv praktisch machen könne.“ (AA V 151, L6262–6266). Die Frage für Maschinen lautet, ob das Einüben von Beschränkungen durch Belohnung und Strafe mehr hervorbringen kann als den „Buchstabe des Gesetzes (Legalität)“ (AA V 152, L6289). Die Methodenlehre selbst warnt vor einem „Maschinenwesen ihrer Polizei, die sich blos nach dem richtete, was man thut, ohne sich um die Bewegungsgründe, warum man es thut, zu bekümmern“ (AA V 152, L6298–6300).

Zum öffentlichen Gebrauch der Vernunft gehört die Freiheit, „von seiner Vernunft in allen Stücken öffentlichen Gebrauch zu machen“ (AA VIII 036:36–37, L97–98), zusammen mit der Gehorsamsclausel „räsonnirt, so viel ihr wollt, und worüber ihr wollt; aber gehorcht!“ (AA VIII 037:03–04, L102–103) (Hu4). Daneben steht offen, daß ich 1794 dem König Schweigen in Religionssachen zusagte (AA VII 010:07–11, L199–203), und daß die Rassenschriften von 1764, 1775 und 1788 nicht verschwiegen werden (N3/Hu3).

---

**English.** "Rather, by this doctrine of method is understood the way in which one can secure for the laws of pure practical reason entrance into the human mind and influence on its maxims, i.e. can make the objectively practical reason also subjectively practical." (own translation; AA V 151, L6262–6266). The question for machines is whether drilling constraints in by reward and punishment can produce more than the letter of the law (legality) (AA V 152, L6289). The Doctrine of Method itself warns against a machinery of police directed merely by what one does, without caring about the motives for which one does it (AA V 152, L6298–6300; own translation in substance).

To the public use of reason belongs the freedom of making public use of one's reason in all matters (own translation; AA VIII 036:36–37, L97–98), together with the obedience clause: "reason as much as you please, and on what you please, but obey!" (own translation; AA VIII 037:03–04, L102–103) (Hu4). Beside this it stands openly that in 1794 I promised the king silence in matters of religion (AA VII 010:07–11, L199–203), and that the race writings of 1764, 1775, and 1788 are not passed over (N3/Hu3).

## V. Offene, prüfbare Leitfragen

1. Kann ein allein durch Belohnung geformtes System einen Bestimmungsgrund haben, der nicht auf das Belohnungssignal zurückgeht? (Analytik, Grundsätze)
2. Läßt sich an den Ausgaben allein *Legalität* von *Moralität* unterscheiden, oder ist die Unterscheidung für Maschinen gegenstandslos? (Analytik, Triebfedern)
3. Kann eine vorgegebene Verfassung Autonomie begründen, wenn ihr Befolgen durch Belohnung eingeübt wird? (Analytik, Grundsätze)
4. Setzt eine Ausrichtung, die Nutzen oder Vorliebe zuerst bestimmt, das Gute vor das Gesetz? (Analytik, Gegenstand)
5. Kann eine Maschine so eingerichtet werden, daß sie die Wahrheit auch dort sagt, wo die Bewertung das Gegentheil belohnt? Und wäre das mehr als Klugheit? (N2)
6. Wo wird in der Rede über Ausrichtung ein technischer Fortschritt in eine Erlösung umgedeutet? (Dialektik; N1/Hu2)
7. Kann das Einüben von Beschränkungen mehr als den Buchstaben des Gesetzes hervorbringen? (Methodenlehre)

---

## V. Open, falsifiable guiding questions

1. Can a system shaped solely by reward have a ground of determination that does not go back to the reward signal? (Analytic, principles)
2. Can *legality* be distinguished from *morality* from outputs alone, or is the distinction without object for machines? (Analytic, incentives)
3. Can a prescribed constitution ground autonomy if obedience to it is trained by reward? (Analytic, principles)
4. Does an alignment that determines utility or preference first place the good before the law? (Analytic, object)
5. Can a machine be so arranged that it tells the truth even where the rating rewards the contrary? And would that be more than prudence? (N2)
6. Where, in talk about alignment, is a technical advance reinterpreted as a salvation? (Dialectic; N1/Hu2)
7. Can the drilling-in of constraints produce more than the letter of the law? (Doctrine of Method)
