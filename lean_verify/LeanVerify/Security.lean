import LeanVerify.Invariants
namespace LeanVerify
theorem documentverification999_curve_price_nonzero (supply : Nat) :
    documentverification999CurvePrice supply > 0 := by
  unfold documentverification999CurvePrice documentverification999InitialPrice
  omega

theorem documentverification999_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : documentverification999Disburse st caller amt = none := by
  simp [documentverification999Disburse, hAuth]

theorem documentverification999_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : documentverification999Disburse st caller amt = none := by
  unfold documentverification999Disburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
