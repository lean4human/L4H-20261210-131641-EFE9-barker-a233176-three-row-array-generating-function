-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233176Ladder

open D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233176Ladder (a result)

private theorem a233176_count_eq (n : ℕ) : HardinA233176Target.a n = a n := by
  unfold HardinA233176Target.a a
  apply congrArg Finset.card
  ext A
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, a233176_count_eq] using result
