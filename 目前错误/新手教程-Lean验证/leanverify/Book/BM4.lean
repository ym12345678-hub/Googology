import Book.Ord

/-!
# 第 2.3 节：第四版 Bashicu 矩阵系统（BM4）、PrSS 与序数赋值

对应书中：
* 定义 2.38–2.42：矩阵、规范化、比较、父项与祖先
* 2.3.2 节 步 1–5：BM4 的一次展开
* 例 2.43、2.45、2.46、2.58、2.64；表 3.4.8
* 定义 2.47：PrSS 的展开（一行 BM4）
* 定义 2.48、2.50、引理 2.26、定理 2.27、推论 2.28、2.29
-/

namespace Book

/-- 矩阵：列列表，每列是从上到下的自然数表 -/
abbrev Mat := List (List Nat)

/-- 第 i 列第 j 行（越界取 0，便于“短列补 0”的比较） -/
def cell (M : Mat) (j i : Nat) : Nat := ((M.getD i []).getD j 0)

/-- 高度：列长（空矩阵为 0） -/
def height (M : Mat) : Nat := (M.getD 0 []).length

/-- 第 i 列在第 0 行的父项：左边最近的、值严格更小的列 -/
def parent0 (M : Mat) (i : Nat) : Option Nat :=
  (List.range i).reverse.find? (fun r => cell M 0 r < cell M 0 i)

mutual
/-- 第 j 行的父项（定义 2.42） -/
partial def parent (M : Mat) (j i : Nat) : Option Nat :=
  match j with
  | 0 => parent0 M i
  | j + 1 =>
    (ancestors M j i).find? (fun r => cell M (j + 1) r < cell M (j + 1) i)

/-- 第 j 行的严格祖先链（从近到远，不含自身） -/
partial def ancestors (M : Mat) (j i : Nat) : List Nat :=
  match parent M j i with
  | none => []
  | some r => r :: ancestors M j r
end

/-- 第 j 行是否全为 0 -/
def allZeroRow (M : Mat) (j : Nat) : Bool :=
  M.all (fun c => c.getD j 0 == 0)

/-- 规范化（定义 2.40）：只连续删除最下方的全零行，保留全部列 -/
partial def normalize (M : Mat) : Mat :=
  if M.isEmpty then M
  else
    let h := (M.getD 0 []).length
    if h ≤ 1 then M          -- 第 0 行是全零时仍保留（见例 2.45：s₁[2] = (0)(0)(0)）
    else if allZeroRow M (h - 1) then
      normalize (M.map (fun c => c.dropLast))
    else M

/-- 去掉最后一项（列表） -/
def dropLast {α : Type} : List α → List α
  | [] => []
  | [_] => []
  | x :: xs => x :: dropLast xs

/-- BM4 的一次展开 A[n]（2.3.2 节 步 1–5） -/
partial def expand (M : Mat) (n : Nat) : Mat :=
  if M.isEmpty then M
  else
    let k := M.length
    let h := (M.getD 0 []).length
    -- 末列确有父项的最大行号 t
    let tOpt := (List.range h).reverse.find? (fun j => (parent M j (k - 1)).isSome)
    match tOpt with
    | none => normalize (dropLast M)          -- 步 1：删末列
    | some t =>
      let r := (parent M t (k - 1)).getD 0    -- 步 2：坏根列号
      let G := M.take r                        -- 好部
      let B0 := dropLast (M.drop r)            -- 坏部（不含末列）
      -- 阶差 d_j = A_{j,k-1} - A_{j,r}  (j < t)
      let ds := (List.range t).map (fun j => cell M j (k - 1) - cell M j r)
      -- 第 u 个副本中，原列 idx 的第 j 行是否提升
      let lift (u idx : Nat) (c : List Nat) : List Nat :=
        (List.range c.length).map (fun j =>
          if j < t then
            if idx = r || (ancestors M j idx).contains r then
              c.getD j 0 + u * ds.getD j 0
            else c.getD j 0
          else c.getD j 0)
      let lifted (u : Nat) : Mat :=
        (List.range B0.length).map (fun off =>
          lift u (r + off) (B0.getD off []))
      normalize (G ++ B0 ++ ((List.range n).flatMap (fun q => lifted (q + 1))))

/-- PrSS 序列的展开（定义 2.47：一行 BM4） -/
def prssExpand (A : List Nat) (n : Nat) : List Nat :=
  (expand (A.map (fun x => [x])) n).map (fun c => c.getD 0 0)

/-! ## PrSS 的规范序列与序数赋值（定义 2.48、2.50） -/

/-- 从当前位置取出连续的非零项，返回 (块, 剩余) -/
partial def takeNZ : List Nat → List Nat → List Nat × List Nat
  | [], acc => (acc.reverse, [])
  | x :: xs, acc =>
    if x = 0 then (acc.reverse, x :: xs) else takeNZ xs (x :: acc)

/-- 按 0 切块 -/
partial def splitOnZero : List Nat → List (List Nat)
  | [] => []
  | 0 :: rest =>
    let p := takeNZ rest []
    p.1 :: splitOnZero p.2
  | _ :: _ => []

/-- OList 的非增检查（用于规范序列条件 (ii)） -/
def geO (a b : OList) : Bool :=
  match cmpList a b with
  | .lt => false
  | _ => true

def nonIncreasing : List OList → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => geO a b && nonIncreasing (b :: rest)

mutual
/-- 规范序列（定义 2.48） -/
partial def isNormalSeq (A : List Nat) : Bool :=
  if A.isEmpty then true
  else if A.head! ≠ 0 then false
  else
    let ds := (splitOnZero A).map (fun b => b.map (fun x => x - 1))
    ds.all isNormalSeq && nonIncreasing (ds.map ordVal)

/-- 序数赋值 O（定义 2.48） -/
partial def ordVal (A : List Nat) : OList :=
  if A.isEmpty then o0
  else
    let ds := (splitOnZero A).map (fun b => b.map (fun x => x - 1))
    ds.foldl (fun acc d => add acc (omegaPow (ordVal d))) o0
end

/-- α⟨n⟩（定义 2.50：PrSS 的“错一位”基本列） -/
partial def angle (α : OList) (n : Nat) : OList :=
  match splitLast α with
  | none => o0
  | some (pre, e, c) =>
    let β := if c > 1 then add pre (OList.cons e (c - 1) OList.nil) else pre
    match e.toList with
    | OList.nil => β
    | _ =>
      match predTerm e with
      | some e' =>
        if n + 1 = 0 then β else add β (OList.cons e' (n + 1) OList.nil)
      | none => add β (OList.cons (OTerm.mk (angle e.toList n)) 1 OList.nil)

/-! ## 枚举：所有 a₁=0、a_{i+1} ≤ a_i+1、长度 ≤ L 的序列 -/

partial def genFrom (rev : List Nat) (remaining : Nat) : List (List Nat) :=
  let cur := [rev.reverse]
  if remaining = 0 then cur
  else
    let m := rev.head!
    let nxt := (List.range (m + 2)).flatMap (fun x => genFrom (x :: rev) (remaining - 1))
    cur ++ nxt

/-- 长度 1..L 的全部候选序列 -/
def allSeqUpTo (L : Nat) : List (List Nat) :=
  if L = 0 then [] else genFrom [0] (L - 1)

end Book
