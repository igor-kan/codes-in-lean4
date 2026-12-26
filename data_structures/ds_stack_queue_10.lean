/-! # ds_stack_queue_10
Verified functional stack and two-list queue invariants module #10.
-/
structure Queue_10 (α : Type) where
  front : List α
  back : List α

def toList_10 {α : Type} (q : Queue_10 α) : List α := q.front ++ q.back.reverse
def enq_10 {α : Type} (q : Queue_10 α) (x : α) : Queue_10 α := ⟨q.front, x :: q.back⟩
def qLen_10 {α : Type} (q : Queue_10 α) : Nat := q.front.length + q.back.length

theorem toList_enq_10 {α : Type} (q : Queue_10 α) (x : α) :
    toList_10 (enq_10 q x) = toList_10 q ++ [x] := by
  simp [toList_10, enq_10, List.reverse_cons, List.append_assoc]

theorem qLen_enq_10 {α : Type} (q : Queue_10 α) (x : α) :
    qLen_10 (enq_10 q x) = qLen_10 q + 1 := by
  simp [qLen_10, enq_10]
  omega

theorem qLen_eq_toList_len_10 {α : Type} (q : Queue_10 α) :
    qLen_10 q = (toList_10 q).length := by
  simp [qLen_10, toList_10, List.length_append, List.length_reverse]
