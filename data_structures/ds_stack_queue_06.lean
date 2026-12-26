/-! # ds_stack_queue_06
Verified functional stack and two-list queue invariants module #6.
-/
structure Queue_6 (α : Type) where
  front : List α
  back : List α

def toList_6 {α : Type} (q : Queue_6 α) : List α := q.front ++ q.back.reverse
def enq_6 {α : Type} (q : Queue_6 α) (x : α) : Queue_6 α := ⟨q.front, x :: q.back⟩
def qLen_6 {α : Type} (q : Queue_6 α) : Nat := q.front.length + q.back.length

theorem toList_enq_6 {α : Type} (q : Queue_6 α) (x : α) :
    toList_6 (enq_6 q x) = toList_6 q ++ [x] := by
  simp [toList_6, enq_6, List.reverse_cons, List.append_assoc]

theorem qLen_enq_6 {α : Type} (q : Queue_6 α) (x : α) :
    qLen_6 (enq_6 q x) = qLen_6 q + 1 := by
  simp [qLen_6, enq_6]
  omega

theorem qLen_eq_toList_len_6 {α : Type} (q : Queue_6 α) :
    qLen_6 q = (toList_6 q).length := by
  simp [qLen_6, toList_6, List.length_append, List.length_reverse]
