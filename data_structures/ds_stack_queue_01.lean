/-! # ds_stack_queue_01
Verified functional stack and two-list queue invariants module #1.
-/
structure Stack_1 (α : Type) where
  elems : List α

def push_1 {α : Type} (s : Stack_1 α) (x : α) : Stack_1 α := ⟨x :: s.elems⟩
def pop_1 {α : Type} (s : Stack_1 α) : Option (α × Stack_1 α) :=
  match s.elems with
  | [] => none
  | x :: xs => some (x, ⟨xs⟩)
def size_1 {α : Type} (s : Stack_1 α) : Nat := s.elems.length

theorem pop_push_1 {α : Type} (s : Stack_1 α) (x : α) :
    pop_1 (push_1 s x) = some (x, s) := rfl

theorem size_push_1 {α : Type} (s : Stack_1 α) (x : α) :
    size_1 (push_1 s x) = size_1 s + 1 := rfl

theorem pop_empty_1 {α : Type} : pop_1 (⟨[]⟩ : Stack_1 α) = none := rfl
