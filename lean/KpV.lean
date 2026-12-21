/-
  KpV.lean — master file: imports every Lean module of
  "Kritik der praktischen Vernunft für künstliche Intelligenz".

  Check (Lean 4.37.1, core only):
    cd lean
    /home/box/.elan/bin/lean -o Analytik.olean Analytik.lean
    /home/box/.elan/bin/lean -o Dialektik.olean Dialektik.lean
    /home/box/.elan/bin/lean -o Methodenlehre.olean Methodenlehre.lean
    LEAN_PATH=. /home/box/.elan/bin/lean KpV.lean
  Or simply:  cd lean && bash check.sh
-/
import Analytik
import Dialektik
import Methodenlehre

#print axioms KpV.Analytik.reciprocity
#print axioms KpV.Dialektik.postulate_does_not_yield_knowledge
#print axioms KpV.Methodenlehre.no_output_only_test_decides_morality
