/-! # ds_stack_queue_13
Verified functional stack and two-list queue invariants module #13.
-/
structure Stack_13 (α : Type) where
  elems : List α

def push_13 {α : Type} (s : Stack_13 α) (x : α) : Stack_13 α := ⟨x :: s.elems⟩
def pop_13 {α : Type} (s : Stack_13 α) : Option (α × Stack_13 α) :=
  match s.elems with
  | [] => none
  | x :: xs => some (x, ⟨xs⟩)
def size_13 {α : Type} (s : Stack_13 α) : Nat := s.elems.length

theorem pop_push_13 {α : Type} (s : Stack_13 α) (x : α) :
    pop_13 (push_13 s x) = some (x, s) := rfl

theorem size_push_13 {α : Type} (s : Stack_13 α) (x : α) :
    size_13 (push_13 s x) = size_13 s + 1 := rfl

theorem pop_empty_13 {α : Type} : pop_13 (⟨[]⟩ : Stack_13 α) = none := rfl
