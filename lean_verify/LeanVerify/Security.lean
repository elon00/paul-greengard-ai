import LeanVerify.Invariants
namespace LeanVerify
theorem paul_greengard_ai_curve_price_nonzero (supply : Nat) :
    paul_greengard_aiCurvePrice supply > 0 := by
  unfold paul_greengard_aiCurvePrice paul_greengard_aiInitialPrice
  omega

theorem paul_greengard_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : paul_greengard_aiDisburse st caller amt = none := by
  simp [paul_greengard_aiDisburse, hAuth]

theorem paul_greengard_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : paul_greengard_aiDisburse st caller amt = none := by
  unfold paul_greengard_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
