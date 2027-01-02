# 《新手教程》内容总结（大数数学 / Googology）

> 一本写给零基础读者的「大数数学」中文入门教程：从集合与函数讲起，一步步走到**序数、快速增长层级（FGH）、Veblen 函数、序数折叠和 Bashicu 矩阵系统（BM4）**。
> 原书署名「佚名著」，LaTeX 排版，全书 588 页。

**原书给出的唯一读法口诀**：先看定义和例题，证明可以先跳过；能做出一节里的例子，再往下走。

读完本书，应能回答三个问题：

1. 这个式子按什么规则**展开**？
2. 为什么展开**会停**？
3. 把这些记号排好以后，**序型**是多少？

---

## 目录

- [1. 这本书里有什么](#1-这本书里有什么)
- [2. 三种读法](#2-三种读法)
- [3. 内容地图（逐章）](#3-内容地图逐章)
- [4. 点名册：书中出现的关键名词](#4-点名册书中出现的关键名词)
- [5. 点名册：人物、社区与形式化项目](#5-点名册人物社区与形式化项目)
- [6. 值得记住的结论与数字](#6-值得记住的结论与数字)
- [7. 本书的体例与可信度分级](#7-本书的体例与可信度分级)
- [8. 参考文献与校订记录](#8-参考文献与校订记录)
- [9. 放到 GitHub 上：可直接用的信息](#9-放到-github-上可直接用的信息)

---

## 1. 这本书里有什么

| 部分 | 书内页码 | 一句话概括 |
| --- | --- | --- |
| 摘要 | 1 | 全书定位与三个「读完要能回答的问题」 |
| 新人导读：怎么读这本书 | 6 | 三种读法、四色框含义、第一次可以跳过什么 |
| 第 1 章 序数、基本列与快速增长层级 | 8–31 | 从集合、序数、Cantor 标准形，到基本列、FGH 与大数实例 |
| 第 2 章 Veblen 函数、序数折叠与 Bashicu 矩阵 | 32–68 | 不动点、Veblen、多元/序元 Veblen、Madore/Buchholz 折叠、BM4 |
| 第 3 章 更强的记号、不可计算、算例与习题 | 69–93 | BMS 续、Y 序列、反射/稳定、Busy Beaver 与 Rayo、算例、30 问、25 题 |
| 第 4 章 历史记号选编 | 94–584 | 原书第 22–44 章的选读（第 25 章未收录）：从 Laver Table Yarn 到「超越 Rayo 数」 |
| 校订记录 · 参考文献 | 585 | 版本修订清单与 23 条文献 |

**规模统计（正文第 1–3 章）**：约 98 个编号定义、52 条定理、27 条引理、43 个例题；另有 **30 道难点问答、25 道进阶练习、5 道自我检查**，以及分散在各节的「验证说明」（脚本复算）。

---

## 2. 三种读法

| 读法 | 时间 | 读什么 | 目标 |
| --- | --- | --- | --- |
| **速览** | 2–3 小时 | 第 1 章的「读法与符号」「序数算术」「Cantor 标准形」「基本列」「快速增长层级」「大数实例」，证明全跳 | 知道序数是什么、`f₃(2) = 2048` 怎么来、Graham 数大概多大 |
| **标准** | 2–4 周 | 读完第 1 章，再读第 2 章（Veblen、折叠、BM4 前半），跳过标「选读」的章节 | 能亲手展开几个矩阵，理解为什么序数能衡量记号强度 |
| **深入** | 按需查阅 | 第 3 章 + 第 4 章选读 | 参考手册式的进阶内容，不需要第一次就懂 |

**四色框**：蓝框 = 核心观念 / 读前提示；绿框 = 定义；红框 = 容易犯的错；黄框 = 慢速讲解（只求建立画面，可以不严格）。

**第一次可以先跳过**：所有「证明」；第 3 章后半（Laver 表、Loader 数、Rayo 数、大基数、内模型等）；第 4 章「历史记号选编」（供查阅，不是通读正文）；标注「未核实」「社区分析」的补充说明。

**看不懂时**：① 回到上一个定义；② 把 α、β 换成 0、1、ω 等小数字试一遍；③ 翻「难点问答」；④ 先做记号跳过去。

**学习路线**：集合与函数 → 序数与序数算术 → CNF → 基本列 → FGH 与大数实例 → Veblen 与不动点 → 序数折叠 → BM4/PrSS → 证明论与选读。

---

## 3. 内容地图（逐章）

### 第 1 章 序数、基本列与快速增长层级（p8–31）

- **1.1 读法与符号**：全书「两层写法」——直觉层（允许不精确）+ 严格层（每个词都有出处）。
- **1.2 集合**、**1.3 序、良序与超限方法**、**1.4 序数：定义与基本性质**、**1.5 序数算术**：`1 + ω = ω` 而 `ω + 1 > ω`；`2 · ω = ω` 而 `ω · 2 = ω + ω`。
- **1.6 Cantor 标准形（CNF）**与 **ε 数、ε₀**。
- **1.7 基本列**：本文采用的标准列「四条规则」；「基本列是定义的一部分」——同一个 λ 换不同的列，`f_λ` 数值可以天差地别。
- **1.8 快速增长层级（FGH）**：
  - `f₀(n) = n + 1`，`f_{α+1}(n) = f_αⁿ(n)`，`f_λ(n) = f_{λ[n]}(n)`；
  - Hardy 层级 `H_α`、慢增长层级 `g_α`；`f_α(n) = H_{ω^α}(n)`（α < ε₀），`g_α(n)` 有闭式（把遗传 CNF 里的 ω 换成 n）；
  - **Wainer 定理（1972；Buchholz–Wainer 1987）**：PA 可证全的递归函数恰好被某个 `f_α`（α < ε₀）最终支配，`f_{ε₀}` 本身不是 PA 可证全的。
- **1.9 大数实例（把每一步算出来）**：Knuth 箭头与超运算；Graham 数（严格上下界 `f_ω⁶⁴(3) < G < f_{ω+1}(64)`）；Ackermann 函数（`n ↦ A(n,n)` 与 `f_ω` 同阶）；Goodstein 序列（`m = 3` 的完整五步：3, 3, 3, 2, 1, 0）；Hydra 与线性数阵；一张「增长率 ↔ 序数」对照表。
- **1.10 公理、基数与良基关系**：ZF 各条公理在说什么；Cantor 定理、Cantor–Schröder–Bernstein、良基关系与秩函数、König 引理；习题。

**第 1 章「增长率 ↔ 序数」对照表（原书 1.9.5）**

| 对象 | 增长率（作为序列） | 对应序数 |
| --- | --- | --- |
| `a + b` | 0（线性） | 0 |
| `a · b` | 1 附近 | 1 |
| `a^b` | 2 附近 | 2 |
| 固定 c 层箭头 | c 附近 | c |
| `A(n, n)`、`f_ω(n)` | ω | ω |
| Graham 序列 `gₙ` | ω + 1 | ω + 1 |
| 线性数阵（长度无界） | ω^ω | ω^ω |
| Goodstein / Hydra | ε₀ | ε₀ |

### 第 2 章 Veblen 函数、序数折叠与 Bashicu 矩阵（p32–68）

**2.1 不动点、Veblen 函数与序数折叠**

- 正规函数与不动点；二元 Veblen 函数 `φ_α(β)`：`φ₀(β) = ω^β`，`φ₁(0) = ε₀`，`φ₂(0) = ζ₀`，`φ₃(0) = η₀`；
- Veblen 标准形（VNF）、比较定理、基本列；**Γ₀**（Feferman–Schütte 序数）的三种刻画；
- **SVO**（小 Veblen 序数）与 **LVO**（大 Veblen 序数）；多元 Veblen、序元 Veblen（`φ(1@ω) = SVO`）、弱 Veblen 函数 `ψw`；
- 可数、可计算与**为什么要折叠**：可计算序数、**ω₁^CK**（Church–Kleene 序数，最小不可计算序数）；
- **Madore 的单个折叠函数 ψ**：`ψ(0) = ε₀`、`ψ(ζ₀) = ζ₀`、`ψ(Ω) = ζ₀`；`Γ₀ = ψ(Ω^Ω)`、`SVO = ψ(Ω^(Ω^ω))`、`LVO = ψ(Ω^(Ω^Ω))`、`BHO = ψ(ε_{Ω+1})`；Madore 系统的一套基本列；
- **Buchholz 的多下标系统 `ψ_ν`**：`ψ₀(0) = 1`、`ψ₀(Ω₁) = ε₀`；`BO = ψ₀(Ω_ω)` 是 `Π¹₁-CA₀` 的证明论序数，`TFBO = ψ₀(ε_{Ω_ω+1}) = PTO(ID_ω)`；扩展 Buchholz 与 **EBO = ψ₀(Λ)**（Λ 是第一个 `Ω_α = α` 的不动点）；标准形、比较与基本列；自我检查 5 题。

**2.2 集合论和证明论：读 BM4 前的准备**

- 关系、偏序与良序；可计算序数与 ω₁^CK；**证明论序数 PTO(T) / |T|_WO**：`PTO(PA) = ε₀`（Gentzen 1936）、`PTO(Π¹₁-CA₀) = BO`、`PTO(Z₂) = α_BM`（Goucher 2026）；
- **Goodstein 定理：定义、完整证明与算例**（遗传表示、序数赋值、换底不变、减一严格下降；Kirby–Paris 1982 证其在 PA 中不可证）。

**2.3 Bashicu 矩阵：第四版 BM4**

- **2.3.1 怎样读一个矩阵**：等长非负整数列、拼接与规范化、比较、种子 `sₕ = (0^h)(1^h)`；
- **2.3.2 一次展开**：父项与祖先（逐行判断）、坏根列、阶差、**逐行逐格的「提升」**、`A[n]` 的拼接；四列数组的格子级算例；
- **2.3.3 手算序列：从 PrSS 到三行**：`(0)(1)[2] = (0)(0)(0)`；`s₂[2] = (0)(1)(2)`；三行种子展开会**降行**（3 → 2）；
- **2.3.4 一行 BM4（PrSS）与 ε₀：完整证明**：规范序列 `N`、序数赋值 `O` 是到全体 `< ε₀` 的序数的双射，`O(A[n]) = O(A)⟨n⟩ < O(A)`，故必停；一行 PrSS 的序型恰好是 ε₀；
- **2.3.5 定义域：标准生成集**；标准式判据（**曹知秋**：深度检验 + 后缀检验）；PSS 的标准化算法；**PSS Hydra 就是两行 BMS**（`M(T⟨n+1⟩) = M(T)[n]`）；
- **2.3.6 良序性与序型**：**Hunter（2024）** 证明 BM4 标准生成集上 `≺` 是严格良序且与字典序一致；各固定行数片段良序（一行 ε₀、两行 BO、全 BM4 α_BM）；**提升效应**；BM3.3 与 BM4 的分歧例子；
- **2.3.7 2026 年的新结果**：**Goucher（2026，Lean 形式化）：`|Z₂|_WO = α_BM`**（Lean 工程 `Z2BM4/Equality.lean`，两个方向夹逼）；提醒：等式只度量外部序型上确界；
- **2.3.8 怎样用展开定义大数函数**：外壳函数；良序不等于「增长率已标定」；
- **2.3.9 0-Y：另一种记号，同一个范围**：**Phyrion 等 Lean 工程**证明 0-Y 与可逆 BM4 互译、展开对应、标准生成集良序；同时给出「所有合法串字典序不良基」的反例 `(1,2) > (1,1,2) > (1,1,1,2) > …`；Y 序列（**Yukito**）的山脉图与「提取」；两行以上 BM4 的序数赋值未手推出来（作者明说「本文暂未覆盖」）。

**第 2 章「强度对照」一览**

| 系统 | 序型 / 强度 | 状态与来源 |
| --- | --- | --- |
| 一行（PrSS） | ε₀ | 定理（Hunter 引言；经典） |
| 两行（PSS / PSS Hydra） | BO = ψ₀(Ω_ω) | 定理（Hunter；Buchholz 标准分析） |
| 固定 h 行片段 `T_{≤h}` | 严格高于上一行片段 | 良序性：Hunter；精确序型没有逐行写死的经典公式 |
| 全 BM4 | **α_BM = \|Z₂\|_WO** | 定理（Goucher 2026，Lean 形式化） |
| 0-Y | 与可逆 BM4 同域 | Lean 形式化（Phyrion1343 等） |
| LPrSS / HPrSS / Y / ω-Y | 部分有对照式（如 `HPrSS(1,ω) = ψ(Ω^ω)`） | 定义明确；多为社区分析 |

### 第 3 章 更强的记号、不可计算、算例与习题（p69–93）

- **3.1 现代序数记号（续）**：BMS 的强度与变体；**提升效应**（upgrade effect）；多行传递、超限行 BMS、非递归 BMS、急模式、标准式判据；**LPrSS**（大初等序列）、**HPrSS**（超初等序列）、**0-Y**、**Y 序列**、ω-Y、n-Y、Magma、**山脉记号**、**Laver 图案**。
- **3.2 非递归分析与不可分析记号**：可构造宇宙 `L`；容许序数；递归不可达、递归 Mahlo、Πₙ 反射序数；**Σ₁ / Σ₂ 稳定**折叠记号；**Busy Beaver**（Σ(n)、S(n)）；**Rayo 数**与不可定义性（Tarski 不可定义性定理）。
- **3.3 证明论与集合论（补充）**：形式逻辑速记；`IΣₙ`、`ACA₀`、`ATR₀`、`Π¹₁-CA₀`、`Z₂` 及其证明论序数对照；大基数（不可达、Mahlo、弱紧致、不可描述、可测；初等嵌入 `j: V → M`）。
- **3.4 算例、超运算、链式箭头与数阵**：指数塔手算；Knuth 箭头恒等式；**Conway 链式箭头**；**Steinhaus–Moser** 记号（Mega、Megiston）；**Bowers 数阵 BEAF** 的线性规则；**Hyper-E**；LPrSS/HPrSS/0-Y/Y 的山脉图；**BM4 展开算例（脚本复算）**。
- **3.5 集合论、算术体系与可计算性**：一阶与二阶算术体系；基数与势；停机问题不可判定；Turing 度；Kleene 的 O；Rice 定理。
- **3.6 Laver 表、Loader、Busy Beaver、Rayo 与数学问题**：**Laver 表 `Aₙ`** 与 **Laver Table Yarn**；**Loader 数**与 **Bignum Bakeoff**（2001，David Moews 主办，loader.c 获胜，`D⁵(99)`）；Busy Beaver 与不可计算增长；Rayo 数与不可定义；**从 Goodstein 到 TREE**（Kirby–Paris Hydra、Beklemishev Worm、Paris–Harrington、TREE(3)、SSCG(3)、Buchholz Hydra 等）。
- **3.7 难点问答 30 题**（如：为什么 `1 + ω = ω`；为什么 `φ₂(0) ≠ ε_{ε₀}`；为什么 `ψ(ζ₀) = ζ₀`；为什么 Buchholz 的 `ψ₀(0) = 1`；为什么 BM4 要逐行判断提升；为什么 Goucher 等式不自动给基本列……）。
- **3.8 进阶练习 25 题**（附部分答案提示）。
- **3.9 收尾：怎样审计一个新记号**——「四问」：合法项与比较是什么？规则是否全覆盖且封闭？如何证终止（给秩/序数）？极限与增长如何对齐（基本列与最终支配）？

### 第 4 章 历史记号选编（p94–584，原书第 22–44 章）

> 原书第 25 章未收录，从第 24 章直接进入第 26 章。本章为**查阅用选读**，保留原书章节编号。

| 原书章 | 标题 | 页 | 关键词 / 点名 |
| --- | --- | --- | --- |
| 22 | 递归不可分析记号 | 94 | Laver Table Yarn（LTY，Test_alpha0 2023）、Loader 的函数（loader.c）、WBM、DQDN、CTN2 |
| 23 | 可计算性理论 | 133 | 递归函数、原始递归、Ackermann、图灵可计算性 |
| 24 | 不可计算数 | 154 | 「大数高尔夫」（JavaScript 程序极限）、不可计算数 |
| 26 | 初等递归记号 | 182 | 阶乘与双阶乘、Knuth 箭头、超运算及其它记法（Hilbert、Goodstein、Ackermann 等） |
| 27 | Bowers 数阵 | 190 | Bowers 爆炸数阵 **BEAF**：线性数阵 → 高维数阵 → 含 & 的版本 |
| 28 | Hyper E 记号 | 210 | Saibian 的 **Hyper-E** `E#`、扩展 Hyper-E、级联 E |
| 29 | Bird 数阵 | 216 | **Bird 数阵 BAN**（嵌套分隔符、运算符序列） |
| 30 | 有名字的大数 | 258 | googol 系、-illion 长/短尺度、鱼名与词缀（Guppy、Minnow、Goby…）、-plex/-bit/-byte/-minutia |
| 31 | 美元记号 | 267 | Wythagoras（2013）的 **$ 记号**；括号层级与序数的历史对照 |
| 32 | Username's OCF | 271 | **UNOCF**（Username5243）、Ω 折叠、不可达基数 I |
| 33 | 强数阵 | 282 | HypCos 的 **SAN**（强数阵），DAN / NDAN / DEN / mDEN / soDEN / WDEN… 家族 |
| 34 | R 函数 | 379 | HypCos 的 **R 函数** |
| 35 | Aarex 超强数阵 | 401 | **aSAN** / aPAN 原始数组 |
| 36 | Taranovsky 序数记号 | 407 | **TON**：`C(a,b)` 型项、从下往上构造、直通与反射配置 |
| 37 | PPS | 414 | **PPS1–PPS4**（父级前驱序列，3184） |
| 38 | 急模式 | 427 | **BHM / BSM**（BMS 展开的另一种约定） |
| 39 | 变异矩阵系统 | 450 | Aarex（2023）的 **MMS / MM3**、弱岩浆版本 |
| 40 | X-Y 序列 | 469 | Gomen（2023）的 **X-Y 序列** |
| 41 | 列图序数记号 | 488 | 列图 / 柱图序数记号：祖先链的图形化；SRPD、RPD、LRD、Ω-LRD3 |
| 42 | 基本序数序列 | 505 | **FOS**（3184，2023）：FOS911 及其派生 |
| 43 | Fake Fake Fake Zeta | 532 | **fffz**（yahtzee，2022） |
| 44 | 超越 Rayo 数的记号 | 564 | Fish Number 7、BIG FOOT、Little Bigeddon、Sasquatch、Oblivion、大数花园数、DaVinci 数、Hollom 数等（多数定义有争议） |

---

## 4. 点名册：书中出现的关键名词

### 4.1 序数与证明论序数

| 名称 | 记号 / 定义 | 一句话 |
| --- | --- | --- |
| ω | 最小无穷序数 | 自然数的序型 |
| ε₀ | 最小的 ε 数：`sup{1, ω, ω^ω, …}` | **PA 的证明论序数**（Gentzen 1936）；Goodstein / Hydra 的界 |
| ζ₀ | `φ₂(0)` | ε 枚举的最小不动点 |
| Γ₀ | 最小的 α 使 `φ_α(0) = α` | **Feferman–Schütte 序数**；二元 Veblen 的极限；`PTO(ATR₀) = Γ₀` |
| SVO | `sup{φ(1), φ(1,0), φ(1,0,0), …}` | 小 Veblen 序数 |
| LVO | `φ(1@α)` 的最小不动点 | 大 Veblen 序数 |
| BHO | `ψ(ε_{Ω+1})`（Madore 约定） | 第一个折叠里程碑 |
| BO | `ψ₀(Ω_ω)`（Buchholz） | `Π¹₁-CA₀` 的 PTO；两行 BMS（PSS）的序型 |
| TFBO | `ψ₀(ε_{Ω_ω+1})` | `PTO(ID_ω)` |
| EBO | `ψ₀(Λ)`，Λ 为第一个 `Ω_α = α` | 扩展 Buchholz 系统 |
| ω₁^CK | Church–Kleene 序数 | 可数、最小的**不可计算**序数；一切递归记号的边界 |
| α_BM | BM4 的序型 | `= \|Z₂\|_WO`（Goucher 2026，Lean） |

### 4.2 层级、函数与「大数」

- **快速增长层级 FGH** `f_α`、**Hardy 层级** `H_α`、**慢增长层级** `g_α`（书里有专门的名字「Wainer 定理」「Hardy 层级」「慢增长层级」）
- **Knuth 上箭头** `↑`、超运算 `Hₙ`、**Ackermann 函数** `A(m,n)`、**Goodstein 序列**、**Kirby–Paris Hydra**、**PSS Hydra**、**Buchholz Hydra**、**Beklemishev Worm**、**Paris–Harrington 函数**
- **Graham 数** `G`（`g₁ = 3 ↑↑↑↑ 3`，`g_{n+1} = 3 ↑^{gₙ} 3`，`G = g₆₄`）
- **TREE(3)**、**tree 函数**、**SSCG(3)**（`SSCG(3) > TREE(3)`）
- **Busy Beaver** `Σ(n)` / `S(n)`；`BBλ`、TR 函数、高阶 Busy Beaver、`Ξ` 函数
- **Loader 数**（`D⁵(99)`，loader.c，Bignum Bakeoff 2001 冠军）；亚军 marxen.c（Goodstein 变体）
- **Rayo 数**（2007）；其后的名字：**Fish Number 7**、**BIG FOOT**、**Little Bigeddon**、**Sasquatch**、**Oblivion / 完全遗忘**、**大数花园数**、**DaVinci 数**、**沙拉数**、**Hollom 数**
- **Mega**、**Megiston**（Steinhaus–Moser 记号）；**googol / googolplex** 等命名体系
- **Laver 表** `Aₙ`、**Laver Table Yarn（LTY）**、**Laver 图案**
- **Conway 链式箭头**、**Steinhaus–Moser 记号**、**Bowers 数阵 BEAF**、**Hyper-E 记号**、**Bird 数阵 BAN**

### 4.3 序数记号与大数记号系统

| 记号 | 一句话 |
| --- | --- |
| CNF / VNF | Cantor 标准形 / Veblen 标准形 |
| 二元、多元、序元、弱 Veblen | `φ_α(β)` → `φ(1,0,0)` → `φ(1@ω)` → `ψw` |
| Madore 的 `ψ` | 单个 Ω 的折叠：`ψ(0)=ε₀`，止于 BHO |
| Buchholz 的 `ψ_ν` | 多下标、多 Ω：`ψ₀(Ω_ω)=BO`，到 TFBO / EBO |
| 反射折叠 / 稳定折叠 | 以 Πₙ 反射、Σ₁/Σ₂ 稳定序数为折叠目标（非递归分析） |
| **PrSS** | 初等序列 = 一行 BM4；序型 ε₀ |
| **PSS** | 二行 BMS；序型 BO；与 PSS Hydra 等价 |
| **BM4** | Bashicu 矩阵系统第四版；标准生成集良序（Hunter 2024）；全序型 α_BM |
| **BM3.3** | BM4 的提升弱化版本 |
| **BMS** | Bashicu 矩阵系统（总称） |
| **0-Y** | Yukito；与可逆 BM4 互译（Lean 形式化） |
| **Y 序列 / ω-Y / n-Y / 理想 ω-Y / Magma** | Y 家族（多数强度是社区分析）；`lim ω-Y = MHO = ω-Y(1, ω)` |
| **LPrSS / HPrSS** | 大初等序列 / 超初等序列（山脉图） |
| **山脉记号** | 用「山脉图」统一描述 LPrSS、HPrSS、0-Y、Y 的展开 |
| **$（美元记号）** | Wythagoras 2013 |
| **UNOCF** | Username5243 的非正式 OCF |
| **SAN / R 函数** | HypCos 的强数阵与 R 函数 |
| **aSAN / aPAN** | Aarex 的超强数阵 / 原始数组 |
| **TON** | Taranovsky 序数记号 |
| **PPS** | 3184 的父级前驱序列 |
| **急模式** | BHM 与 BSM，BMS 展开的另一种约定 |
| **MMS** | Aarex（2023）的变异矩阵系统 |
| **X-Y 序列** | Gomen（2023） |
| **列图序数记号** | 祖先链的列图 / 柱图表示 |
| **FOS** | 3184（2023）的基本序数序列 |
| **fffz** | yahtzee（2022）的 Fake Fake Fake Zeta |
| **LTY** | Laver Table Yarn（Test_alpha0 2023） |

---

## 5. 点名册：人物、社区与形式化项目

- **序数与证明论**：Hardy、Wainer、Buchholz、Veblen、Feferman、Schütte、Gentzen、Kirby、Paris、Goodstein、Ackermann、Cichoń、Rathjen、Sieg、Freund、Laver、Radó、Hamkins、Lewis、Koepke、Massmann、Kwon、Brady
- **大数社区 / 记号作者**：Bashicu（BMS）、Yukito（0-Y、Y 序列）、HypCos（SAN、R 函数）、Aarex（aSAN、MMS）、Username5243（UNOCF）、Wythagoras（美元记号）、Gomen（X-Y 序列）、3184（PPS、FOS）、yahtzee（fffz）、Test_alpha0（LTY）、Bowers（BEAF、Oblivion）、Bird（BAN）、Saibian（Hyper-E）、Knuth、Graham、Rayo、Moews（Bignum Bakeoff）、Loader、Fish（Fish Number 7）、Wojowu（BIG FOOT）、Emlighted（Little Bigeddon / Sasquatch）
- **中文贡献者**：**曹知秋**（BM4 标准式判据）、**梅天狸**（扩展序元 Veblen 规则）
- **形式化 / 计算项目**：
  - **EgoFakeFantasy 等**：`BMS-Well-Ordering-Lean`（BM4 良序的 Lean 机器检验）
  - **Adam P. Goucher**：`z2_eq_bm4`（`|Z₂|_WO = α_BM`，2026）
  - **Phyrion1343 等**：`0Y-Well-Ordering-Lean`（0-Y ↔ BM4 互译与良序）
  - **The bbchallenge Collaboration**：S(5) = 47,176,870 的 Coq 证明（2024）/ arXiv（2025）

---

## 6. 值得记住的结论与数字

**定理 / 主结果**

- **Wainer 定理**：`PA` 可证全的递归函数 = 被某个 `f_α`（α < ε₀）最终支配；`f_{ε₀}` 不是 PA 可证全。
- **Goodstein 定理**（1944）：每个 m 的 Goodstein 序列都终止；但统一命题在 PA 中不可证（Kirby–Paris 1982）；终止步数与 Hardy 层级对齐（Cichoń 1983）。
- **Hydra 定理**：Kirby–Paris Hydra 必停，PA 不可证。
- **Hunter（2024）**：BM4 标准生成集良序，`A ≺ B ⇔ A <_lex B`；固定行数片段也良序。
- **Goucher（2026，Lean 形式化）**：`|Z₂|_WO = α_BM`（全二阶算术 Z₂ 的证明论序数 = BM4 的序型）。
- **Phyrion 等（Lean）**：0-Y 与可逆 BM4 互译、展开对应、标准生成集良序；全合法串字典序**不是**良序（反例 `(1,2) > (1,1,2) > (1,1,1,2) > …`）。

**数值名场面**

- `f₁(n) = 2n`，`f₂(n) = n · 2ⁿ`，`f₃(2) = 2048`；`f₃(3)` 的十进制有 **121,210,695 位**。
- `3 ↑↑ 3 = 7,625,597,484,987`；`3 ↑↑ 4` 的十进制位数约 `3.64 万亿`。
- `f_ω⁶⁴(3) < G < f_{ω+1}(64)`（Graham 数夹在中间）。
- Goodstein `m = 3`：`3, 3, 3, 2, 1, 0`（第 5 步首次为 0）。
- Busy Beaver 已知值：`Σ(1…5) = 1, 4, 6, 13, 4098`；`S(1…5) = 1, 6, 21, 107, 47,176,870`；n = 6 仍是开放问题。
- `TREE(1) = 1`，`TREE(2) = 3`，`TREE(3)` 极大；`SSCG(3) > TREE(3)`。
- 折叠值：Madore `ψ(0) = ε₀`，`ψ(Ω) = ζ₀`；Buchholz `ψ₀(0) = 1`，`ψ₀(Ω₁) = ε₀`；
  `Γ₀ = ψ(Ω^Ω)`，`SVO = ψ(Ω^(Ω^ω))`，`LVO = ψ(Ω^(Ω^Ω))`，`BHO = ψ(ε_{Ω+1})`。
- 强度表：PrSS → ε₀；PSS → BO；BM4 → α_BM。

---

## 7. 本书的体例与可信度分级

- **两层写法**：直觉层（画面、可以不精确）与严格层（定义、定理、证明，每步可核对）。
- **四色框**：蓝（核心观念）· 绿（定义）· 红（易错，例如「常见误算」「常见夸大」）· 黄（慢速讲解）。
- **明确标注状态**：正文反复区分「定理」「Lean 形式化」「社区分析」「未核实」；引用折叠公式时必须连同约定一起引用（Madore 与 Buchholz 的 ψ 不同，`ψ(0)` 一个是 ε₀、一个是 1）。
- **「验证说明」**：作者（们）用独立脚本做有限范围穷举复核，并明确承认有限检验不能代替证明（例：PrSS 长度 ≤11 的 82,499 条序列；Veblen 项 2,506 个；0-Y 与 BM4 比较 2,048,808 次；BM4 标准式判据在若干行数×列数范围内比对）。
- **诚实标注未完成处**：如「两行 BM4 的序数赋值没有手工推出来，需以 Hunter 论文为依据，本文暂未覆盖」；「Y 序列展开没有实现，未复算」；「未核实」的文献结果单独标出。
- **「选读」**：第 3 章后半与第 4 章标注为查阅材料，不是通读正文。

---

## 8. 参考文献与校订记录

**参考文献 23 条**（书中 [1]–[23]），主干包括：

- Freund, *Unprovability in Mathematics: A First Course on Ordinal Analysis*（arXiv:2109.06258）
- Rathjen & Sieg, *Proof Theory*（SEP, 2024）
- Massmann & Kwon, *Extending the Veblen Function*（arXiv:2310.12832）
- Cantor's Attic：Madore's ψ、Buchholz's ψ 条目
- Buchholz, *A New System of Proof-Theoretic Ordinal Functions*（APAL 32, 1986）
- **Hunter, *Well-Orderedness of the Bashicu Matrix System***（arXiv:2307.04606v3, 2024）
- EgoFakeFantasy 等，BMS-Well-Ordering-Lean（GitHub）
- **Goucher, *The proof-theoretic ordinal of Z₂ and the Bashicu matrix system***（Lean 工程 `apgoucher/z2_eq_bm4`，2026）
- Phyrion1343 等，0Y-Well-Ordering-Lean（GitHub）
- The bbchallenge Collaboration, *Determination of the fifth Busy Beaver value*（arXiv:2509.12337）
- Moews, Bignum Bakeoff（2001）；Rayo, Big Number Duel（2007）；Laver（1995）；Hamkins & Lewis（2000）；Koepke（2005）；Buchholz & Wainer（1987）；Kirby & Paris（1982）；Cichoń（1983）；Rathjen, *Goodstein revisited*（2014）

**校订记录**（本版据《新手教程 202711（修 1）》审校报告修订）：合并重复章标题；调整第 22–24 章顺序；摘要单独起页；修正 `H_{ε₀}(n)` 公式、LVO 的例子等；清理第 5 编机翻术语（Laver 表、链式箭头、不可达基数等）；重新排版第 4 章选读正文。
