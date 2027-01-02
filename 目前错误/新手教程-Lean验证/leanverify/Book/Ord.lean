/-!
# 第 1 章：序数记号（< ε₀）、基本列、FGH / Hardy / 慢增长、Goodstein

对应书中：
* 定义 1.23 / 定理 1.20：Cantor 标准形（CNF）
* 定义 1.28、1.30、1.7.1 节：基本列（四条规则 + ε₀ 的两条规则）
* 定义 1.32、1.35：快速增长层级 f_α、Hardy 层级 H_α、慢增长层级 g_α
* 定理 1.29、1.30、例 1.36：层级恒等式与数值表
* 定义 1.41、1.42、例 1.43：Goodstein 序列

实现说明：`OList` 是 CNF 的“项表”表示 `ω^{e₁}·c₁ + ⋯ + ω^{eₖ}·cₖ`（e₁ > … > eₖ）。
所有运算都保持“首项指数严格递减、系数为正”的规范形；函数写成 `partial`，
对本书所有有限算例都在有限步内停机，等值由 Lean 内核通过 `native_decide` 检查。
-/
namespace Book

mutual
inductive OTerm where
  | mk : OList → OTerm
  deriving DecidableEq, Repr

/-- `cons e c rest` 表示 `ω^e · c + rest` -/
inductive OList where
  | nil : OList
  | cons : OTerm → Nat → OList → OList
  deriving DecidableEq, Repr
end

instance : Inhabited OTerm := ⟨OTerm.mk OList.nil⟩
instance : Inhabited OList := ⟨OList.nil⟩

namespace OTerm
def toList : OTerm → OList | mk l => l

mutual
/-- 指数比较（对两个序数项作 CNF 字典序比较） -/
partial def cmp (x y : OTerm) : Ordering := cmpList x.toList y.toList

partial def cmpList : OList → OList → Ordering
  | OList.nil, OList.nil => .eq
  | OList.nil, _ => .lt
  | _, OList.nil => .gt
  | OList.cons e c r, OList.cons e' c' r' =>
    match cmp e e' with
    | .eq =>
      if c = c' then cmpList r r'
      else if c < c' then .lt else .gt
    | o => o
end
end OTerm

export OTerm (cmp cmpList)

/-- 零序数 0 与 1 -/
def oz : OTerm := OTerm.mk OList.nil
def o0 : OList := OList.nil
def o1 : OList := OList.cons oz 1 OList.nil

/-- 自然数 n 作为序数 -/
def ofNat (n : Nat) : OList := if n = 0 then o0 else OList.cons oz n OList.nil

/-- 把项 `ω^e·c` 插入已按指数严格递减排列的项表 -/
partial def insertTerm (e : OTerm) (c : Nat) : OList → OList
  | OList.nil => if c = 0 then OList.nil else OList.cons e c OList.nil
  | OList.cons e' c' r =>
    match cmp e e' with
    | .gt => if c = 0 then OList.cons e' c' r else OList.cons e c (OList.cons e' c' r)
    | .eq => OList.cons e (c + c') r
    | .lt => OList.cons e' c' (insertTerm e c r)

/-- 规范化：任一项表 → CNF -/
partial def norm : OList → OList
  | OList.nil => OList.nil
  | OList.cons e c r => if c = 0 then norm r else insertTerm e c (norm r)

/-- 序数加法（定义 1.17） -/
partial def add (a b : OList) : OList :=
  match a, b with
  | _, OList.nil => a
  | OList.nil, _ => b
  | OList.cons da ca ra, OList.cons db cb rb =>
    match cmp da db with
    | .gt => OList.cons da ca (add ra b)
    | .eq => OList.cons da (ca + cb) rb
    | .lt => b

/-- ω^a -/
def omegaPow (a : OList) : OList := OList.cons (OTerm.mk a) 1 OList.nil

/-- a * n（有限倍） -/
partial def mulFin (a : OList) : Nat → OList
  | 0 => o0
  | n + 1 => add (mulFin a n) a

/-- a * ω^d * c（单项乘） -/
partial def mulTerm (a : OList) (d : OTerm) (c : Nat) : OList :=
  match a with
  | OList.nil => o0
  | OList.cons e _ _ =>
    match d.toList with
    | OList.nil => mulFin a c
    | _ => OList.cons (OTerm.mk (add e.toList d.toList)) c OList.nil

/-- 序数乘法（定义 1.19） -/
partial def mul (a b : OList) : OList :=
  match b with
  | OList.nil => o0
  | OList.cons d c r => add (mulTerm a d c) (mul a r)

/-- 最后一项 -/
partial def lastTerm : OList → Option (OTerm × Nat)
  | OList.nil => none
  | OList.cons e c r =>
    match lastTerm r with
    | none => some (e, c)
    | some x => some x

/-- 拆出最后一项：返回 (前缀, 指数, 系数) -/
partial def splitLast : OList → Option (OList × OTerm × Nat)
  | OList.nil => none
  | OList.cons e c r =>
    match splitLast r with
    | none => some (OList.nil, e, c)
    | some (pre, e', c') => some (OList.cons e c pre, e', c')

def isZero (a : OList) : Bool := a = OList.nil

/-- 判断序数项（作为序数）是否为后继 -/
def isSuccTerm (e : OTerm) : Bool :=
  match lastTerm e.toList with
  | none => false
  | some (e', _) => e'.toList = OList.nil

/-- 序数项的指数部分（末项指数）是否为 0，即序数本身是否后继 -/
def isSucc (a : OList) : Bool :=
  match lastTerm a with
  | none => false
  | some (e, _) => e.toList = OList.nil

/-- 后继的前驱（仅对后继序数调用） -/
partial def pred (a : OList) : OList :=
  match a with
  | OList.nil => OList.nil
  | OList.cons e c r =>
    match r with
    | OList.nil => if c ≤ 1 then OList.nil else OList.cons e (c - 1) OList.nil
    | OList.cons _ _ _ => OList.cons e c (pred r)

/-- 指数 e 的前驱（把 e 当作序数） -/
def predTerm (e : OTerm) : Option OTerm :=
  if isSuccTerm e then some (OTerm.mk (pred e.toList)) else none

/-- 基本列（第 1.7.1 节四条规则；对极限序数 0<λ<ε₀） -/
partial def fs (lam : OList) (n : Nat) : OList :=
  match splitLast lam with
  | none => o0
  | some (pre, e, c) =>
    match e.toList with
    | OList.nil => o0   -- λ 是后继，无基本列；此处约定返回 0（不会被用到）
    | _ =>
      let pre' := if c > 1 then add pre (OList.cons e (c - 1) OList.nil) else pre
      let term :=
        match predTerm e with
        | some e' => if n = 0 then o0 else OList.cons e' n OList.nil
        | none => OList.cons (OTerm.mk (fs e.toList n)) 1 OList.nil
      add pre' term

/-- 扩展序数：`< ε₀` 的序数 或 ε₀ 本身 -/
inductive EO where
  | lt (a : OList) : EO
  | eps : EO
  deriving DecidableEq, Repr

def eoToO : EO → OList
  | EO.lt a => a
  | EO.eps => o0

/-- ε₀ 的基本列：ε₀[0]=1, ε₀[n+1]=ω^{ε₀[n]}（定义 1.30） -/
partial def fsEO : EO → Nat → EO
  | EO.eps, 0 => EO.lt o1
  | EO.eps, n + 1 => EO.lt (omegaPow (eoToO (fsEO EO.eps n)))
  | EO.lt a, n => EO.lt (fs a n)

/-- 快速增长层级 f_α（定义 1.32） -/
partial def F (a : EO) (n : Nat) : Nat :=
  match a with
  | EO.eps => F (fsEO EO.eps n) n
  | EO.lt α =>
    if isZero α then n + 1
    else if isSucc α then
      let p := pred α
      (List.range n).foldl (fun x _ => F (EO.lt p) x) n
    else F (fsEO (EO.lt α) n) n

/-- Hardy 层级 H_α（定义 1.35） -/
partial def H (a : EO) (n : Nat) : Nat :=
  match a with
  | EO.eps => H (fsEO EO.eps n) n
  | EO.lt α =>
    if isZero α then n
    else if isSucc α then H (EO.lt (pred α)) (n + 1)
    else H (fsEO (EO.lt α) n) n

/-- 慢增长层级 g_α（定义 1.35） -/
partial def G (a : EO) (n : Nat) : Nat :=
  match a with
  | EO.eps => G (fsEO EO.eps n) n
  | EO.lt α =>
    if isZero α then 0
    else if isSucc α then G (EO.lt (pred α)) n + 1
    else G (fsEO (EO.lt α) n) n

/-! ## 一些便于书写的序数缩写 -/
def ω : OList := omegaPow o1               -- ω = ω^1
def ω2 : OList := omegaPow (ofNat 2)       -- ω^2
def ω3 : OList := omegaPow (ofNat 3)
def ωω : OList := omegaPow ω               -- ω^ω
def ωωω : OList := omegaPow ωω

/-- ω^a·c -/
def termOf (a : OList) (c : Nat) : OList :=
  if c = 0 then o0 else OList.cons (OTerm.mk a) c OList.nil

/-! ## Goodstein 序列（定义 1.41、1.42） -/
mutual
/-- 遗传 b 进制表示：项表（指数位置, 数字） -/
inductive HExpr where
  | mk : HList → HExpr
  deriving DecidableEq, Repr

inductive HList where
  | nil : HList
  | cons : HExpr → Nat → HList → HList
  deriving DecidableEq, Repr
end

instance : Inhabited HExpr := ⟨HExpr.mk HList.nil⟩
instance : Inhabited HList := ⟨HList.nil⟩

/-- 把 n 写成底 b 的遗传表示（项表按位置从低到高） -/
partial def toHered (b : Nat) (n : Nat) : HExpr :=
  if n = 0 then HExpr.mk HList.nil
  else
    let rec go (m : Nat) (i : Nat) : HList :=
      if m = 0 then HList.nil
      else
        let d := m % b
        let rest := go (m / b) (i + 1)
        if d = 0 then rest else HList.cons (toHered b i) d rest
    HExpr.mk (go n 0)

/-- 按底 b 求值遗传表示 -/
partial def evalH (b : Nat) (e : HExpr) : Nat :=
  match e with
  | HExpr.mk HList.nil => 0
  | HExpr.mk (HList.cons e' c rest) => b ^ (evalH b e') * c + evalH b (HExpr.mk rest)

mutual
/-- 把遗传表示里的底换成 ω，得到序数（项表按位置从低到高，逐项从高位拼接） -/
partial def thetaList : HList → OList
  | HList.nil => o0
  | HList.cons e c rest => add (thetaList rest) (termOf (thetaExpr e) c)

partial def thetaExpr (e : HExpr) : OList :=
  match e with
  | HExpr.mk l => thetaList l
end

/-- θ_b(n)：把 n 的底 b 遗传表示中的 b 换成 ω -/
def thetaB (b n : Nat) : OList := thetaExpr (toHered b n)

/-- Goodstein 序列第 k 项（从 m 出发，底依次为 2,3,4,…） -/
partial def good (m : Nat) : Nat → Nat
  | 0 => m
  | k + 1 =>
    let prev := good m k
    if prev = 0 then 0
    else
      let b := k + 1 + 1   -- 第 k 项用底 k+2；换到 k+3 后减一
      evalH (b + 1) (toHered b prev) - 1


/-! ## 辅助：把序数中的 ω 换成自然数 n（定理 1.30 的右侧） -/
mutual
partial def natValList (n : Nat) : OList → Nat
  | OList.nil => 0
  | OList.cons e c r => n ^ natValTerm n e * c + natValList n r

partial def natValTerm (n : Nat) (e : OTerm) : Nat := natValList n e.toList
end

end Book
