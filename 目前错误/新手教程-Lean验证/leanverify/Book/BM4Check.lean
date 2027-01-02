import Book.BM4
open Book

namespace BookCheck

/-! ### 2.3.2 例 2.43（四列数组，格子级计算） -/
def ex243 : Mat := [[0,0,0],[1,1,1],[2,0,0],[2,2,2]]

example : expand ex243 1 = [[0,0,0],[1,1,1],[2,0,0],[2,2,1],[3,0,0]] := by native_decide

/-! ### 2.3.3 例 2.45、2.46 -/
example : expand [[0,0],[1,1]] 2 = [[0],[1],[2]] := by native_decide
example : expand [[0],[1],[2]] 2 = [[0],[1],[1],[1]] := by native_decide
example : expand [[0,0,0],[1,1,1]] 2 = [[0,0],[1,1],[2,2]] := by native_decide
example : expand [[0,0],[1,1],[2,2]] 2 = [[0,0],[1,1],[2,1],[3,1]] := by native_decide

/-! ### 例 2.58（复制时不能整列加同一向量） -/
example : expand [[0,0,0],[1,1,1],[2,0,0],[1,1,1]] 1 =
    [[0,0,0],[1,1,1],[2,0,0],[1,1,0],[2,2,1],[3,0,0]] := by native_decide

/-! ### 例 2.64（BM4 与 BM3.3 分歧的例子中 BM4 一侧） -/
example : expand [[0,0,0],[1,1,1],[2,1,0],[1,1,1]] 2 =
    [[0,0,0],[1,1,1],[2,1,0],[1,1,0],[2,2,1],[3,2,0],[2,2,0],[3,3,1],[4,3,0]] := by native_decide

/-! ### 表 3.4.8 的算例 -/
example : expand [[0],[1]] 0 = [[0]] := by native_decide
example : expand [[0],[1]] 1 = [[0],[0]] := by native_decide
example : expand [[0],[1]] 2 = [[0],[0],[0]] := by native_decide
example : expand [[0],[1],[2]] 1 = [[0],[1],[1]] := by native_decide
example : expand [[0],[1],[2]] 2 = [[0],[1],[1],[1]] := by native_decide
example : expand [[0],[1],[2],[3]] 1 = [[0],[1],[2],[2]] := by native_decide
example : expand [[0,0],[1,0],[1,1]] 2 = [[0],[1],[1],[2],[2],[3]] := by native_decide
example : expand [[0,0,0,0],[1,1,1,1]] 1 = [[0,0,0],[1,1,1]] := by native_decide

/-! ### 例 2.51 / 2.52（PrSS 展开对应 α⟨n⟩） -/
example : prssExpand [0,1,2] 2 = [0,1,1,1] := by native_decide
example : prssExpand [0,1,2] 1 = [0,1,1] := by native_decide
example : prssExpand [0,1,2,3] 1 = [0,1,2,2] := by native_decide
example : prssExpand [0,1,2,3] 2 = [0,1,2,2,2] := by native_decide
example : prssExpand [0,1,2,1] 1 = [0,1,2,0,1,2] := by native_decide

/-! ### 定义 2.48 / 2.50 的数值检查 -/
example : ordVal [0] = o1 := by native_decide
example : ordVal [0,0,0] = ofNat 3 := by native_decide
example : ordVal [0,1] = ω := by native_decide
example : ordVal [0,1,1] = omegaPow (ofNat 2) := by native_decide
example : ordVal [0,1,2] = ωω := by native_decide
example : isNormalSeq [0,1,1,0,1] = true := by native_decide
example : ordVal [0,1,1,0,1] = add (omegaPow (ofNat 2)) ω := by native_decide
example : isNormalSeq [0,0,1] = false := by native_decide
example : isNormalSeq [0,2] = false := by native_decide

example : angle ω 3 = ofNat 4 := by native_decide
example : angle ωω 2 = omegaPow (ofNat 3) := by native_decide

/-! ### 引理 2.26 的有限验证：O 在长度 ≤ 8 的规范序列上是单射 -/
def normalUpTo (L : Nat) : List (List Nat) :=
  (allSeqUpTo L).filter isNormalSeq

#eval (allSeqUpTo 9).length
#eval (normalUpTo 9).length

example : ((normalUpTo 8).map ordVal).eraseDups.length = (normalUpTo 8).length := by native_decide



/-! ### 定理 2.27 / 推论 2.28：有限范围内的穷举机器验证 -/
def checkDescent (L : Nat) : Bool :=
  (normalUpTo L).all fun A =>
    if A.isEmpty then true
    else
      (List.range 4).all fun n =>
        let B := prssExpand A n
        isNormalSeq B && (ordVal B == angle (ordVal A) n) && (cmpList (ordVal B) (ordVal A) == .lt)

#eval checkDescent 8
example : checkDescent 8 = true := by native_decide

/-! 与书中“验证说明”同规模：所有满足 a₁=0、a_{i+1}≤a_i+1、长度 ≤ 11 的序列
    （共 82 499 条，其中规范序列 7 812 条，与注 2.53 的数字一致）。 -/
#eval (allSeqUpTo 11).length          -- 82499
#eval (normalUpTo 11).length          -- 7812

example : (allSeqUpTo 11).length = 82499 := by native_decide
example : (normalUpTo 11).length = 7812 := by native_decide

/-- 注 2.53：O 在长度 ≤ 11 的规范序列上是单射 -/
example : ((normalUpTo 11).map ordVal).eraseDups.length = (normalUpTo 11).length := by native_decide

/-- 定理 2.27（有限穷举版）：对所有长度 ≤ 11 的规范序列、n = 0,1,2,3，
    A[n] 仍规范、O(A[n]) = O(A)⟨n⟩ 且 O(A[n]) < O(A) -/
example : checkDescent 11 = true := by native_decide

/-! ### 注 2.53 的“字典序与序数大小一致”：长度 ≤ 9 的全部 1 204 条规范序列两两比对 -/
partial def lexNat : List Nat → List Nat → Ordering
  | [], [] => .eq
  | [], _ => .lt
  | _, [] => .gt
  | a :: as, b :: bs =>
    if a = b then lexNat as bs else if a < b then .lt else .gt

def ns9 : List (List Nat) := (allSeqUpTo 9).filter isNormalSeq

def lexOk : Bool :=
  ns9.all fun a => ns9.all fun b =>
    if a = b then true else (lexNat a b == cmpList (ordVal a) (ordVal b))

example : lexOk = true := by native_decide

end BookCheck
