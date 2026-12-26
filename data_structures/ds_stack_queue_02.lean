/-! # ds_stack_queue_02
Verified functional stack and two-list queue invariants module #2.
-/
structure Queue_2 (α : Type) where
  front : List α
  back : List α

def toList_2 {α : Type} (q : Queue_2 α) : List α := q.front ++ q.back.reverse
def enq_2 {α : Type} (q : Queue_2 α) (x : α) : Queue_2 α := ⟨q.front, x :: q.back⟩
def qLen_2 {α : Type} (q : Queue_2 α) : Nat := q.front.length + q.back.length

theorem toList_enq_2 {α : Type} (q : Queue_2 α) (x : α) :
    toList_2 (enq_2 q x) = toList_2 q ++ [x] := by
  simp [toList_2, enq_2, List.reverse_cons, List.append_assoc]

theorem qLen_enq_2 {α : Type} (q : Queue_2 α) (x : α) :
    qLen_2 (enq_2 q x) = qLen_2 q + 1 := by
  simp [qLen_2, enq_2]
  omega

theorem qLen_eq_toList_len_2 {α : Type} (q : Queue_2 α) :
    qLen_2 q = (toList_2 q).length := by
  simp [qLen_2, toList_2, List.length_append, List.length_reverse]
