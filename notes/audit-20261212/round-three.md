# 第三轮研究报告　第二张共同零迹壁能否迫使内场秩三

2026 年 12 月 12 日　[接管审计](README.md) · [第二轮结论](round-two.md) · [离线依赖图](index.html#c63da9488f6a20d4) · [验证记录](../../experiments/devcloud/README.md)

**结论。没有证明真实嵌套双壁必使 \(\mathcal J\not\equiv0\)，也没有得到原题的严格反例。** 本轮找到了一个四维实空间上的半正定二次型，它的秩只能是零或一。秩一恰好给出第二轮所需的秩三内点。尚缺的是不预设复方向的前提下，用第二张共同零迹壁排除零型。跨壁通量本身已经严格正，但真正要判定的是它与一个方差的差额。

## 1　目标与量词

原题仍然固定任意 \(k>0,\ d\in S^2\)，三维障碍物非空、有界、连通、光滑，外域连通。入射同为 \(e^{ikd\cdot x}\)，声软总场零迹，散射场满足 Sommerfeld 条件，比较全观测球面的完整复远场。没有要求另一照明、另一频率或形变后的远场也相同。下面的辅助正问题用来检验候选几何。

本轮核心分支是严格嵌套 \(I\Subset O\)，夹层 \(Q=O\setminus\bar I\) 连通，全部实 Dirichlet 模态空间在 \(k^2\) 处恰好二维。取任意实基 \(w_1,w_2\)，其外壁 Neumann 迹生成的出射单层势在 \(O\) 内的评价行记为 \(F\)，复张成空间记为 \(E\)。假设三偏导共同稳定空间 \(E_\infty\) 一维。记
\[
 P=F^*F,\qquad
 \mathcal J(x)=\det [\operatorname{tr}(\partial_iP\,\partial_jP)]_{i,j=1}^3.
\]
由[第二轮三点定理](round-two-sites.md)，在此分支 \(\mathcal J\equiv0\) 等价于存在某个实单位入射方向匹配。对指定 \(d\) 还须检查恢复的方向是否为该 \(d\)。一般唯一性还需排除高重数嵌套和横交双方同时活跃的情形。

## 2　直接尝试证明严格正性

**第一步，独立给定两壁的边值。** 对实偶球面多项式 \(p\)，先对模态施加 \(P_p=p(\partial/(ik))\)，取其在内外壁的值 \(x_j,y_j\)。共振使普通 Dirichlet 逆失效。利用完整二重条件，四个数据各自可作单壁提升恰好只要求一个标量方程
\[
 L(p)=B_{\partial O}(w_1,P_p w_2)=0,\qquad
 B_\Gamma(f,g)=\int_\Gamma(f\partial_\nu g-g\partial_\nu f).
\]
这里每壁均取各自实体外法向。令 \(T\) 把内壁给值、外壁给零且正交于所有夹层模态的解送到其外壁法向导数。外壁自身响应因自伴性抵消，得到
\[
 \mathcal C_Q(p)=\int_{\partial O}(y_1 T x_2-y_2 T x_1)=L(p^2).
\]
这一恒等式同时标出了方法的限制。内壁决定 \(T\)，可是这个特定组合又等于同壁守恒通量。两边不能当作两份独立约束。[跨壁提升推导](round-three-transfer.md)

**第二步，分离两种正性。** 稳定线由 \(e^{ikz\cdot x}\) 生成，\(z=X+iY,\ z\cdot z=1\)。令 \(c\) 为其层势系数，\(\delta=\det[\Re c,\Im c]\ne0\)，\(A\) 为拼接解的散射远场，\(C=4\pi A(\bar z)/k,\ t=\Im C=\int |A|^2>0,\ \mu=\int p|A|^2/t\)。对相容试验有
\[
 \boxed{\frac{\delta}{k}\mathcal C_Q(p)=
 \int_{S^2}(p-\mu)^2|A|^2+\frac{|C|^2}{t}\,[\Im p(\bar z)]^2 .}
\]
第一项对每个非常数试验严格正，两种谱都能通过。第二项才区分真实方向与复指数。直接使用出射耗散只能证明前一类正性。

**第三步，消去未知入射方向和系数。** 由完整模态的面源远场及[有限阶校准](round-two-moments.md)，可得到
\(h_0=(|A(\omega)|^2+|A(-\omega)|^2)/(2\delta)\)，令 \(\tau=\int h_0\)。对 \(p_B=\omega^{\mathsf T}B\omega\)，用
\(\langle M,B\rangle_F=L(p_B)/k\) 定义 \(M\)。该矩阵无迹、可逆。取实对称矩阵中同时正交于 \(I_3,M\) 的四维空间，令
\[
 \mathfrak g(B)=\operatorname{sign}(\tau)\left[
 \frac{\mathcal C_Q(p_B)}k-\int p_B^2h_0+\frac{(\int p_B h_0)^2}{\tau}
 \right].
\]
\(\mathfrak g\) 是一个平方乘正系数。其最大单位值 \(G_*\) 等于任意四个标准正交基方向上数值之和。校准阶数可依赖几何，四个方向是校准后的检验数目。推导给出
\[
 G_*\ge
 2|\tau|\,|X|^2|Y|^2\,s_{\min}(M)^2/\|M\|_F^2,\qquad
 G_*>0\iff Y\ne0\iff\mathcal J\not\equiv0 .
\]
**该下界仍含未知的 \(|Y|^2\)**，不能由它推出全称结论。[四维差项的证明与核验](round-three-gap.md)

## 3　主动反驳与独立核查

|尝试|本轮得到的结论|对证明路线的影响|
|---|---|---|
|用跨壁算子的紧性使传递消失|[两壁迹代价](round-three-cost.md)证明，只要存在实现，对任意重数都有维数至少 \(\eta N^2\) 的试验空间，两端迹范数同时至少为 \(e^{\beta N\log N}\) 乘角向范数。|单位角向试验没有给出有界的壁上输入，紧性反证失效。|
|用真实跨壁正通量排除匹配|[同一双壁上的出射对照](round-three-control.md)证明，独立选择出射解即可实现任意正定二次型。即使使用同一束不匹配入射，其真实微分族也能在有限余维子空间上给出有界的严格正方差。|必须保留两项实相位都是同一夹层的共同零迹模态、两端数据逐项来自这些模态及完整相容空间。该对照没有满足这些要求。|
|比较高阶平均与极值|在稳定线归一化基下，实方向的最大特征值趋于偶部辐射强度最大值。非实方向恰有一个例外值按 \(e^{2N\operatorname{arsinh}|Y|+o(N)}\) 增长。|弱谱分布和正负号都不足以控制这个例外值。|
|固定 \(k\)，只把内壁往外移|[双壁相对算子](round-three-challenge.md)的两支负谱大小能区分实方向与非实指数。真实方向时首项矩阵由内壁法向迹确定。|这一步真正读取了第二壁。匹配本身不要求移动后继续匹配，非零导数不能排除孤立零点。|
|比较改变频率与转动入射|[角向余核](round-three-pressure.md)确定了光滑或一致误差下恰好两个复约束和精确距离，\(H^s\) 在 \(s\le1\) 时失去这两个约束。|有限孔径或弱误差下的逼近不保证实现。还可构造通过三个实一阶约束、却无法由分布入射精确生成的真实局部形变。|

作为两份独立推导的核对，设只动内壁，速度 \(V\ge0\) 光滑非零，远场差的一阶导数为 \(B\)。按角向笔记的两个泛函 \(Z,Y_{\rm obs}\)，令 \(\epsilon\) 为形变幅度，\(L_\epsilon=\log(1/\epsilon)/(2\log\log(1/\epsilon))\)。若真实匹配，内壁形变笔记的两负特征值绝对值 \(\mu_\pm\) 满足
\[
 \lim_{\epsilon\downarrow0}\mu_\pm L_\epsilon^2/\epsilon
 =\int_{\partial I}V|q_i|^2\pm\left|\int_{\partial I}V q_i^2\right|
 =-4\pi Z(B)\pm4\pi|Y_{\rm obs}(B)| .
\]
这里 \(q_i\) 为实际内壁 Neumann 迹。最后一个等号是两份笔记的书面合并推论。它校对了法向和远场常数，不能作为另外一次独立排除。

## 4　剩余证明义务与取舍

~~~mermaid
flowchart TD
 A["真实嵌套双壁 · 全部二重 · 稳定线一维"] --> B["同一组模态的两壁数据"]
 B --> C["相容提升 · 跨壁通量等于 L(p²)"]
 C --> D["严格正方差加非负平方"]
 D --> E["标定后只需四维二次试验"]
 E --> F["差项秩一 · J 不恒零 · 三点严格对偶"]
 E --> G["差项秩零 · 真实单方向匹配"]
 H["缺口 · 从同一模态的两壁零迹排除秩零"] -.-> G
 K["放宽对照 · 保持双壁和出射却允许独立选场"] -. "不能据此排除秩零" .-> H
 A --> S["仅移动内壁的两支谱渐近"]
 S -. "已区分但尚未排除实谱" .-> H
 classDef open fill:#ffe1d6,stroke:#ab3419
 class G,H open
~~~

- **消除了哪些附加要求。** 相容提升显式处理了共振核，四维比较不需预先输入 \(d,c\)。两壁代价下界不限制谱重数。核心等价判据仍使用 \(m=2,r=1\)，没有消除原题的全称几何要求。
- **哪些结论实质更强。** 新增了内壁形变的谱渐近、余核完备性、两端代价及真实出射反驳。四维检验和 \(\mathcal J\) 在真假判定上等价，没有排除整个新几何类别。
- **最具体的缺口。** 对所有真实候选证明至少一项 \(\mathfrak g(B_j)>0\)，或在一对完整合格的几何上严格实现四项全零并恢复真实方向。即使解决这一点，一般定理还有高重数和横交分支。
- **下一步判断。** 暂停增加压缩通量的阶数。更值得检查的是未作配对前，两端点值和法向迹能否来自同一对模态的整套微分关系。跨壁算子仅在压缩后失去了内壁的独立信息。形变结果可作为独立检验，不能用变形后的等远场作前提。本轮止于此，没有开启下一轮。

## 5　审稿与形式验证

[依赖图](index.html)按轮次可筛选。原始审计快照未改。第三轮截止验证 a01e2162b812b0ce，共 1,603 个事实、6,618 条声明依赖，仅用于对账。以下记录均为独立模型对提交文本的审查，数学证明与附加推论的范围在各笔记另标。

|Danus 接受事实|原生校验回执|
|---|---|
|跨壁响应与方差|[c8a42caa5b624e1e](../../experiments/danus/signed-runs/round3-transfer/receipt.json)|
|四维差项与下界|[c63da9488f6a20d4](../../experiments/danus/signed-runs/round3-quadratic-gap/receipt.json)|
|两端代价与谱分布|[dec52f0b972e10a1](../../experiments/danus/signed-runs/round3-jet-cost/receipt.json)，[原稿退回](../../experiments/danus/signed-runs/round3-jet-cost/original/verification.json)后补足外域估计|
|内壁形变的两支谱|[0a775bfea9e633c8](../../experiments/danus/signed-runs/round3-challenge/receipt.json)|
|频率导数和角向余核|[65d6c55dc288a427](../../experiments/danus/signed-runs/round3-pressure/receipt.json)|
|同一双壁上的放宽对照|[d465cd4daf8ae145](../../experiments/danus/signed-runs/round3-outgoing-control/receipt.json)|

三名代理并行开展反证、独立谱分析及 Lean 形式化。跨壁公式与形变估计另经交叉复核。四维差项第一次调用验证服务返回 HTTP 500，未入图，原文重试后已通过。

- [TwoWallFluxTransfer](../../InverseScattering/TwoWallFluxTransfer.lean) 验证自作用消去、联合单射、跨壁秩与有限秩近似门槛。[公理审计](../../experiments/devcloud/20261212T040237Z-3c379276/lean-target-axioms.log)
- [TwoWallFluxVariance](../../InverseScattering/TwoWallFluxVariance.lean) 验证方差分解代数、等号条件和相容校正。[公理审计](../../experiments/devcloud/20261212T040429Z-432d636f/lean-target-axioms.log)
- [TwoWallQuadraticGap](../../InverseScattering/TwoWallQuadraticGap.lean) 验证约束投影、最大值、行列式排除与条件距离界。[公理审计](../../experiments/devcloud/20261212T040956Z-135860fd/lean-target-axioms.log)

[最终全库构建](../../experiments/devcloud/20261212T040956Z-5e66c2ad/run.log)完成 4,064 项，[源码清单](../../experiments/devcloud/20261212T040956Z-5e66c2ad/source-sha256)覆盖三份新模块与入口。22 项专项公理检查仅见 propext、Classical.choice、Quot.sound。旧 TwistingRimPeriod.lean 的弃用导入警告仍在。物理 PDE、层势、非局部传递、谱渐近与角向校准仍为书面论证。没有将数值近似用作严格证明。
