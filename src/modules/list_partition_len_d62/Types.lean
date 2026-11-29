namespace PartLen.Types
structure PartitionSpec where
  predicateTag : Nat
  sourceLength : Nat
def moduleSlug : String := "list_partition_len_d62"
theorem moduleSlug_nonempty : moduleSlug != "" := by decide
end PartLen.Types
