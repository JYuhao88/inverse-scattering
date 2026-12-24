<a name="top"></a>

# 单平面波反散射研究结论

[中文主页](../../README.zh-CN.md) · [English](../../README.md) · [逐轮结论](rounds.md) · [更正与撤回](corrections.md) · [Danus 命题](danus.md) · [论文](../papers.md) · [原始问题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**截至第 1541 轮，一般连通问题仍然开放。** 现有工作中，有些结果直接排除原题中的一类异对，有些构造只差一项原始条件。两类结果的量词不同。

| 序号 | 阅读主题 | 检索编号 |
| --- | --- | --- |
| 01–13 | [几何、频率与容量](#a) | A01–A13 |
| 14–21 | [固定异对和双侧拼接](#b) | B01–B08 |
| 22–29 | [反例及条件对照](#c) | C01–C08 |
| 30–35 | [撤去辅助入射与紧性](#d) | D01–D06 |
| 36–44 | [压力稳定性与零集](#e) | E01–E09 |

<details>
<summary>展开 44 条标题，点击可跳至原文</summary>

**A　几何、频率与容量**

- [01 任一件容量小，另一件任意](#a01)
- [02 任一件装进一个球](#a02)
- [03 接近第一球根](#a03)
- [04 多个相距很远的主体](#a04)
- [05 只有两体重叠部分小](#a05)
- [06 球和双凸体](#a06)
- [07 一件为旋转体，入射斜交或正交于轴](#a07)
- [08 轴向旋转体](#a08)
- [09 高频同测的代价](#a09)
- [10 允许凹陷的全频邻域](#a10)
- [11 任意拓扑下的有限频带稠密性](#a11)
- [12 两壁很近的非凸例族](#a12)
- [13 互不包含时只限制交集容量](#a13)

**B　固定异对和双侧拼接**

- [14 场相等的范围](#b01)
- [15 差室必须容纳两个实相](#b02)
- [16 严格嵌套的完整匹配](#b03)
- [17 相交时的双侧弱拼接](#b04)
- [18 同一数据的候选个数](#b05)
- [19 固定异对的异常方向](#b06)
- [20 旋转交集和隐藏口袋](#b07)
- [21 更强的零集充分条件](#b08)

**C　反例及条件对照**

- [22 体势精确匹配](#c01)
- [23 特制入射的嵌套反例](#c02)
- [24 指定单束下的双分量构造](#c03)
- [25 为什么不能只给原数据补一座桥](#c04)
- [26 连接路径的障碍](#c05)
- [27 有限匹配与逐件唯一可以并存](#c06)
- [28 共振和双壁零迹均不够](#c07)
- [29 外部论文和本项目的关系](#c08)

**D　撤去辅助入射与紧性**

- [30 小压力撤束](#d01)
- [31 外壁紧性和内壁返回](#d02)
- [32 实际下降的终点](#d03)
- [33 改用双壁代价](#d04)
- [34 内壁高频起皱](#d05)
- [35 子午截面的几何分离](#d06)

**E　压力稳定性与零集**

- [36 弱误差怎样作用于真实场](#e01)
- [37 三维低幂陷阱](#e02)
- [38 公开零壁的正则性](#e03)
- [39 严格嵌套双环的复零曲线](#e04)
- [40 固定真件的正距离与退化](#e05)
- [41 小容量真件的全局零集](#e06)
- [42 严格嵌套时对全部室模的定量下界](#e07)
- [43 相交时的单侧界](#e08)
- [44 两侧压力同时趋零的剩余情形](#e09)

</details>

按主题连续编号 **01–44**。保留 A01–E09 作为原文交叉引用和离线检索编号。[完整时间线](rounds.md)另按轮次列出，覆盖早期探索、失败尝试和中间改写。另见[核验范围](../verification.md)。

同一证明可以支持多项推论。**文稿**指项目的纸笔候选，包括已有内部复核的版本。**条件**表示结论只在列出的附加前提下成立。**机辅**标出需要计算证书的步骤。**实验**只陈述计算观察。除注明的经典推论外，应回到原文检查假设、依赖及复核记录。

## 问题与记号

令 $`\mathcal D`$ 为非空、有界、连通、边界为 $`C^\infty`$、外域 $`X_D=\mathbb R^3\setminus\overline D`$ 连通的三维域。固定一次实验，$`k\gt 0`$，$`d\in S^2`$。

```math
\begin{gathered}
p(x)=e^{ikd\cdot x},\qquad u_D=p+u_D^s,\\[2pt]
(\Delta+k^2)u_D=0\quad\text{in }X_D,\qquad u_D|_{\partial D}=0,\\[2pt]
u_D^s(r\omega)=\frac{e^{ikr}}{r}a_D(\omega;d,k)+O(r^{-2}).
\end{gathered}
```

散射场满足 Sommerfeld 出射条件。写 $`A_D=a_D(\cdot;d,k)`$，保留全部观测方向的**复数值**。目标是判定

```math
\begin{gathered}
\forall k\gt 0,\ \forall d\in S^2,\ \forall D_1,D_2\in\mathcal D,\\[2pt]
A_{D_1}=A_{D_2}\ \Longrightarrow\ D_1=D_2.
\end{gathered}
```

只要一组满足全部条件的严格反例即可否定这个命题。下文 $`B_R`$ 是半径 $`R`$ 的球，$`\mathrm{cap}`$ 按 Newton 核 $`1/|x-y|`$ 归一，$`\mathrm{cap}(\overline B_R)=R`$。尺寸和容量界分别作用于 $`kR`$ 和 $`k\mathrm{cap}(\overline D)`$。换形状时，二者不能互换。

<a name="a"></a>

## A　哪些几何可用一束波区分

<a name="a01"></a>

### 01 任一件容量小，另一件任意

**A01 · 机辅候选**　单件判据为

```math
\begin{gathered}
k\,\mathrm{cap}(\overline I)\le\frac{41}{50}\\[2pt]
\Longrightarrow\quad
\forall O\in\mathcal D,\quad A_O=A_I\Rightarrow O=I.
\end{gathered}
```

对手的位置、拓扑、曲率和共振均不另加限制。旧界是 $`77/125`$。新证书控制一个核不等式，Lean 只查末端代数。这里没有断言 $`41/50`$ 最优。[旧界](../../notes/reassessment-149/pair-313.md) · [主稿](../../notes/reassessment-149/pair-1539.md) · [能量](../../notes/reassessment-149/estimate-1539.md) · [核证书](../../notes/reassessment-149/kernel-1539.md) · [审查](../../notes/reassessment-149/audit-1539.md)

<a name="a02"></a>

### 02 任一件装进一个球

**A02 · 机辅候选**　若 $`\overline I\subset\overline B_R(x)`$ 且 $`kR\le53/20`$，则可排除任意不同合法对手。第 21 轮的对应界为 $`5/2`$。球心可自由选取。细长体可能满足 A01 而不满足 A02。[早期双模界](../../notes/audit-20261212/round-twenty-one-double.md) · [柱面接触](../../notes/reassessment-149/angled-1489.md) · [后续补证](../../notes/reassessment-149/decision-1490.md)

<a name="a03"></a>

### 03 接近第一球根

**A03 · 机辅、存在性常数**　存在绝对 $`\delta,\tau\gt 0`$，若一件装在 $`kR\le\pi+\delta`$ 的球内且有不同同测件，则其 $`k\mathrm{cap}(\overline I)\le\pi-\tau`$。因此容量严格大于后一个界时可辨识。近临界同测假设还推出截断出射算子在统一复邻域内的逆界。常数未数值化。[主稿和复查](../../notes/reassessment-149/decision-1491.md)

<a name="a04"></a>

### 04 多个相距很远的主体

**A04 · 条件、机辅依赖**　缩放到 $`k=1`$ 后，允许任意有限多个半径 $`53/20+\eta`$ 的球。若球心满足 $`\max_i\sum_{j\ne i}|x_i-x_j|^{-1}\lt \eta`$ 且球外材料的逐格带权容量和按原稿一致小于 $`\eta`$，则可排除任意异件。这里 $`\eta\gt 0`$ 取充分小的绝对常数。允许细长连接，直径和总体积没有统一上界。[多中心](../../notes/reassessment-149/sparse-1492.md) · [外伸材料](../../notes/reassessment-149/thorn-1492.md)

<a name="a05"></a>

### 05 只有两体重叠部分小

**A05 · 机辅候选**　令 $`G`$ 是 $`X_1\cap X_2`$ 的无界分支，$`P`$ 是其余全部有界分支之并，$`K=\overline D_1\cap\overline D_2`$。下列任一条件足以辨识这对障碍物。

```math
\begin{aligned}
K\cup\overline P&\subseteq\overline B_R(x),& kR&\le 12/5,\\[2pt]
P=\varnothing,\quad K&\subseteq\overline B_R(x),& kR&\le 53/20 .
\end{aligned}
```

第一行允许隐藏流体。后续稿在附加局部谱或入口估计下，只把切换截面计入球内。口袋体积趋零仍可能需要正容量的切面。[固定对](../../notes/reassessment-149/fold-1494.md) · [截面及反模型](../../notes/reassessment-149/decision-1495.md)

<a name="a06"></a>

### 06 球和双凸体

**A06 · 文稿**　球参考有独立零集论证。更一般的双凸稿允许两体任意尺寸、光滑凸而曲率局部为零。仅一件凸而另一件任意时，双凸论证不直接适用。[球](../../notes/ball-nodal-rigidity.md) · [双凸几何](../../notes/reassessment-149/pair-631.md) · [论文 PDF](../../output/pdf/convex-single-wave.pdf)

<a name="a07"></a>

### 07 一件为旋转体，入射斜交或正交于轴

**A07 · 文稿**　若 $`d`$ 不平行于该轴，另一件可任意。把原点移至轴上后，远场球谐系数还给出旋转对称的充要判据

```math
\exists C\lt \infty,\qquad |A_{\ell m}|\le \frac{C^{\ell+1}}{\ell!\,|m|!}\quad (|m|\le\ell).
```

轴向入射需要别的条件。[混合角阶](../../notes/reassessment-149/mixed-673.md) · [角增长 PDF](../../output/pdf/angular-growth.pdf)

<a name="a08"></a>

### 08 轴向旋转体

**A08 · 条件**　有号子午壁无任何实解析开弧时，轴向单束的外部子午零点局部有限，三维非零集道路连通，排除任意合法异件。结合 A07，这类参考体覆盖所有方向。标准解析环体不满足该前提。[复核](../../notes/reassessment-149/review-1085.md) · [共轴论文沿革](../../papers/coaxial/README.md)

<a name="a09"></a>

### 09 高频同测的代价

**A09 · 文稿**　固定两个光滑参考体，可取各自的有限阶光滑邻域及常数 $`c,k_0\gt 0`$。邻域内的异件若在 $`k\ge k_0`$ 同测，至少一件同时满足

```math
\begin{aligned}
\Vert\partial_\nu u\Vert_{L^2(\partial D)}&\ge e^{ck},\\[2pt]
k^{-1}\Vert\partial_\nu u\Vert_{L^1(\partial D)}&\ge e^{ck},\\[2pt]
\Vert u\Vert_{L^2(B_R\cap X_D)}&\ge e^{ck}.
\end{aligned}
```

因此两件都有适当多项式上界时排除高频同测。任意俘获几何未获这种上界。[高频稿](../../notes/reassessment-149/all-1029.md)

<a name="a10"></a>

### 10 允许凹陷的全频邻域

**A10 · 条件**　对归一到直径一、重心在原点的光滑紧凸体族，存在有限 $`m`$ 和 $`\eta\gt 0`$，使各自做小于 $`\eta`$ 的 $`C^m`$ 法图扰动，再独立平移、旋转或缩放，所得类内任意两件全频逐束唯一。依赖双凸和高频稿。[全频邻域](../../notes/reassessment-149/family-1030.md)

<a name="a11"></a>

### 11 任意拓扑下的有限频带稠密性

**A11 · 文稿**　对任一原型 $`D`$、任一光滑邻域和任一有限 $`K\gt 0`$，可选邻域内同拓扑解析体 $`O`$，使 $`0\lt k\le K`$ 和所有 $`d`$ 下均排除任意异件。逻辑顺序为 $`\forall K\,\exists O_K`$。这既不固定 $`O_K`$，也不把结论传回 $`D`$。[构造](../../notes/reassessment-149/band-1205.md) · [延拓上限](../../notes/reassessment-149/mesh-1208.md)

<a name="a12"></a>

### 12 两壁很近的非凸例族

**A12 · 文稿**　新的调和薄壳族内件严格凸，外件有主曲率低于 $`-1/25`$ 的开片，壁距为 $`1/(4n)+O(n^{-2})`$。每个充分大的固定 $`n`$ 都能对所有 $`k,d`$ 区分这两件。另有带径向斜率和间距要求的双壁判据。[调和壳](../../notes/reassessment-149/decision-1530.md) · [径向壁](../../notes/reassessment-149/radial-777.md)

<a name="a13"></a>

### 13 互不包含时只限制交集容量

**A13 · 机辅候选**　仍用 [A05](#a05) 的 $`K,P`$。对于两件互不包含的固定异对，第 1541 轮给出两条充分条件

```math
\begin{aligned}
 k\mathrm{cap}(K\cup\overline P)&\le 2/3,\\[2pt]
 P=\varnothing,\qquad k\mathrm{cap}(K)&\le 89/100 .
\end{aligned}
```

任一行成立就排除同测。允许相切和任意大的实体，交叠区可很细且延伸很远。只有已知两真实场在整个口袋相同时，才能先删去该口袋再取闭包。$`89/100`$ 不适用于嵌套异对。[交集容量](../../notes/reassessment-149/overlap-1541.md) · [干涉项](../../notes/reassessment-149/optical-1541.md) · [核与算术核查](../../notes/reassessment-149/audit-1541.md)

[回到目录](#top) · [逐轮原始结论](rounds.md)


<a name="b"></a>

## B　任意固定异对的约束

<a name="b01"></a>

### 14 场相等的范围

**B01 · 经典推论**　对同一束入射，Rellich 引理和唯一延拓给 $`A_1=A_2\iff u_1=u_2`$ 于 $`G`$。这一步没有给出隐藏口袋 $`P`$ 中的场相等。两件闭包分离时可把两侧的散射修正拼成整出射解，只能为零，与入射波在真壁上不消失矛盾。[证明图](../../notes/reassessment-149/graph.md)

<a name="b02"></a>

### 15 差室必须容纳两个实相

**B02 · 文稿**　令 $`Q_i=X_i\setminus\overline G`$，取任一非空连通分支 $`C\subset Q_i`$。若同测，$`\Re u_i,\Im u_i`$ 在 $`C`$ 中是两个线性独立的实 Dirichlet 模。线性相关会延拓至整个 $`X_i`$，与远处行波矛盾。因此

```math
m_C=\dim\ker(-\Delta_C^D-k^2)\ge2,\qquad \lambda_3(C)\le k^2.
```

第二式还用了连通室首根简单。只找到一个重根不能决定真实入射能否产生所需的模。[室内检验](../../notes/reassessment-149/filters.md) · [原始接触审查](../../notes/audit-20261212/high2.md)

<a name="b03"></a>

### 16 严格嵌套的完整匹配

**B03 · 等价判据**　对 $`\overline I\subset O`$，置 $`Q=O\setminus\overline I`$，取外件的同一个外法向 $`\nu_O`$。则

```math
\begin{gathered}
A_I=A_O\\[2pt]
\iff\quad\exists v\in\ker(-\Delta_Q^D-k^2),\\[2pt]
\partial_{\nu_O}v=\partial_{\nu_O}u_O\quad\text{on }\partial O .
\end{gathered}
```

反向把夹层模接到真实外场。零迹和同向法导相等消去界面分布。要在完整复本征空间中比较整张外壁，有限个矩或先选两模均不够。[嵌套证明](../../notes/audit-20261212/nested.md)

<a name="b04"></a>

### 17 相交时的双侧弱拼接

**B04 · 等价判据**　在原稿的分区及迹条件下，令 $`U`$ 为填充体在 $`G`$ 中的同一真实外场，$`B_H(f,g)=\int_H(\nabla f\cdot\nabla g-k^2fg)\,dx`$。两侧分别要有 $`w_i\in H^1_0(Q_i)`$，同时满足

```math
\begin{gathered}
B_{Q_i}(w_i,\psi)+B_G(U,\psi)=0,\\[2pt]
 \forall\psi\in C_c^\infty(X_i),\quad i=1,2.
\end{gathered}
```

一个隐藏口袋可在两份室模中分别出现。一般边界宜直接用 B01 和室内检验，避免额外假设接触边上的光滑性。[早期拓扑](../../notes/audit-20261212/xhigh.md) · [双侧源项](../../notes/reassessment-149/glue-1535.md)

<a name="b05"></a>

### 18 同一数据的候选个数

**B05 · 文稿**　固定可实现的完整复远场和实验，合法候选的集合有限。后续构造给有限深度的分支筛选，每一步移除一整个共振非零分支。有限个候选仍可能多于一个。筛选使用精确延拓和极限，未给有限采样的稳定重建法。[第 104 轮](../../notes/audit-20261212/round-104.md)

<a name="b06"></a>

### 19 固定异对的异常方向

**B06 · 文稿**　写 $`\mathcal Z=\lbrace d:A_1(d)=A_2(d)\rbrace`$，$`K_F=\ker(F_1-F_2)`$ 作用在有限复方向测度上。任一差室重数 $`m`$ 控制 $`\dim K_F\le m`$。各个异常方向的点质量线性独立，故 $`|\mathcal Z|\le m`$。乘以次数至多 $`\lceil m/3\rceil`$ 的所有多项式再要求仍落入核，可恰好筛出这些点质量的张成空间。只查 $`L^2`$ 密度会漏掉单束。[测度筛选](../../notes/reassessment-149/filters.md) · [角度消失阶](../../notes/audit-20261212/round-five.md)

<a name="b07"></a>

### 20 旋转交集和隐藏口袋

**B07 · 条件**　互不包含且非空闭交集绕某轴旋转不变，入射与轴不平行时，任何同测反例必须有非旋转口袋。还不能让同一个非零实投影在所有这些袋中分别按非零实常数成比例。旋转口袋无需预设场关系。[几何与拓扑复核](../../notes/reassessment-149/decision-1502.md)

<a name="b08"></a>

### 21 更强的零集充分条件

**B08 · 文稿**　将实际总场在材料内补零，记 $`Z_D^{\ast}=\lbrace u_D\ne0\rbrace`$。若某件的 $`Z_D^{\ast}`$ 道路连通，则对手不能伸出该件。若每件都有此性质，交换角色即得唯一。反过来，仅找到有界非零分支仍需构造合法闭壁并验证真实法向数据。[方向图 §3](../../notes/reassessment-149/graph.md) · [相位与非零分支](../../notes/reassessment-149/literature/nodes-phase.md)

<a name="c"></a>

## C　哪些反例改变了原题条件

| 模型 | 单平面波 | 每件实体连通 | 精确全复远场 | 另需核对 |
| --- | --- | --- | --- | --- |
| 原题所需的反例 | 是 | 是 | 是 | 两件不同，真空声软，光滑且外域连通 |
| 特制 Herglotz 入射 | 否 | 是 | 是 | 入射为方向叠加 |
| 共用分离反射体 | 是 | 否 | 是 | 每组含两个分离实体 |
| 真空内件逐级逼近 | 是 | 是 | 只保证逼近 | 每一级可通过指定的有限检验 |
| 非负体势 | 是 | 改变了模型 | 在原稿条件下可匹配 | 更换了内部方程 |

<a name="c01"></a>

### 22 体势精确匹配

**C01 · 条件**　在解析外壁及第三根等假设下，允许非负体势能实现匹配。把体势换回光滑声软材料是另一个实现问题。[第 929 轮](../../notes/reassessment-149/match-929.md)

<a name="c02"></a>

### 23 特制入射的嵌套反例

**C02 · 文稿**　对每个 $`k\gt 0`$，可选非零实解析角密度 $`g`$ 和严格嵌套实心环体，使同一入射

```math
p_g(x)=\int_{S^2}e^{ik\omega\cdot x}g(\omega)\,dS(\omega)
```

产生相同非零复远场。夹层恰二重，真实两相张满本征空间。原题的方向测度是单个 $`\delta_d`$。[构造与限制](../../notes/reassessment-149/herglotz-971.md)

<a name="c03"></a>

### 24 指定单束下的双分量构造

**C03 · 候选证明，已有内部复算**　对每个给定 $`k,d`$，稿件构造实解析实心环体 $`\overline I\subset O`$，以及与 $`\overline O`$ 正距的共同反射体 $`C`$，使

```math
\begin{gathered}
A_{I\cup C}=A_{O\cup C}\ne0,\\[2pt]
|\pi_0(I\cup C)|=|\pi_0(O\cup C)|=2.
\end{gathered}
```

每组的流体外域连通。正是实体连通性这一项尚未满足。[早期方案](../../notes/reassessment-149/meridian-proposal.md) · [多反射体](../../notes/reassessment-149/focus-1004.md) · [单反射体](../../notes/reassessment-149/screen-1006.md) · [独立复算](../../notes/reassessment-149/restart-1068.md)

<a name="c04"></a>

### 25 为什么不能只给原数据补一座桥

**C04 · 条件**　按原稿顺序选取充分精确的调制、足够大尺度和轴距，对该族指定远场 $`A_{\ast}`$，外域连通的光滑实现最少需要两个实体分量。结论只适用于这些数据，重新设计别的数据仍然可能。[分量下界](../../notes/reassessment-149/gap-1036.md)

<a name="c05"></a>

### 26 连接路径的障碍

**C05 · 条件**　穿过特定正则零片的小容量管网会破坏原机制。另有远端弱星形、近端极限和慢变截面条件下的长连接带排除。尚未排除所有接法。[穿越](../../notes/reassessment-149/crossing-1187.md) · [细线](../../notes/reassessment-149/wire-1200.md) · [长连接带](../../notes/reassessment-149/decision-1509.md)

<a name="c06"></a>

### 27 有限匹配与逐件唯一可以并存

**C06 · 反模型**　无预置内件，解析 $`O`$ 且 $`\lambda_3(O)\lt k^2`$，可令每级 $`\overline{I_j}\subset O`$ 通过允许的有限 Cauchy 射流、远幅射流和满秩模态检验，并逼近完整远幅。每件 $`I_j`$ 仍可逐件唯一。因而 $`\Vert A_{I_j}-A_O\Vert \to0`$ 不保证存在某个 $`j`$ 使两者相等。[有限检验](../../notes/reassessment-149/joint-935.md) · [逐件唯一](../../notes/reassessment-149/exact-1195.md)

<a name="c07"></a>

### 28 共振和双壁零迹均不够

**C07 · 反模型与机辅**　四腔双相放大可以和逐件唯一并存。另在轴距 $`17`$、模数 $`\log(7/4)`$ 的非圆双壁盒中，区间证书确认精确二重轴谱弧，同时排除了指定谱位等条件下的纯束零失配。两项判断针对不同物理量。[四腔](../../notes/reassessment-149/four-1222.md) · [二重根弧](../../notes/reassessment-149/level-1457.md) · [压力排除](../../notes/reassessment-149/oval-1457.md)

<a name="c08"></a>

### 29 外部论文和本项目的关系

**C08 · 文献对照**　第 1508 轮对照 [Wu 与 Yang 的预印本 v1](https://arxiv.org/abs/2612.38266v1)。其三维构造也保留一个分离反射体，中心组件与本库环体的几何不同。文献审读没有复验其全部振荡估计。上述 C03、C04 是本库另行撰写的稿件，不能把两种构造的审查范围合并。[审读记录](../../notes/reassessment-149/decision-1508.md) · [局部核查](../../notes/reassessment-149/shellwu-1508.md)

[回到目录](#top) · [双分量导读](../two-components.md)


<a name="d"></a>

## D　从辅助入射回到真实单束

以下结果主要在指定的轴对称双环分支上成立。辅助入射由方向测度表示。撤束指把额外部分精确降至零，同时保留原定平面波和双壁条件。各稿的代价函数不同。

<a name="d01"></a>

### 30 小压力撤束

**D01 · 条件**　在第 1406 轮的正则二重轴谱框架和指定紧集 $`\mathcal K`$ 内，存在 $`r_{\ast}(\mathcal K)\gt 0`$。若已有实际根且真实外压差 $`0\lt r\lt r_{\ast}`$，可沿真实弧把辅助测度的总变差降至零，允许固定正定 Gram 矩阵。尚未给出落入此区间的合格起点。辅助量较大时的压缩结果也没有保证能进入该区间。[起始框架](../../notes/reassessment-149/build-1406.md) · [小压力撤束](../../notes/reassessment-149/decision-1455.md)

<a name="d02"></a>

### 31 外壁紧性和内壁返回

**D02 · 条件**　第二轴谱位、模数下界和压力、Gram 上界等条件可控制外壁，并阻止两壁碰撞。若压力趋零，可提取精确变分匹配。内端填孔后若为光滑闭 Jordan 盘，才能按此路线得到合法严格嵌套反例。仍缺趋零列和内壁正则性。[极限论证](../../notes/reassessment-149/limit-1456.md) · [复核](../../notes/reassessment-149/decision-1456.md)

<a name="d03"></a>

### 32 实际下降的终点

**D03 · 条件与实验**　控制模数、谱秩和完整 Gram 后，可沿指定规则选择下降段。正终值仍可能伴随辅助盘局部耗尽，极限柱出现有限条解析裂缝，辅助量在各固定分布阶失控。小路长预算下存在正终值。计算中压力下降只支持相应路径上的数值趋势。[谱秩](../../notes/reassessment-149/rank-1458.md) · [裂缝](../../notes/reassessment-149/slits-1458.md) · [计算范围](../../notes/reassessment-149/decision-1458.md)

<a name="d04"></a>

### 33 改用双壁代价

**D04 · 条件**　允许模数变化、保持指定原子和完整零迹等约束时，修正代价 $`J_\epsilon`$ 有界、可达降幅趋零并且内件本身光滑合法返回，才有相应反例提取论证。此处没有 D03 的小总路长保证。加高阶惩罚也可能制造正终值。[极值稿](../../notes/reassessment-149/extremal-1459.md) · [反模型](../../notes/reassessment-149/roughend-1459.md) · [复核范围](../../notes/reassessment-149/decision-1459.md)

<a name="d05"></a>

### 34 内壁高频起皱

**D05 · 反模型与量词更正**　固定起点外压 $`E\gt 0`$，可以使内壁周长趋于无穷、归一内压读数 $`B_I\to0`$，而外压仍任意接近初值。对 $`J_\epsilon`$ 的趋优列只得到

```math
0\le\epsilon E_jB_{I,j}\le J_j-m\longrightarrow0.
```

由此除去 $`E_j`$ 需要 $`\liminf E_j\gt 0`$。$`m\gt 0`$ 本身不够。每段有限路径合法也不能推出无限拼接有合法终点。[原稿](../../notes/reassessment-149/return-1460.md) · [反向审查](../../notes/reassessment-149/audit-return-1460.md) · [采用的量词](../../notes/reassessment-149/decision-1460.md)

<a name="d06"></a>

### 35 子午截面的几何分离

**D06 · 条件**　对离轴紧集内的严格嵌套双环，保留内盘直径下界和第二轴谱位，若实际外壁压力差按未平均面积的 $`L^{p_j}`$ 趋零，$`1\le p_j\le\infty`$，则壁距和模数有正下界。再有双倍开柱和光滑内端填充时可作相应提取。未提供这样的趋零列。[证明与勘误](../../notes/reassessment-149/decision-1498.md)

<a name="e"></a>

## E　三维压力、零集和可恢复性

以下把**压力**记作总场的法向导数。外壁比较始终取同向法线。压力失配与测量远场误差属于不同的量。

<a name="e01"></a>

### 36 弱误差怎样作用于真实场

**E01 · 文稿**　两侧分别把室模和实际外场接起来，方程误差是公开片上的面源。外域响应估计把实际场的体积分离传给全部室模的压力距离。仍需找出能对目标几何成立的非零体积分离。[源项](../../notes/reassessment-149/glue-1535.md) · [响应](../../notes/reassessment-149/response-1535.md) · [压力距离](../../notes/reassessment-149/distance-1535.md)

<a name="e02"></a>

### 37 三维低幂陷阱

**E02 · 条件与反模型**　按原文局部小跳假设，若 $`p_j\ge3/2`$ 且有场的局部 $`L^2`$ 控制，可以恢复局部总变差。另一方面存在 $`p_0\gt 1`$，对 $`1\lt p\le p_0`$ 有逼近同心球对的例子，二至四根仍恰三重，两边压力各自按该幂趋零，完整迹空间的 $`L^1`$ 距离却有正下界。两段之间仍有空档，未证 $`3/2`$ 最优。[三维小跳](../../notes/reassessment-149/3djump-1499.md) · [低幂反模型](../../notes/reassessment-149/snow-1499.md) · [复核](../../notes/reassessment-149/snowcheck-1499.md)

<a name="e03"></a>

### 38 公开零壁的正则性

**E03 · 条件**　在真件光滑收敛和实验收敛的前提下，取两实相的形式射流。若位于真壁，先除去共同的法距因子。最大公因子是单位时公开零壁不能到达，一阶时局部只留唯一光滑图且逐阶紧。高阶时仅抽取一支有局部反模型。[射流与复核](../../notes/reassessment-149/decision-1515.md)

<a name="e04"></a>

### 39 严格嵌套双环的复零曲线

**E04 · 条件**　离轴实心旋转环、轴向入射、严格嵌套同测时，相关正规化分支的两个复投影均有界，内壁必须有非空实解析开弧。投影有界尚未证明曲线紧，也没有推出整壁解析。[选弧](../../notes/reassessment-149/decision-1519.md) · [整支限制](../../notes/reassessment-149/decision-1521.md)

<a name="e05"></a>

### 40 固定真件的正距离与退化

**E05 · 条件**　严格嵌套时，若真内壁上有一个压力正则点可经非零分支接到无穷远，则对所有严格外件及其全体夹层模有统一正压力距离，常数可依赖真件和实验。反向提取仍有高阶半定接触和内部高次公因子的例外。后续将远端权重放宽到 $`(1+|y|^2)^{-1/2}`$。[紧性及返回](../../notes/reassessment-149/decision-1536.md) · [临界角域](../../notes/reassessment-149/decision-1537.md) · [加权版本](../../notes/reassessment-149/decision-1538.md)

<a name="e06"></a>

### 41 小容量真件的全局零集

**E06 · 机辅依赖**　在 A01 的条件下，补零后的非零集连通。对任意紧集 $`L`$，还有

```math
k^3|L|\ge 2|B_\pi|\quad\Longrightarrow\quad
 \sup_{\partial L}|u_I|\gt 1/2000.
```

原稿使用 $`(1-\delta)k\mathrm{cap}(L)\le C_{\ast}\lt 791/200`$，其中 $`\delta=\sup_{\partial L}|u_I|\lt 1`$。这是一条边界幅度界，尚无从含噪远场恢复几何的稳定模。[推导](../../notes/reassessment-149/pair-1539.md)

<a name="e07"></a>

### 42 严格嵌套时对全部室模的定量下界

**E07 · 机辅依赖**　设 $`k\mathrm{cap}(\overline I)\le41/50`$，$`\overline I\subset O`$，$`Q=O\setminus\overline I`$。令

```math
\begin{gathered}
t(v)=\frac{k}{4\pi}\int_{\partial O}
\left|\partial_{\nu_O}u_O-\partial_{\nu_O}v\right|\,dS,\\[2pt]
\varepsilon_0=\frac{1}{384\cdot4000^9}.
\end{gathered}
```

则第 1540 轮候选为

```math
\inf_{v\in\ker(-\Delta_Q^D-k^2)} t(v)
\ \ge\ \min\lbrace k\mathrm{cap}(\overline O),\varepsilon_0\rbrace .
```

允许零模及任意复线性组合。若本征空间非零，右端可取 $`\varepsilon_0`$。若 $`\lambda_2(Q)\le k^2`$，则可取 $`1/4000`$。下界很小，只承担严格分离的逻辑作用。[主稿式 (5)](../../notes/reassessment-149/pair-1540.md) · [单相位](../../notes/reassessment-149/phase-1540.md) · [复核](../../notes/reassessment-149/audit-1540.md)

<a name="e08"></a>

### 43 相交时的单侧界

**E08 · 条件、机辅依赖**　缩放到 $`k=1`$，以 $`H=\mathbb R^3\setminus G`$ 表示整个填充体，区别于 A05 的闭交集。令 $`t_I`$ 为 $`X_I\cap\partial G`$ 上实际公共外场与该侧室模同向法导的总变差除以 $`4\pi`$。下列两种情况分别给出

```math
\begin{gathered}
\mathrm{cap}(\overline I)\le41/50,\quad |H|\ge2|B_\pi|
\quad\Longrightarrow\quad t_I\gt1/4000,\\[6pt]
\mathrm{cap}(\overline I)\le37/50,\quad
\exists f\ne0,\ \mathrm{supp}\,f\subset H,\ R(f)\le1\\[2pt]
\Longrightarrow\quad t_I\gt1/300 .
\end{gathered}
```

低能试验指支撑于 $`H`$ 的非零 $`H^1`$ 函数，Rayleigh 商不超过一。只在一侧有容量假设时，不能直接交换两侧的压力结论。[响应式 (1)](../../notes/reassessment-149/uniform-1540.md) · [几何应用 §2](../../notes/reassessment-149/pair-1540.md)

<a name="e09"></a>

### 44 两侧压力同时趋零的剩余情形

**E09 · 必要条件**　在上条的单位尺度，$`37/50\lt c=\mathrm{cap}(\overline I)\le41/50`$，若填充体支持一次低能试验、公共接触荷趋零且两侧失配都趋零，则按原稿的序列结论，两侧都须有非零基态、共享隐藏流体，两个相位模 $`\pi`$ 有正间隔。尚未排除这种退化。[式 (7) 及其后续](../../notes/reassessment-149/pair-1540.md) · [结论范围](../../notes/reassessment-149/decision-1540.md)

## 仍待判定的两件事

- **唯一性方向**需要在一般固定异对上排除 B03 的整壁匹配或 B04 的双侧同时拼接。已知的正距离下界还有容量、几何或非零通路前提。
- **反例方向**需要一个完整合法的精确实现。C03 缺实体连通，D01 缺小压力起点，D02、D04、D06 缺可达的趋零或趋优序列及对应的光滑返回。

[回到目录](#top) · [逐轮查证](rounds.md) · [修订记录](corrections.md) · [全部未决问题](../../OPEN_GAPS.md) · [最新交接](../../CURRENT_STATE.md)
