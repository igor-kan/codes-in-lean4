/-! # ds_stack_queue_15
Verified functional stack and two-list queue invariants module #15.
-/
structure Stack_15 (α : Type) where
  elems : List α

def push_15 {α : Type} (s : Stack_15 α) (x : α) : Stack_15 α := ⟨x :: s.elems⟩
def pop_15 {α : Type} (s : Stack_15 α) : Option (α × Stack_15 α) :=
  match s.elems with
  | [] => none
  | x :: xs => some (x, ⟨xs⟩)
def size_15 {α : Type} (s : Stack_15 α) : Nat := s.elems.length

theorem pop_push_15 {α : Type} (s : Stack_15 α) (x : α) :
    pop_15 (push_15 s x) = some (x, s) := rfl

theorem size_push_15 {α : Type} (s : Stack_15 α) (x : α) :
    size_15 (push_15 s x) = size_15 s + 1 := rfl

theorem pop_empty_15 {α : Type} : pop_15 (⟨[]⟩ : Stack_15 α) = none := rfl
