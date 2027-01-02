import Book.Ord
open Book

namespace BookCheck

/-! ### 1.5 序数算术的算例 -/
example : add o1 ω = ω := by native_decide
example : add (add ω o1) ω = termOf o1 2 := by native_decide
example : mul (termOf o1 2) (termOf o1 2) = termOf (ofNat 2) 2 := by native_decide  -- (ω·2)²=ω²·2
example : mul (add ω o1) (ofNat 2) = add (termOf o1 2) o1 := by native_decide -- (ω+1)·2=ω·2+1
example : mul (add ω o1) ω = termOf (ofNat 2) 1 := by native_decide         -- (ω+1)·ω=ω²

-- 习题 1.10.4 的乘加部分（幂部分用 mul 展开验证）
example : mul (add (termOf (ofNat 2) 1) ω) ω = termOf (ofNat 3) 1 := by native_decide -- (7) (ω²+ω)·ω=ω³
example : mul (add (termOf (ofNat 2) 1) ω) ωω = termOf (add (ofNat 2) ω) 1 := by native_decide
example : mul (add ω (ofNat 3)) (add ω (ofNat 2)) = add (termOf (ofNat 2) 1) (add (termOf o1 2) (ofNat 3)) := by native_decide -- (8)

/-! ### 1.8 FGH / Hardy / 慢增长 数值表 -/
#eval F (EO.lt o0) 5      -- 6
#eval F (EO.lt o1) 5      -- 10
#eval F (EO.lt (ofNat 2)) 5   -- 160
#eval F (EO.lt (ofNat 3)) 2   -- 2048
#eval F (EO.lt ω) 2           -- 8

example : F (EO.lt (ofNat 0)) 5 = 6 := by native_decide
example : F (EO.lt o1) 5 = 10 := by native_decide
example : F (EO.lt (ofNat 2)) 2 = 8 := by native_decide
example : F (EO.lt (ofNat 2)) 3 = 24 := by native_decide
example : F (EO.lt (ofNat 2)) 5 = 160 := by native_decide
example : F (EO.lt (ofNat 3)) 2 = 2048 := by native_decide
example : F (EO.lt ω) 2 = 8 := by native_decide
example : F (EO.lt ω) 1 = 2 := by native_decide

-- 例 1.36 / 定理 1.29：f_α = H_{ω^α}
example : H (EO.lt (omegaPow o1)) 5 = 10 := by native_decide                    -- H_ω(5) = f_1(5)
example : H (EO.lt (omegaPow (ofNat 2))) 3 = F (EO.lt (ofNat 2)) 3 := by native_decide
example : H (EO.lt (omegaPow (ofNat 3))) 2 = 2048 := by native_decide
example : H (EO.lt (add (omegaPow (ofNat 2)) (add ω o1))) 5 = 49152 := by native_decide
example : G (EO.lt (add (omegaPow (ofNat 2)) (add ω o1))) 5 = 31 := by native_decide
example : G (EO.lt ω) 7 = 7 := by native_decide
example : G (EO.lt ωω) 3 = 27 := by native_decide
example : G EO.eps 2 = 4 := by native_decide

-- 定理 1.30：g_α(n) = 把 α 中每个 ω 换成 n 所得的自然数
example : G (EO.lt (add (omegaPow (ofNat 2)) (add ω o1))) 5 = natValList 5 (add (omegaPow (ofNat 2)) (add ω o1)) := by native_decide
example : G (EO.lt ωω) 7 = natValList 7 ωω := by native_decide

/-! ### 1.9.4 Goodstein 序列（例 1.43、例 2.37、习题答案） -/
example : ([good 3 0, good 3 1, good 3 2, good 3 3, good 3 4, good 3 5, good 3 6] : List Nat) = [3,3,3,2,1,0,0] := by native_decide
example : ([good 4 0, good 4 1, good 4 2, good 4 3, good 4 4, good 4 5] : List Nat) = [4,26,41,60,83,109] := by native_decide
example : ([good 5 0, good 5 1, good 5 2, good 5 3, good 5 4] : List Nat) = [5,27,255,467,775] := by native_decide
example : ([good 1 0, good 1 1] : List Nat) = [1,0] := by native_decide
example : ([good 2 0, good 2 1, good 2 2, good 2 3] : List Nat) = [2,2,1,0] := by native_decide

-- 序数赋值 θ_b 的轨迹
example : thetaB 2 3 = add ω o1 := by native_decide
example : thetaB 3 3 = ω := by native_decide
example : thetaB 4 3 = ofNat 3 := by native_decide
example : thetaB 3 26 = add (termOf (ofNat 2) 2) (add (termOf o1 2) (ofNat 2)) := by native_decide
example : thetaB 4 41 = add (termOf (ofNat 2) 2) (add (termOf o1 2) o1) := by native_decide

-- 引理 2.24 的实例：换底保持 θ
example : thetaB 3 (evalH 3 (toHered 2 26)) = thetaB 2 26 := by native_decide
example : thetaB 4 (evalH 4 (toHered 3 26)) = thetaB 3 26 := by native_decide

end BookCheck
