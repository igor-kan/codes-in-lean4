/-! # ds_stack_queue_08
Verified functional stack and two-list queue invariants module #8.
-/
structure Queue_8 (α : Type) where
  front : List α
  back : List α

def toList_8 {α : Type} (q : Queue_8 α) : List α := q.front ++ q.back.reverse
def enq_8 {α : Type} (q : Queue_8 α) (x : α) : Queue_8 α := ⟨q.front, x :: q.back⟩
def qLen_8 {α : Type} (q : Queue_8 α) : Nat := q.front.length + q.back.length

theorem toList_enq_8 {α : Type} (q : Queue_8 α) (x : α) :
    toList_8 (enq_8 q x) = toList_8 q ++ [x] := by
  simp [toList_8, enq_8, List.reverse_cons, List.append_assoc]

theorem qLen_enq_8 {α : Type} (q : Queue_8 α) (x : α) :
    qLen_8 (enq_8 q x) = qLen_8 q + 1 := by
  simp [qLen_8, enq_8]
  omega

theorem qLen_eq_toList_len_8 {α : Type} (q : Queue_8 α) :
    qLen_8 q = (toList_8 q).length := by
  simp [qLen_8, toList_8, List.length_append, List.length_reverse]
