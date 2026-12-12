-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Invariants.SelfReferentialQuotientFirstOccurrence

open D5.S1.Recurrence.Invariants.SelfReferentialQuotientFirstOccurrence in
theorem wishpool_solution : wishpool_target_prop := by
  have ha : a335925 = a := by
    funext index
    refine Nat.strongRecOn index ?_
    intro n ih
    cases n with
    | zero => simp only [a335925, a]
    | succ n =>
        cases n with
        | zero =>
            change a335925 1 = a 1
            rw [a335925, a]
        | succ n =>
            change a335925 (n + 2) = a (n + 2)
            have hprev := ih (n + 1) (by omega)
            have hquot := ih ((n + 1) / a (n + 1))
              (lt_of_le_of_lt (Nat.div_le_self _ _) (by omega))
            rw [a335925, a, hprev, hquot]
  have hT : a000522 = T := by
    funext r
    induction r with
    | zero => simp only [a000522, T]
    | succ r ih => rw [a000522, T, ih]
  unfold wishpool_target_prop
  rw [ha, hT]
  exact alkan_a335925
