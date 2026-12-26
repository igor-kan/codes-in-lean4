/-! # ds_stack_queue_12
Verified functional stack and two-list queue invariants module #12.
-/
structure Queue_12 (α : Type) where
  front : List α
  back : List α

def toList_12 {α : Type} (q : Queue_12 α) : List α := q.front ++ q.back.reverse
def enq_12 {α : Type} (q : Queue_12 α) (x : α) : Queue_12 α := ⟨q.front, x :: q.back⟩
def qLen_12 {α : Type} (q : Queue_12 α) : Nat := q.front.length + q.back.length

theorem toList_enq_12 {α : Type} (q : Queue_12 α) (x : α) :
    toList_12 (enq_12 q x) = toList_12 q ++ [x] := by
  simp [toList_12, enq_12, List.reverse_cons, List.append_assoc]

theorem qLen_enq_12 {α : Type} (q : Queue_12 α) (x : α) :
    qLen_12 (enq_12 q x) = qLen_12 q + 1 := by
  simp [qLen_12, enq_12]
  omega

theorem qLen_eq_toList_len_12 {α : Type} (q : Queue_12 α) :
    qLen_12 q = (toList_12 q).length := by
  simp [qLen_12, toList_12, List.length_append, List.length_reverse]
