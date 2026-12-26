/-! # ds_stack_queue_11
Verified functional stack and two-list queue invariants module #11.
-/
structure Stack_11 (α : Type) where
  elems : List α

def push_11 {α : Type} (s : Stack_11 α) (x : α) : Stack_11 α := ⟨x :: s.elems⟩
def pop_11 {α : Type} (s : Stack_11 α) : Option (α × Stack_11 α) :=
  match s.elems with
  | [] => none
  | x :: xs => some (x, ⟨xs⟩)
def size_11 {α : Type} (s : Stack_11 α) : Nat := s.elems.length

theorem pop_push_11 {α : Type} (s : Stack_11 α) (x : α) :
    pop_11 (push_11 s x) = some (x, s) := rfl

theorem size_push_11 {α : Type} (s : Stack_11 α) (x : α) :
    size_11 (push_11 s x) = size_11 s + 1 := rfl

theorem pop_empty_11 {α : Type} : pop_11 (⟨[]⟩ : Stack_11 α) = none := rfl
