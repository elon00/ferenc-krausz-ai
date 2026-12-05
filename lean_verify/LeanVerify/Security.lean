import LeanVerify.Invariants
namespace LeanVerify
theorem ferenc_krausz_ai_curve_price_nonzero (supply : Nat) :
    ferenc_krausz_aiCurvePrice supply > 0 := by
  unfold ferenc_krausz_aiCurvePrice ferenc_krausz_aiInitialPrice
  omega

theorem ferenc_krausz_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : ferenc_krausz_aiDisburse st caller amt = none := by
  simp [ferenc_krausz_aiDisburse, hAuth]

theorem ferenc_krausz_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : ferenc_krausz_aiDisburse st caller amt = none := by
  unfold ferenc_krausz_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
