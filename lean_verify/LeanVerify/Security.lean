import LeanVerify.Invariants
namespace LeanVerify
theorem william_gilbert_ai_curve_price_nonzero (supply : Nat) :
    william_gilbert_aiCurvePrice supply > 0 := by
  unfold william_gilbert_aiCurvePrice william_gilbert_aiInitialPrice
  omega

theorem william_gilbert_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : william_gilbert_aiDisburse st caller amt = none := by
  simp [william_gilbert_aiDisburse, hAuth]

theorem william_gilbert_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : william_gilbert_aiDisburse st caller amt = none := by
  unfold william_gilbert_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
