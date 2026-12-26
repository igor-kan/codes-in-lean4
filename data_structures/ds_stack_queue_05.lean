/-! # ds_stack_queue_05
Verified functional stack and two-list queue invariants module #5.
-/
structure Stack_5 (α : Type) where
  elems : List α

def push_5 {α : Type} (s : Stack_5 α) (x : α) : Stack_5 α := ⟨x :: s.elems⟩
def pop_5 {α : Type} (s : Stack_5 α) : Option (α × Stack_5 α) :=
  match s.elems with
  | [] => none
  | x :: xs => some (x, ⟨xs⟩)
def size_5 {α : Type} (s : Stack_5 α) : Nat := s.elems.length

theorem pop_push_5 {α : Type} (s : Stack_5 α) (x : α) :
    pop_5 (push_5 s x) = some (x, s) := rfl

theorem size_push_5 {α : Type} (s : Stack_5 α) (x : α) :
    size_5 (push_5 s x) = size_5 s + 1 := rfl

theorem pop_empty_5 {α : Type} : pop_5 (⟨[]⟩ : Stack_5 α) = none := rfl
