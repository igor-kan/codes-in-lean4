/-! # ds_stack_queue_03
Verified functional stack and two-list queue invariants module #3.
-/
structure Stack_3 (α : Type) where
  elems : List α

def push_3 {α : Type} (s : Stack_3 α) (x : α) : Stack_3 α := ⟨x :: s.elems⟩
def pop_3 {α : Type} (s : Stack_3 α) : Option (α × Stack_3 α) :=
  match s.elems with
  | [] => none
  | x :: xs => some (x, ⟨xs⟩)
def size_3 {α : Type} (s : Stack_3 α) : Nat := s.elems.length

theorem pop_push_3 {α : Type} (s : Stack_3 α) (x : α) :
    pop_3 (push_3 s x) = some (x, s) := rfl

theorem size_push_3 {α : Type} (s : Stack_3 α) (x : α) :
    size_3 (push_3 s x) = size_3 s + 1 := rfl

theorem pop_empty_3 {α : Type} : pop_3 (⟨[]⟩ : Stack_3 α) = none := rfl
