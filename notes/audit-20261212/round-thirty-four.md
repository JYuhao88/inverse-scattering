# 第三十四轮　双壁的二次积分能否迫使四维差项严格为正

2026 年 12 月 13 日，上海时间 · [上轮](round-thirty-three.md) · [审计索引](README.md) · [依赖图](index.html#01d2089cc7274af6) · [用量](round-thirty-four-usage.json)

**一般唯一性仍未解决，没有严格反例。** 对每个固定 \(k>0\)、实单位方向 \(d\)，比较任意两个非空有界连通光滑三维声软域，各自外域连通。只给同一束 \(e^{ikd\cdot x}\)，总场 Dirichlet 迹为零，散射修正满足 Sommerfeld 条件，已知整张观测球的复散射远场相同。目标是证明两域相同，或构造满足全部条件的两个不同域。

最重要的纠偏发生在[第三轮四维差项](round-three-gap.md)。若严格嵌套双壁有一个非标量共同二次积分，且完整夹层重数 \(m=2\)、微分稳定空间维数 \(r=1\)，那么 **\(G_*=0\)**，两壁还必须有共同旋转轴。这组前提是否能同时实现未知。此时要证明唯一性，必须证明这条稳定线根本不能存在。对没有非标量积分的一般壁，本轮没有迫使 \(G_*\) 取任何一侧。

## 1　固定几何本身得到了什么排除

取实对称矩阵场 \(K\)，其二次式由实矩阵 \(A=A^\mathsf T,B=B^\mathsf T,C\) 给出，
\[
 n\cdot K(x)n=(x\times n)\cdot A(x\times n)
        +2(x\times n)\cdot Cn+n\cdot Bn .
\]
若在指定壁上 \(K\nu\parallel\nu\)，称为保法线。该式沿直线不变，保法线使其在镜面反射下也不变。证明用精确波动方程。令 \(H=\operatorname{div}(K\nabla)\)。对于零迹解 \(u\)，写 \(W=(K\nu)_{\rm tan}\)，有壁上恒等式
\[
 Hu=2W\cdot\nabla_{\partial D}(\partial_\nu u)
       +(\operatorname{div}_{\partial D}W)\partial_\nu u.
\]
这把两壁上同一组模态的 Cauchy 数据接到一个与 Laplace 对易的算子。若没有保法线的几何条件，也可以在每张壁的每一列实际模态上独立检查右端是否为零。

| 已能检验的前提 | 必要结论或排除 | 本轮新增边界 |
|---|---|---|
| 一间差异室中 \(H\) 保持完整同频空间 | 实方向匹配要求 \(A=\alpha dd^\mathsf T,\ Cd\parallel d\) | [允许任意重数及室边界形状](round-thirty-four-orbit.md) |
| 严格嵌套且两张完整壁保法线 | 实匹配时共同积分空间只有标量，或由标量与绕同一真实对称轴的旋转场平方张成 | [混合项 \(C\) 也被分类](round-thirty-four-tensor.md) |
| 一间差异室的稠密光滑边界片保同一个 \(K\)，\(\operatorname{rank}A\ge2\) | 排除所有正频率和实方向 | [两个真实光滑横交体的精确例子](round-thirty-four-facet.md)，均无连续旋转轴 |
| \(m=2,r=1\)，两张完整壁保非标量 \(K\) | 非实稳定方向不可能，若稳定线存在则只能给轴向实匹配 | [直接使用同一对实模态](round-thirty-four-stable.md) |
| 一张完整壁保非标量 \(K\)，一间相应差异室的完整同频空间在 \(H\) 下不变且限制自伴 | 排除每个非实 \(z\cdot z=1\) 的指数匹配 | [去掉 \(m=2,r=1\) 限制](round-thirty-four-complex.md)，双壁保法线时自动满足算子条件 |
| 同轴双壁子午面为指定圆盘且法向构成的两弧满足正性及凸边界条件 | 任意两独立实轴对称同频模态至少有三条共同离轴零环，第二轴对称谱单重，匹配要求 \(k^2\ge\lambda_4^{\rm ax}\) | [节线、涡旋及几何条件](round-thirty-four-vortex.md)，尚不能删掉凸弧条件 |

其中第三行只需实际场的全部迭代仍为零迹，未假定棱角室内每个弱模态都有全阶正则性。第五行只排除**非实**方向，单靠这一行不会排除题设实入射。严格嵌套时两壁若有不属于共同轴型的非标量积分，结合第二、五行和单层势跳跃，得到整个微分稳定空间为零。此结论消除了谱重数限制，仍有明确几何前提。

### 最关键的纠错

非实方向上，初稿从迭代多项式的两个纯幂系数消失就推出两个矩阵对角元相等。[第一次审稿](../../experiments/danus/signed-runs/round34-complex/original/verification.json)指出这里还差一个整数差，支撑点的高度项不能丢。修订后对升次算子
\[
 D_+=-ka(u+v)(u\partial_u-v\partial_v)+\alpha u+\beta v,\qquad ka\ne0
\]
使用 \(D_+^N1=0\)。两坐标轴分别给 \(\alpha=ka n,\ \beta=-ka n'\)，\(n,n'\ge0\)。在第三条直线 \(u+v=0\) 上逐次作用只剩乘法，所以 \(\alpha=\beta\)，两个整数都为零。由此才能用实体的正宽度排除非实方向上的非零二次旋转块。[修订证明](round-thirty-four-complex.md) · [对应 Lean 引理](../../InverseScattering/ConcentratedWall.lean)

## 2　局部改动后还能否通过重调实验保持匹配

**精确匹配。** 若固定 \(B\)，改动的 \(A\not\subset B\)，则任意有限个半径趋零的球内改变 \(A\)，只要仍为题设类别且改动非零，在任何预先给定的有界正频率范围内，充分小后都不能匹配。球心可漂移，可同时加料和挖入，可触及交线。更一般地，挤在旧壁薄领圈内且在每个旧公开单壁面保留正面积公开部分也足够。核心是[把所有调参后的解放进同一个固定室](round-thirty-four-face.md)，频率和方向因而只剩有限个。完全隐藏的内体没有这间室。

**定量分离。** 两体可各选一个相异点独立作单侧改动。若它们在所有原匹配时法导非零，则任意开观测片中某有限个读数给[真实能量量级的下界](round-thirty-four-wall.md)，允许极小孔口，无统一曲率、斜率和厚度界。临界点可改用[全阶接收导数](round-thirty-four-public.md)。严格嵌套时外壁没有单点例外，横交时每张壁每个实验至多 \(1+\lfloor(\sqrt{1+8\ell}-1)/2\rfloor\) 个单点例外，\(\ell\) 为实验的局部代数重数。一般高阶估计需要场差能量有幂次下界。对有限型挖入，[光滑除法](round-thirty-four-face.md)把误差相对化，可以撤去这一下界，仍需相应有限列空间与参数响应无交。推广到全正频率的地方均另列了高频截止假设。

**完全隐藏的内壁。** 对严格嵌套且线性孤立的原匹配，完整重数二、三时自动线性孤立。分别计算两壁改动前后在旧实验下两个实相的能量矩阵 \(P_I,P_O\)，把挖入记正、扩张记负。若调参后的新差为 \(o(E)\)，\(E=\operatorname{tr}(P_I+P_O)\)，则
\[
 \sigma_I P_I-\sigma_O P_O+2k_0(k-k_0)M=o(E),
\]
其中 \(M\succ0\) 来自同一夹层模态的实虚两列。[推导和任意轴对称壁点的应用](round-thirty-four-gram.md)给出两项限制。

* 只动一壁且趋于秩一时不能配平。原始两壁同轴时，这排除任意点挖入和有界斜率的法向扩张，即使法导为零，修改后也可失去对称性。在极点和其他偶数阶点，[多次法线收缩](round-thirty-four-screen.md)进一步去掉扩张图的斜率界。
* 若内壁真实法导在某点有简单复零点，两个实相的能量可以用非负光滑挖入剖面配平。[所有归一化残差的可达集合](round-thirty-four-criterion.md)给出 \(o(E)\) 消去的充要条件，涉及两列接收壁导数、频率导数、两个**实**方向调节系数以及点值列。这里只构造了逼近给定残差的形变序列，输入中仍假设旧匹配存在。

## 3　反例压力测试和下一步

[双球冠构造](round-thirty-four-moment.md)给出任意多层真实光滑嵌套体，对同一有限相干叠加入射全部零散射，而在该频率每对体的单个平面波远场差对所有方向有统一正下界。它直接否定了从窄角区相干抵消提取单束匹配的推论。另一个[薄屏反模型](round-thirty-four-screen.md)显示，局部 Helmholtz 方程、轴对称和零壁值仍允许两个实相的延拓代价同阶。模型在整个平面为零，不能来自真实单波总场。没有构造原题反例。

**下一步保留两个固定几何问题。**

1. 在一般 \(m=2,r=1\) 且仅有标量二次积分时，从真实双壁法导出发，证明至少一项校准后的跨壁响应具有严格差项，或给出全部差项为零且单层势确实产生指定实平面波的实例。必须解释为什么这对特殊模态使某个非平凡算子保持其零迹，或者放弃依赖有限阶算子的论证。任意壁并不自动有非标量积分。
2. 对保留的共同轴分支，需要排除轴向单波激发的两实零阶模态同时为夹层零迹，即使 \(k^2\ge\lambda_4^{\rm ax}\)。可优先检验从物理外场延拓来的涡旋符号是否与双壁节线相容。高重数继续用实际场的有限轨道，横交检验能否不要求整张壁保法线。

本轮有固定几何全频排除和对错误推论的反例，未触发连续两轮仅等价改写的换线条件。后续不把第三节的近似消去或第二节中形变后的分离外推到未动的原始匹配点。

## 4　核验、检索及投入

原生 Danus 的 [22 项新事实及依赖](index.html) 经独立 AI 文字核验。保留四次退回，分别是[临界点的前提表述](../../experiments/danus/signed-runs/round34-critical/original/verification.json)、[凸弧的记号和前驱](../../experiments/danus/signed-runs/round34-convex/original/verification.json)、[公开面解析性来源](../../experiments/danus/signed-runs/round34-face/original/verification.json)、[复方向系数错误](../../experiments/danus/signed-runs/round34-complex/original/verification.json)。两次网关 HTTP 500 未入图，[涡旋任务](../../experiments/danus/signed-runs/round34-vortex/gateway-error/receipt.json)的原日志还有一条提示被标记的记录，[临界点任务](../../experiments/danus/signed-runs/round34-critical/gateway-error/receipt.json)也单列保存。图计 1,977 条已接受事实、7,621 条声明依赖。图的边表示声明引用，不能替代对 PDE 证明本身的核查。

[最终 Lean 4 构建](../../experiments/devcloud/20261212T223543Z-ac95eaa8/run.log)通过 4,139 项，有旧模块 TwistingRimPeriod 的弃用警告。[七项公理检查](../../experiments/devcloud/20261212T223543Z-ac95eaa8/lean-target-axioms.log)只列 propext、Classical.choice、Quot.sound。覆盖频率求值、两相缺口和隐藏点系数消失、变分响应差、能量展开、余项吸收以及三线递推。外部 Helmholtz 方程、几何分类、极限及完整主定理没有在此形式化。

[用量快照](round-thirty-four-usage.json)记录目标累计 18,678,527 tokens，较上轮快照增加 825,530。28 次原生核验的 CLI 日志报 1,690,636 tokens，第 4 至 34 轮这一口径累计 27,530,156。口径可能重叠，无法分出非缓存计费量，不相加。主要数学收益是高重数下的条件排除、纠正 \(G_*\) 的推断方向，以及精确区分原始匹配、形变后匹配和一阶残差消去。

复查了 [Shoal 上的原题](https://shoal.club/JYuhao88/single-wave-inverse-obstacle-scattering)和 [Danus 开源工作流](https://github.com/frenzymath/Danus)。近期的[平面 Schrödinger 单次边界测量结果](https://arxiv.org/abs/2610.12206)允许针对两种配置构造能区分它们的边界数据，无法直接处理三维预先指定的平面波。实际迁移使用了 [Ishikawa 所述的光滑预备定理](https://www.math.sci.hokudai.ac.jp/~ishikawa/GooIshikawaProcKobeKyoto2015-HP.pdf#page=31)。本次检索范围内没有发现覆盖原问题全部量词的可核验证明或反例。
