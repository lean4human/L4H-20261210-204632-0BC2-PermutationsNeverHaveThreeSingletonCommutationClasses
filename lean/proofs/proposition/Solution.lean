-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Words.Permutations.Mamede.SingletonCount

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n _hn σ
  exact D5.S1.Words.Permutations.Mamede.SingletonCount.singleton_commutation_class_count n σ
