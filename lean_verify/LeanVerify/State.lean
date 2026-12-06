import LeanVerify.Types
namespace LeanVerify
structure ReserveState where
  initialized : Bool
  authority : Nat
  totalSupply : Nat
  reserveLamports : Nat
  deriving Repr, DecidableEq
end LeanVerify
