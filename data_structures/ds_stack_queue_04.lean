/-! # ds_stack_queue_04
Verified functional stack and two-list queue invariants module #4.
-/
structure Queue_4 (α : Type) where
  front : List α
  back : List α

def toList_4 {α : Type} (q : Queue_4 α) : List α := q.front ++ q.back.reverse
def enq_4 {α : Type} (q : Queue_4 α) (x : α) : Queue_4 α := ⟨q.front, x :: q.back⟩
def qLen_4 {α : Type} (q : Queue_4 α) : Nat := q.front.length + q.back.length

theorem toList_enq_4 {α : Type} (q : Queue_4 α) (x : α) :
    toList_4 (enq_4 q x) = toList_4 q ++ [x] := by
  simp [toList_4, enq_4, List.reverse_cons, List.append_assoc]

theorem qLen_enq_4 {α : Type} (q : Queue_4 α) (x : α) :
    qLen_4 (enq_4 q x) = qLen_4 q + 1 := by
  simp [qLen_4, enq_4]
  omega

theorem qLen_eq_toList_len_4 {α : Type} (q : Queue_4 α) :
    qLen_4 q = (toList_4 q).length := by
  simp [qLen_4, toList_4, List.length_append, List.length_reverse]
