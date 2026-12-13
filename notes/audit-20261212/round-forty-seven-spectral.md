# 第四十七轮　用任意外截断域检验隐藏共振

[本轮报告](round-forty-seven.md) · [曲线强制性](round-forty-seven-bend.md) · [隐藏场的双指数代价](round-forty-seven-coupling-cost.md) · [已有的有符号质量公式](../nonnested-signed-mass.md)

[修订事实 d6b9f00cb021abd1](../../experiments/danus/signed-runs/round47-spectral/d6b9f00cb021abd1.md) · [核验 973b06360aeaa625](../../experiments/danus/signed-runs/round47-spectral/verification.json) · [首稿退回 5d238095b5747a29](../../experiments/danus/signed-runs/round47-completion/verification.json)。首稿仅在陈述中引用了前驱假设，未逐条列出。修订稿明确实体、物理实验、曲线、容量和非轴向条件，并补入谱投影的空间集中结论。

## 1　只依赖比较体的谱隙检验

按任意给定 \(k>0\) 缩放至波数一，规定 \(\gamma\) 的起点为坐标原点。整体平移只引入共同入射常相位和相同的远场相位因子。两体 \(D,O\) 为不同的三维非空有界连通光滑域，各自外域连通，固定实单位方向 \(d\)，同一束 \(p=e^{id\cdot x}\)，总场 Dirichlet 零迹、散射修正出射，假定全方向复散射远场相同。令 \(G\) 为无界公共外域，\(K=\mathbb R^3\setminus\bar G\)。

固定长为一的单位速双 Lipschitz 嵌入曲线 \(\gamma\)，参数在区间或圆周上，后者取短弧距。可分为有限条直弧或曲率有正下界的 \(C^3\) 弧。允许弧间转角。取 \(L\ge1\) 及固定 \(B>0\)，要求
\[
 d_H(\bar D,\operatorname{im}\Gamma_L)\le B,\qquad
 \Gamma_L(s)=L\gamma(s/L),\qquad
 \operatorname{cap}(\partial D\cap C)\le\eta
\]
对每个闭单位格成立，容量核为 \(1/r\)。固定一个光滑弧内部的正长闭区间 \(I\)，在其上 \(|d\cdot\gamma'|\le1-\kappa\)，\(\kappa>0\)。以下常数和 \(\eta\) 的小量阈值可依赖 \(B,\gamma,I,\kappa\)。

设 \(\delta=\exp[-c\exp(c/\eta)]\)。若同测，则 \(\bar D,\bar O\subset B_{4L}\)，而且对**每一个**包含 \(\bar B_{8L}\) 的有界光滑开集 \(H\)，有
\[
               \operatorname{dist}\bigl(1,\operatorname{spec}
                      (-\Delta^{\rm Dir}_{H\setminus\bar O})\bigr)\le\delta .
                                                                        \tag{1}
\]
因此只要在一个合格的截断域内排得开谱隙，即可排除匹配。没有使用 \(O\) 的场增长上界，也不需要预先知道隐藏分支。这里的常数仍是存在性常数。若截断域本身的谱很密，此检验可能失去分辨能力。

## 2　证明

令 \(V_i\) 为相应总场在 \(K\) 上的限制，实体内部和 \(K\) 外均置零。[双指数代价](round-forty-seven-coupling-cost.md)给某个 \(a>0\) 使
\[
                  \|V_O\|_2\ge \sqrt L\,\exp[a\exp(a/\eta)] .           \tag{2}
\]
在曲管证明中，有界 \(L\) 的排除与局部埋入无关，可取 \(L\) 足够大。曲线位于 \(B_L\) 的闭包，\(\bar D\subset B_{2L}\)。真实参考壁源分为 \(O(L)\) 个格，局部负范数平方和至多 \(C\eta L\)。当 \(|x|\ge3L\)，格测试与 Cauchy 不等式给
\[
                |U_D-p|+|\nabla(U_D-p)|\le C\eta .
\]
\(\partial K\) 上 \(U_D\) 为零，故 \(K\) 不能伸出该半径。两体都在 \(K\) 内。在 \(|x|\ge4L\) 的区域，比较体总场和梯度也有同一上界加上入射项。

取 \(0\le\chi\le1\)，在 \(B_{4L}\) 上为一，支于 \(B_{7L}\)，前两阶导数分别为 \(O(1/L),O(1/L^2)\)。取 \(v=\chi U_O\) 于 \(H\setminus\bar O\)。由光滑性和物理零迹，它属于该 Dirichlet 算子的定义域。满足
\[
 \|v\|_2\ge\|V_O\|_2,\qquad
 \|(-\Delta-1)v\|_2=
 \|2\nabla\chi\cdot\nabla U_O+(\Delta\chi)U_O\|_2\le C\sqrt L .
\]
截断梯度全部落在有控制的公共外域。两式相除，利用自伴谱定理得到 (1)。这个证明中 \(\sqrt L\) 的约消使结果不需要长度上界。

## 3　较短长度范围内的谱集中与远场导数

若再有 \(L\le1/\delta\)，可取 \(c\) 足够小得到两项加强。

首先，\([1-\delta,1+\delta]\) 的谱子空间内有单位向量在 \(K\) 外的 \(L^2\) 范数至多 \(\delta\)。这里允许多项本征函数的组合。确实，\(\|U_D\|_{L^2(B_{8L})}\le C L^{3/2}\)。单格势在此球的二范数至多 \(C(1+\sqrt{\eta L})b_i\)，近区用截断核的 \(H^{-1}\to H^1\) 估计，其外积分每格的倒距离平方。对所有格求和并加上平面波即得。因此 \(v\) 在 \(K\) 外二范数至多 \(C L^{3/2}\)。谱窗外的投影二范数至多 \(C\sqrt L/\delta\)。由 (2) 这两项都至多 \(\delta\|v\|_2/4\)，故归一化窗内投影满足结论。

其次，在已缩放坐标中固定两壁和方向，用 \(\lambda\) 表示变化的波数平方。令 \(f\) 为 \(\lambda=1\) 时共同的远幅，按 \(e^{ikr}/r\) 归一，\(h=\partial_\lambda(f_O-f_D)|_{\lambda=1}\)。由有符号质量公式，
\[
 4\pi h(d)-2i\int_{S^2}h\bar f\,d\omega
       =\|V_O\|_2^2-\|V_D\|_2^2
       \ge L/\delta,\qquad \|h\|_\infty\ge1/\delta .                   \tag{3}
\]
左端组合为实数。固定光滑壁的组合势逆在正频率附近可微，场导数有零迹且 \((\Delta+1)\dot U=-U\)。在同一个大球内分别用 \(\bar U\) 配对，先相减再取极限。原场在 \(G\) 中相同，导数差在远区为齐次出射场，因为 Green 表示中求导核乘的是原差的零 Cauchy 数据。其与共轭入射的通量给 \(4\pi h(d)\)，与共轭散射的通量给第二项。没有假定有界公共分支上的两场相同。由 (2) 及 \(\|V_D\|_2^2\le C L^3\) 得第一项下界，再由参考壁格测试给 \(\|f\|_\infty\le C\eta L\) 得后者。必要时统一减小 \(c\)。

(3) 预测了假想同测体在频率改变时会怎样分离。原实验仍只提供一个固定频率的远场。没有用测量导数替代单波问题。
