# 第七十一轮　任意有限组角积分可以精确相等，完整远场仍不同

[审计入口](README.md) · [上一轮](round-seventy.md) · [证明依赖图](index.html#3a83e58ffa58a529) · [第 41 轮判据](round-forty-one-cross.md) · [对抗审查](round-forty-one-audit.md)

**原问题仍开放。** 固定任意 \(k>0\) 和实单位方向 \(d\)，比较三维有界非空连通光滑声软域，各自外域连通。只给一束 \(e^{ikd\cdot x}\)，零总场 Dirichlet 迹与 Sommerfeld 出射修正，问全观测方向复远场相同是否必然两域相同。本轮在两个方向上越过了上一轮的限制。

1. 能让同一真实实验的任意预选有限组球谐系数**精确相同**，同时保留完整远场的严格差异。内体随这组系数改变。
2. 在第二 Dirichlet 特征值附近，若发生全角精确匹配，在明确的相位条件下，两个独立实相都必须至少指数放大。由此得到局部通路限制和真实散射极点的必要条件。还能去掉上轮单次仿射检验对基准壁实解析性的要求。

## 1　反例方向最接近原题的一步

固定光滑外体 \(I\)，只要求它包含半径严格大于 \(\alpha/k\) 的闭球，其中 \(\alpha=4.493409\ldots\) 是球 Bessel 函数 \(j_1\) 的首正零点。固定实际方向 \(d\)。给任意有限组复线性独立的 \(b_i\in L^2(S^2;\mathbb C)\)，存在光滑严格嵌套的 \(J\Subset I\)，使夹层连通、在 \(k^2\) 处完整 Dirichlet 重数恰为二，且
\[
 \int_{S^2} b_i(\omega)(A_J(\omega)-A_I(\omega))\,d\omega=0
       \quad(1\le i\le N),\qquad A_J\not\equiv A_I.
\]
读数还能取遍零的一个小邻域。可以同时要求外壁两份真实 Cauchy 数据和全角远场在任意预设有限阶范数中误差任意小。内外壁保持一条正宽领圈，物理内场两实相可以同时任意大。构造先保完整二重谱，调节许多通道的传输，再以有限维联合求根校正投影后的**真实**散射数据。不需要管径参数的解存在连续单值分支。

[中文构造及逐步证明](round-seventy-one-tail.md) · [原生核验](../../experiments/danus/signed-runs/round71-tail/verification.json)

这里的量词是对每组有限检验各找一个 \(J\)。若依次匹配全部前 \(N\) 阶，这列 \(J_N\) 的几何正则性和解算子范数都没有统一控制。不能交换为某个固定 \(J\) 同时匹配所有阶。第 41 轮可以对**给定实体对**选有限个辅助读数做严格判别，也没有推出所有比较体可使用同一组物理读数。这两个结论相容。

另有一项必须保留的例外。按 \(e^{ikr}A/r\) 归一，若读数同时含前向点值 \(A(d)\) 与权重 \(\overline{A_I}\) 的复积分，则由光学定理
\[
 \|A_J-A_I\|_2^2=
 \tfrac{4\pi}{k}\Im(A_J(d)-A_I(d))
       -2\Re\int_{S^2}\overline{A_I}(A_J-A_I).
\]
这两项相同就已强制全角相同。点值不属于上述 \(L^2\) 权重类。[加入任意有限点值与角导数的加强稿](../../experiments/danus/signed-runs/round71-tail-jets/proposal.json)讨论这种例外及其余读数的配平。该稿有两次肯定文字意见，均未入图。

## 2　真实零成本列需要付出的代价

以下使用第 70 轮的物理中心 \(D\)，屏蔽势在实体取一，外侧解衰减的 \((-\Delta+1)V=0\)，\(\mu_X=(-\Delta+1)V_X/(4\pi)\)。设 \(\overline I_n,\overline D\subset B_L\)，\(\mu_{I_n}\rightharpoonup\mu_D\)，比较体 \(J_n\Subset I_n\) 精确匹配，\(\limsup k_n^2\le\lambda_2(D)\)。当 \(D\) 是球时，允许任意位置大小的不同 \(J_n\)，上轮证明最终严格内含。下列结论没有把基准体条件强加在移动壁上。

| 结果 | 排除了什么 | 仍需要什么 |
|---|---|---|
| [相位分离](round-seventy-one-phase.md) | 对任意固定光滑中心，在至多有限个实方向之外排除秩二极限。还可在任一壁片内保第二特征值完整二重地形变，使所有实方向的相位分离。 | 固定中心的有限例外尚可能存在。秩零不由相位分离排除。 |
| [指数放大](round-seventy-one-amplify.md) | 在上述分离方向，排除任何只有亚指数增益的比较体列。球中心对所有方向成立。 | 速率依赖模态投影误差。换成纯几何、频率偏差时用到一份未入图的谱估计。 |
| [局部通道](../../experiments/danus/signed-runs/round71-passage/fd2727b72991da4a.md) | 球面任意两处不同非对径位置，不能同时有足够短而宽的穿出通道。允许弯曲路径和随序列缩小的净空。 | 允许通路极窄、极长，或必须从某个远端绕行。 |
| [单次仿射收缩](round-seventy-one-cross.md) | 对任意光滑中心，预先给定紧族的可逆仿射体积收缩，只要其中一项的屏蔽缺陷足够小就排除匹配。允许剪切和部分方向扩张。 | 在第二特征值附近适用。严格内含的前提在一般中心未去掉。 |
| [外域散射极点](round-seventy-one-poles.md) | 若极近的真实极点输出合计至多一维，排除双相放大。完整第二空间恰二重时，固定小窗的真实极点恰有两维。 | 两维可以出自同一极点。任意重数版本使用未入图的预解算子估计。 |

具体地，令 \(M_n=\inf_{|b|=1}\|\Re(bU_{J_n})\|_{L^2(I_n\setminus\overline J_n)}\)。在符号分离条件下，
\[
 M_n\ge C\exp(c/\sqrt{h_n}),\qquad
 h_n\le C'\big((k_n^2-\lambda_2(D))_++|I_n\setminus D|\big).
\]
\(h_n\) 为[模态稿第 1 节](round-seventy-one-amplify.md)的投影、迹与外漏体积误差。核心机制是选同一实组合，在一块壁片的固定内侧预期它为正，真实外壁导数却迫使其紧贴外壁为负。要在体积只有 \(O(h_n)\) 的负区传递这个符号，需要穿过至少 \(c/\sqrt{h_n}\) 个能量严格衰减的薄层。归一化法导由此指数小。

当 \(\lambda_2(D)=\lambda_3(D)<\lambda_4(D)\) 且 \(M_n\to\infty\)，独立的[二阶 Schur 补证明](../../experiments/danus/signed-runs/round71-phase-poles/062e9614aad7d851.md)给出能量参数 \(\tau\) 中恰两维极点落于 \(|\tau-k_n^2|\le C/M_n^2\)。球本身的第二特征值是三重，不能引用这项二重结论。任意重数版本在波数参数中给出半径 \(C(\log M_n/(M_n\log\log M_n))^2\) 的二维下界。有限读数构造同样能激发这样的极点，单凭其存在还不能推出精确匹配。

## 3　证据和独立核验

* [证明图](index.html#3a83e58ffa58a529)含 2,483 节点和 8,881 条直接依赖。本轮 Danus 接受 12 份。六次网关异常逐份保留，其中[通道连续族](../../experiments/danus/signed-runs/round71-tail-family/receipt.json)和[仿射支撑](../../experiments/danus/signed-runs/round71-cross/receipt.json)最终另有成功签收。下述四次验证在肯定文字意见之后报告 Invalid prompt 和 HTTP 500，均未作为入图事实使用。
* 未入图部分为[单侧体积谱估计](../../experiments/danus/signed-runs/round71-spectral/receipt.json)、[投影预解算子界](../../experiments/danus/signed-runs/round71-poles/receipt.json)和点值加强稿的[第一次](../../experiments/danus/signed-runs/round71-tail-jets/gateway-error/receipt.json)、[第二次](../../experiments/danus/signed-runs/round71-tail-jets/gateway-error-2/receipt.json)。独立代理交叉审查了符号方向、重数、投影插值、转置配对、调谱变量连续性和光学定理例外。没有将肯定文字复核计成原生签收。相位分离的签收原文 c955d22a63f4493a 第 12 行有一处空格，保留原始字节以核对哈希。
* [Lean 模块](../../InverseScattering/PolarTransmission.lean)经[远端全库构建](../../experiments/devcloud/20261213T204645Z-c2de9d1a/run.log)通过 4,180 项，保留既有导入警告。[四项公理报告](../../experiments/devcloud/20261213T204645Z-c2de9d1a/lean-target-axioms.log)只列 propext、Classical.choice、Quot.sound。覆盖单段深度估计、薄层离散迭代、分母估计和一维极点像的代数矛盾。没有形式化调谱构造、边界算子、预解算子或一般唯一性。
* [用量快照](round-seventy-one-usage.json)记录 Goal 累计 43,086,634 tokens，较上轮快照增加 373,578。原生验证 CLI 本轮 972,011，第 4 至 71 轮累计 63,428,729。两种口径可能重叠，不相加，也不能当作非缓存计费。
* 复查 [AIM 054](https://github.com/MColbrook/AIM/blob/main/problems/054-single-wave-obstacle.md)仍标开放。[Clopen](https://clopen.solutions/OP-00559/)列出相同量词。近期[平面 Schrödinger 单测量](https://arxiv.org/abs/2610.12206)与[二维等效介质方法](https://arxiv.org/abs/2612.07683)均不能直接处理此三维全称问题。复查 [Danus](https://github.com/frenzymath/Danus) 和公开检索没有发现可核验的完整解。关于从准模到共振的背景及本轮变化几何所需的一致估计，见[极点稿](round-seventy-one-poles.md)。

## 4　下一轮的数学决策

继续区分两种检验。任意预先固定的有限球谐测试已被真实几何反驳。值得攻击的是由**候选外壁本身决定**的前向值与其远幅方向的积分约束。对第 41 轮要求的同一拼接列 \(z\ne0\)，要么在积分配平后从双壁条件独立证明前向虚部仍有严格偏差，要么给出能在光学定理约束下严格闭合的物理构造。仅将光学定理改写成范数为零不会缩短证明。

正向证明另查两维共振主部的留数相位与整个外壁法导的相容性，特别检验共振背景项能否与指定入射精确相消。横交及任意谱重数仍需完整拼接空间；本轮的仿射检验没有处理一般横交。由于本轮有新的真实排除、去假设及精确有限数据构造，未触发连续三轮无实质收益的重审条件。最终 Goal 保持开放。
