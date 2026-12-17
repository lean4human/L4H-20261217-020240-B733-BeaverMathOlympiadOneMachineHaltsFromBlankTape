import Mathlib

inductive BB6State where
  | A | B | C | D | E | F

inductive BB6Direction where
  | left | right

structure BB6Configuration where
  state : BB6State
  head : Int
  tape : Int → Bool

-- Rows are states A through F. The read symbols false and true represent 0 and 1.
-- Each defined entry gives the symbol to write, the direction, and the next state.
def bb6Instruction : BB6State → Bool → Option (Bool × BB6Direction × BB6State)
  | .A, false => some (true, .right, .B)
  | .A, true => some (true, .right, .E)
  | .B, false => some (true, .left, .C)
  | .B, true => some (false, .right, .A)
  | .C, false => some (false, .right, .D)
  | .C, true => some (true, .left, .B)
  | .D, false => none
  | .D, true => some (true, .right, .C)
  | .E, false => some (true, .left, .F)
  | .E, true => some (true, .right, .E)
  | .F, false => some (false, .left, .B)
  | .F, true => some (false, .left, .E)

-- Read and write at the current head, then move one cell and change state.
def bb6Step (c : BB6Configuration) : Option BB6Configuration :=
  match bb6Instruction c.state (c.tape c.head) with
  | none => none
  | some (symbol, direction, nextState) =>
    let nextHead := match direction with
      | .left => c.head - 1
      | .right => c.head + 1
    some {
      state := nextState
      head := nextHead
      tape := fun i => if i = c.head then symbol else c.tape i
    }

-- The tape is zero at every integer position. The initial head is at cell zero.
-- An undefined instruction uses one attempted step. The result then stays none.
def bb6Run : Nat → Option BB6Configuration
  | 0 => some { state := .A, head := 0, tape := fun _ => false }
  | n + 1 => (bb6Run n).bind bb6Step

-- The first n with result none is the halting time, including the final attempt.
def wishpool_target_prop : Prop :=
  ∃ n : Nat, bb6Run n = none
