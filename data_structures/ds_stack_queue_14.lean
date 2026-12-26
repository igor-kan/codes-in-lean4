/-! # ds_stack_queue_14
Verified functional stack and two-list queue invariants module #14.
-/
structure Queue_14 (α : Type) where
  front : List α
  back : List α

def toList_14 {α : Type} (q : Queue_14 α) : List α := q.front ++ q.back.reverse
def enq_14 {α : Type} (q : Queue_14 α) (x : α) : Queue_14 α := ⟨q.front, x :: q.back⟩
def qLen_14 {α : Type} (q : Queue_14 α) : Nat := q.front.length + q.back.length

theorem toList_enq_14 {α : Type} (q : Queue_14 α) (x : α) :
    toList_14 (enq_14 q x) = toList_14 q ++ [x] := by
  simp [toList_14, enq_14, List.reverse_cons, List.append_assoc]

theorem qLen_enq_14 {α : Type} (q : Queue_14 α) (x : α) :
    qLen_14 (enq_14 q x) = qLen_14 q + 1 := by
  simp [qLen_14, enq_14]
  omega

theorem qLen_eq_toList_len_14 {α : Type} (q : Queue_14 α) :
    qLen_14 q = (toList_14 q).length := by
  simp [qLen_14, toList_14, List.length_append, List.length_reverse]
