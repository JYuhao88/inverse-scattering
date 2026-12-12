# 第二轮研究报告　真实双壁与严格正对偶

2026 年 12 月 12 日　[接管审计](README.md) · [第一轮](round-one.md) · [完整依赖图](index.html#b1e1c767f285c6ff) · [验证记录](../../experiments/devcloud/README.md)

**最小情形的普遍严格正性仍未证出，一般唯一性与严格反例均未得到。** 本轮解决了如何从一个局部秩三点构造严格正对偶，并证明在指定最小情形这也是必要条件。剩下的几何问题是双壁是否一定强制出现这样的点。独立反驳得到一个真实单壁构造，它对任意外壁都能复制秩退化及全部单壁通量。下一步需要真正利用内壁，不宜继续叠加同一类守恒恒等式。

## 1　原问题和本轮的范围

固定任意 \(k>0,\ d\in S^2\)。障碍物为三维非空、有界、连通、光滑开域，各自外域连通。入射 \(e^{ikd\cdot x}\) 相同，总场在各自壁上为零，散射场满足 Sommerfeld 出射条件。原问题问全体观测方向上的复远场相等是否必有障碍物相同。为证明所有 \(d\) 下的唯一性，对每个不同的候选对排除存在任何一个匹配的 \(d\) 即可。针对预先指定的 \(d\)，还须实际核对恢复的方向与它相同。

本轮主问题取 \(\overline I\subset O\) 严格嵌套，夹层 \(Q=O\setminus\overline I\) 连通。记 \(m\) 为 \(k^2\) 的完整实 Dirichlet 本征空间维数。由一组实基的外壁 Neumann 迹生成出射单层势，在 \(O\) 内的评价行记为 \(F\)，像空间记为 \(E\)，\(\dim_{\mathbb C} E=m\)。令
\[
 E_0=E,\quad E_{n+1}=\{f\in E_n:\partial_j f\in E_n,\ j=1,2,3\},\quad
 r=\dim_{\mathbb C}\bigcap_n E_n .
\]
主要攻关的是 \(m=2,\ r=1\)，不假设对称性、谱序号上界、凸性或星形。以下的内点数据来自候选的本征模态计算，不能解释成几台远场接收器的测量。

## 2　严格对偶的构造

在 \(W=E+\sum_j\partial_j E\) 上找 Hermitian 算子 \(Y_j\) 使
\[
 2\Re\sum_j\langle Y_j f,\partial_j f\rangle>0\qquad (0\ne f\in E).
\]
由[第一轮的完整驻定核判据](differential-core.md)，严格对偶存在等价于该对候选没有任何实方向匹配。现在得到了两种具体构造。

**方法一，求一次偏导。** 在 \(W\) 上取到 \(E\) 的正交投影 \(\Pi\)，设
\[
 G=\sum_j H_j^*H_j,\qquad H_j=(1-\Pi)\partial_j|_E .
\]
对实源层势 \(m\le3\) 已证 \(\ker G=E_1=E_\infty\)，维数至多一。这消除了预先计算整条微分链的需要。若 \(G\) 可逆，取 \(Y_j=H_j\Pi+(H_j\Pi)^*\) 即可。若有核，取单位核向量 \(u\)，则 \(\partial_j u=ikz_j u\)，\(z\cdot z=1\) 为双线性关系。二维时补单位正交向量 \(v\)，对偶可显式构造成
\[
 f=xu+yv\quad\Longrightarrow\quad k^2(|z|^2-1)|x|^2+2|y|^2 .
\]
其中 \(|z|^2-1=2|\Im z|^2\)。当 \(z\) 实时任何 Hermitian 对偶都会在 \(u\) 上为零。[一步稳定与任意方向维数界](round-two-first-step.md) · [精确二次型，见第 5 节](round-two-moments.md)

**方法二，在任意内球寻找三点。** 以下等价性只在 \(m=2,r=1\) 这条分支使用。令 \(P(x)=F(x)^*F(x)\)。下列判据等价。
\[
\begin{aligned}
 &\text{这对候选没有实方向匹配}\\
 {}\iff{}&\exists\,x_0:\ \operatorname{rank}_{\mathbb R}dP(x_0)=3\\
 {}\iff{}&\exists\,x_+,x_-,x_0:\ P(x_+)+P(x_-)-2P(x_0)\succ0 .
\end{aligned}
\]
这三个点可以取在任意预先给定的内球中。沿两条线段积分点值行的外积，就得到 \(Y_j\)。两个点的零和组合永远不够。关键物理输入是换基后的第二个场必为 \(\bar p_z+h\)，其中 \(h\) 为**非零**且在无穷远衰减的整场。由相位等值线与带漂移的 Bochner 公式证明微分秩的二分。[完整证明与三角不等式判据](round-two-sites.md)

## 3　其余结果怎样改变判断

|问题|本轮能确认的内容|尚未得到的结论|
|---|---|---|
|只保留对角强度是否会产生伪解|[二维实源层势](round-two-diagonal.md)中 \(X\succeq0,\ FXF^*=1\) 自动秩一。至多五个仿射张成点就可做精确凸检验，无须假设稳定线。证明用到了虚部的全空间衰减和 Fourier 零测支撑。|抽象二维 Helmholtz 空间存在伪解。一般高维不能直接用同一论证。五点的优势是凸性，第一轮非凸检验在二维只需几乎任意四点。|
|高阶实通量能否区分实谱和复谱|[偶阶矩](round-two-moments.md)在两种情况下惯性相同。减去唯一有限阶确定的连续矩后，残差的秩一或异号秩二才能区分两者。[奇矩](round-two-challenge.md)能恢复候选方向或方向轴。|两壁同一守恒通量不能当作两份独立的正耗散。高阶恢复依赖几何，尚无普遍强制异号的结论。|
|仅靠真实外部 DtN 与所有这些通量能否证明正性|[单壁对照](round-two-control.md)对任意真实声软外壁取实际总场的两个实相位，精确实现 \(m=2,r=1\) 的层势空间、实方向及全部单壁奇偶恒等式。|该构造没有提供共同的内 Dirichlet 壁或完整夹层二重本征空间。它否决单壁推理，不能否决原题。|
|横交能否产生同一最小难例|[逐室单射](round-two-crossing.md)给出每个有侧标的差异室都至少需要两个允许模态。按原先的横交几何、弱界面及逐室 \(H^2\) 条件，总维数 \(m<4\) 已可构造严格对偶。|每室都活跃且总维数较大时仍未排除。不能把两侧各自的严格对偶直接相加。|

## 4　闭合一般证明仍缺什么

~~~mermaid
flowchart TD
 A["同一 k,d 下不同障碍物全复远场相等"] --> B["公共外域相同 · 已有几何归约"]
 B --> N["严格嵌套"]
 B --> X["可达横交及两侧拼接"]
 N --> D["完整夹层模态维数 m"]
 D --> S["m 至多 3 · 一次微分即稳定"]
 S --> Z["G 正定或有非实方向 · 已排除"]
 S --> T["m=2 且 r=1"]
 T --> P["有秩三点 · 三点严格对偶"]
 T --> Q["缺口 N2 · 真实双壁为何不能处处秩至多二"]
 D --> H["缺口 N3+ · m=3 的实线及 m≥4 的实平面波"]
 X --> C["任一室维数小于二 · 已排除"]
 X --> L["缺口 X · 所有室都活跃时的共同实入射"]
 F["单壁物理对照 · 秩至多二且所有单壁通量通过"] -. "限制可用假设" .-> Q
 classDef open fill:#ffe1d6,stroke:#ab3419
 class Q,H,L open
~~~

**最小缺口 N2。** 由两张真实壁的条件，能否证明
\[
 \mathcal J(x)=\det[\operatorname{tr}(\partial_iP(x)\partial_jP(x))]_{i,j=1}^3
 \quad\text{在 }O\text{ 中不恒为零？}
\]
在 \(m=2,r=1\) 下它与所需严格性等价。这个标量没有未知入射方向，求值只用真实层势和一阶导数，但把全称命题改成这个形式本身不构成排除证明。若有一对真实候选能严格证明 \(\mathcal J\equiv0\)，还须核验完整重数与稳定线，并从核恢复实方向，才能给出原题的反例。

**研究取舍。** 此轮确实排除了低总维横交和若干伪解机制，三点定理解决了局部构造的充分性与必要性。没有消除原题的全称几何假设。下一步最有价值的是把单壁对照当成检验标准，寻找依赖第二壁的非局部约束。例如把外部两个实相位的共同向内延拓、内壁共同零迹、夹层完整重数放在同一方程中，检验它们是否排斥秩退化。若一条新推理也能在单壁对照上逐句成立，它就不能给出所需矛盾。本次止于第二轮，不启动持续循环。

## 5　核验记录

三条并行工作线分别检查逐室约束、压力反驳与 Lean 的抽象代数，再交叉核查三点、五点及一步稳定证明。以下七项在原 Danus 项目逐项经隔离 AI 审稿接受，原始命题、证明、前驱、审稿报告与哈希均随仓库保留。书面补充在各笔记另标范围。

|主题|Danus 事实及校验回执|
|---|---|
|逐室秩约束|[d879a17a3bedb4fc](../../experiments/danus/signed-runs/round2-chamber/receipt.json)|
|偶阶补偿与直接对偶|[120ee383b81f6623](../../experiments/danus/signed-runs/round2-even-moments/receipt.json)|
|奇阶通量约束|[2b841f2bb4883df0](../../experiments/danus/signed-runs/round2-odd-pressure/receipt.json)|
|二维对角刚性|[269311682d1a300c](../../experiments/danus/signed-runs/round2-diagonal/receipt.json)|
|三点对偶与秩分岔|[b1e1c767f285c6ff](../../experiments/danus/signed-runs/round2-three-sites/receipt.json)|
|真实单壁对照|[669a3985142efb76](../../experiments/danus/signed-runs/round2-one-wall-control/receipt.json)|
|一次筛选与复方向维数界|[b3f9ff0a980c2cdb](../../experiments/danus/signed-runs/round2-first-step/receipt.json)|

Lean 4 内核复核范围如下。

- [TwoModeFirstStep](../../InverseScattering/TwoModeFirstStep.lean) 在排除全空间共同消去方向、给定通过筛选的向量上混合导数交换的前提下，证明二维一次筛选即稳定。[公理记录](../../experiments/devcloud/20261212T034505Z-7fd6df0c/lean-target-axioms.log)
- [TwoModeStrictDual](../../InverseScattering/TwoModeStrictDual.lean) 从一维稳定空间、二维输入空间得到显式 Hermitian 对偶与谱判据。[公理记录](../../experiments/devcloud/20261212T032445Z-b179535d/lean-target-axioms.log)
- [TwoModeFluxSign](../../InverseScattering/TwoModeFluxSign.lean) 在指定的谱归一化与系数前提下验证补偿矩阵异号与严格正性等价。[公理记录](../../experiments/devcloud/20261212T032850Z-68d3c110/lean-target-axioms.log)
- [TwoModeThreeSite](../../InverseScattering/TwoModeThreeSite.lean) 验证三行满足指定关系后的严格正性和两点不可能性。[公理记录](../../experiments/devcloud/20261212T033759Z-d8eaec25/lean-target-axioms.log)

[最终全库构建](../../experiments/devcloud/20261212T034505Z-f94af60a/run.log)完成 4,061 项，专项公理仅见 propext、Classical.choice、Quot.sound。旧 TwistingRimPeriod.lean 的弃用导入警告仍在。物理层势、全空间刚性、三点的存在性、Green 通量及其与 Lean 输入的连接仍是书面证明。没有使用浮点残差或数值样例作为严格证据。

[离线图](index.html)保留接管时冻结快照，另用 [extend.py](extend.py) 和相邻 Danus 虚拟环境更新分轮记录。截至验证 ID 016963dd959ec8e3，合并图为 1,597 个节点、6,599 条原生直接依赖。图中按第一轮、第二轮分开筛选。这些数字只用于复查完整性。
