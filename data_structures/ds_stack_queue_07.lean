/-! # ds_stack_queue_07
Verified functional stack and two-list queue invariants module #7.
-/
structure Stack_7 (α : Type) where
  elems : List α

def push_7 {α : Type} (s : Stack_7 α) (x : α) : Stack_7 α := ⟨x :: s.elems⟩
def pop_7 {α : Type} (s : Stack_7 α) : Option (α × Stack_7 α) :=
  match s.elems with
  | [] => none
  | x :: xs => some (x, ⟨xs⟩)
def size_7 {α : Type} (s : Stack_7 α) : Nat := s.elems.length

theorem pop_push_7 {α : Type} (s : Stack_7 α) (x : α) :
    pop_7 (push_7 s x) = some (x, s) := rfl

theorem size_push_7 {α : Type} (s : Stack_7 α) (x : α) :
    size_7 (push_7 s x) = size_7 s + 1 := rfl

theorem pop_empty_7 {α : Type} : pop_7 (⟨[]⟩ : Stack_7 α) = none := rfl
