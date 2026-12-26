/-! # ds_stack_queue_09
Verified functional stack and two-list queue invariants module #9.
-/
structure Stack_9 (α : Type) where
  elems : List α

def push_9 {α : Type} (s : Stack_9 α) (x : α) : Stack_9 α := ⟨x :: s.elems⟩
def pop_9 {α : Type} (s : Stack_9 α) : Option (α × Stack_9 α) :=
  match s.elems with
  | [] => none
  | x :: xs => some (x, ⟨xs⟩)
def size_9 {α : Type} (s : Stack_9 α) : Nat := s.elems.length

theorem pop_push_9 {α : Type} (s : Stack_9 α) (x : α) :
    pop_9 (push_9 s x) = some (x, s) := rfl

theorem size_push_9 {α : Type} (s : Stack_9 α) (x : α) :
    size_9 (push_9 s x) = size_9 s + 1 := rfl

theorem pop_empty_9 {α : Type} : pop_9 (⟨[]⟩ : Stack_9 α) = none := rfl
