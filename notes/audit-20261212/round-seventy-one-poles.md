# 第七十一轮　由一个真实激发场逼出散射极点

[总报告](round-seventy-one.md) · [指数放大](round-seventy-one-amplify.md) · [完整二重时的精确局部计数](round-seventy-one-phase.md)

## 1　结论和证据级别

固定 \(0<a<b,\ 0<L<S<T\)。三维声软障碍物 \(X\) 为非空有界连通光滑域、外域连通且 \(\overline X\subset B_L\)。给定 \(k\in[a,b]\)、实单位方向 \(d\)，在入射 \(e^{ikd\cdot x}\)、总场零 Dirichlet 迹、散射场 Sommerfeld 出射条件下，把总场 \(U\) 在实体中补零。按 \(e^{ikr}A(\omega)/r\) 归一，设 \(\|A\|_{L^2(S^2)}\le B\)。定义
\[
 M=\inf_{|c|=1}\|\Re(c U)\|_{L^2(B_S)}.
\]
令 \(\mathcal R_X(z)\) 为外域 Dirichlet 算子 \(-\Delta-z^2\) 的出射预解算子，输入输出均限于 \(B_T\) 并对 \(X\) 补零。若 \(M\) 足够大，则在
\[
 |z-k|< C\left(\frac{\log M}{M\log\log M}\right)^2
 \tag{1}
\]
内所有极点的 Laurent 负次系数的像，限制到 \(B_S\) 后合起来至少张成**复二维**。可由同一个极点贡献，不保证两个不同复数。常数只依赖上述固定参数。这条结论无需夹层、特征值重数或另一障碍物。

证据分两部分。[投影后预解算子估计](../../experiments/danus/signed-runs/round71-poles/proposal.json)通过[文字复核](../../experiments/danus/signed-runs/round71-poles/verification.json)及独立代理审查，但验证进程末端报 Invalid prompt，[网关错误](../../experiments/danus/signed-runs/round71-poles/receipt.json)，未入图。[由此估计推出 (1)](../../experiments/danus/signed-runs/round71-pole-data/2d90aeb830f18308.md)经[原生核验](../../experiments/danus/signed-runs/round71-pole-data/verification.json)入图，节点显式保留该估计为前提。两部分合用是一份纸笔证明，没有全流程 Lean 验证。

方法背景可参看 [Stefanov 关于准模与共振计数的论文](https://www.math.purdue.edu/~stefanop/publications/res.pdf)和 [Dyatlov 与 Zworski 的专著](https://math.mit.edu/~dyatlov/res/res_final.pdf)。这里频率在固定正紧区间，变化的是任意光滑实体，下面给出所用一致性估计。不能把每个截断球内有两个近实本征值直接解释成真实外域极点。

## 2　移除小盘内的极点像

设 \(W_X(k,r)\) 为 \(|z-k|<r\) 内全部 Laurent 主部像在 \(L^2(B_T)\) 中的线性张成，\(P\) 为到其正交补的正交投影。要证存在与实体无关的 \(r_0,C>0\)，使
\[
       \|P\mathcal R_X(k)\|_{L^2\to L^2}\le C/r
          \qquad(0<r<r_0).
 \tag{2}
\]
以下不使用极点彼此分离或各个留数条件数的界。

在固定球面截断，外部 DtN 的乘子为 \(z h_l'(zT)/h_l(zT)\)，\(h_l=h_l^{(1)}\)。在正实区间的一个固定复邻域中，\(\Lambda(z)-\Lambda(0)\) 是球面 \(L^2\) 上解析有界族。\(\Lambda(0)\) 的乘子为 \(-(l+1)/T\)。由[幂级数](https://dlmf.nist.gov/10.53)，离零紧集上一致有 \(h_l(w)=-i(2l-1)!!w^{-l-1}(1+O(1/l))\)，递推给乘子修正 \(z h_{l-1}(zT)/h_l(zT)=O(1/l)\)。有限个低阶分母在正实轴由 Wronskian 非零。实轴上虚部对非零迹严格正，上半平面邻域内由衰减解的 Green 公式非负。

用固定的 \(H=H^1(B_T)\)，内积为通常能量内积减去 \(\Lambda(0)\) 的迹配对，得到等价范数。令 \(P_X\) 为到 \(X\) 内为零的闭子空间的正交投影。外域截断弱式在该子空间上等价于
\[
 \mathcal A_X=1+P_X K(z)P_X,\quad
 (K(z)u,v)_H=-(1+z^2)\int u\bar v
          -\langle(\Lambda(z)-\Lambda(0))\gamma u,\gamma v\rangle .
\]
在正交补上取恒等。体积和迹的紧嵌入给出一个与 \(X\) 无关的解析紧算子族 \(K\)。实轴核由虚部、外部唯一性及连通外域延拓排除。在上半平面，负虚部至少 \(2\Re z\Im z\|u\|_2^2\)，实部由固定球的迹不等式下控为 \(c\|u\|_H^2-C\|u\|_2^2\)。故 \(\|\mathcal A_X^{-1}\|\le C/\Im z\)。体积迫源和体积输出都由范数一致的映射实现。

在稍小闭邻域选固定有限秩正交投影 \(E\)，使 \(\|(1-E)K\|<1/2\)。置
\[
 B_X=1+P_X(1-E)K P_X,\quad U_0=B_X^{-1} P_X|_{EH},
 \qquad V_0=EK P_X.
\]
则 \(\mathcal A_X=B_X(1+U_0 V_0)\)。有限矩阵 \(S_0=1+V_0 U_0\) 在固定上半平面点的逆由
\(S_0^{-1}=1-V_0\mathcal A_X^{-1} B_X U_0\)
一致控制。故 \(p_X=\det S_0\) 是一致有界解析族，在每个固定上半平面点模长有正下界。由逆公式
\[
 \mathcal A_X^{-1}=(1-U_0 S_0^{-1}V_0)B_X^{-1}
\]
知 \(p_X\mathcal R_X\) 为一致有界解析族，所有孤立极点的主部系数均有限秩。

若 (2) 不成立，取 \(r_n\to0,\ k_n\to k_*\) 及 \(X_n\) 使左边乘 \(r_n\) 无界并趋于无穷。取子列 \(p_{X_n}\) 局部一致收敛，极限不恒零。以 \(k_*\) 为心取小固定闭盘，除盘心可能有零点外无其他极限零点。最终分母在盘中有固定 \(N\) 个零点，按重数计，都趋盘心。保留其中与 \(k_n\) 距离至少为 \(r_n\) 的因子，所得首一多项式记为 \(F_n\)。因 \(P_n\) 已消去其余主部，
\(G_n=F_nP_n\mathcal R_{X_n}\)
在盘内解析，盘周由分母下界一致有界。故小盘内至 \(N+1\) 阶导数一致有界。

在 \(z_j=k_n+ijr_n,\ j=1,\ldots,N+1\) 上有
\(\|G_n(z_j)\|\le C|F_n(k_n)|/r_n\)。
每个保留因子增长至多 \(1+j\) 倍，余下用上半平面界。在这些节点插值到 \(k_n\) 的权重与 \(n\) 无关，Taylor 到 \(N\) 阶得误差 \(O(r_n^{N+1})\)。由 \(|F_n(k_n)|\ge r_n^N\)，相除即与反设矛盾。这一步允许分母零点为可去奇点，允许圈上有零点，也包括 \(N=0\)。

## 3　从体积投影到一束平面波

令 \(f\in L^2(B_S)\) 为单位迫源，向 \(B_T\) 补零，满足对一切 \(u\in W_X(k,r)\) 有**双线性**条件 \(\int f u=0\)。由出射问题的双线性互易性，\(w=\mathcal R_X(k)f\) 满足
\[
 \int g w=\int f\mathcal R_X(k)g=\int fP\mathcal R_X(k)g,\qquad
 \|w\|_{L^2(B_T)}\le C/r.
\]
若 \(F\) 为 \(w\) 的远幅，则 \(k\|F\|_2^2=\Im\int w\bar f\)，故 \(\|F\|_2\le C/\sqrt r\)。

为控制平面波对应的单点值，在 \(S<H<T\) 的固定球面上，内点估计给迹范数 \(O(1/r)\)。迹的球谐系数是 \(ki^{l+1}h_l(kH)F_{lm}\)。由 \(|h_l(kH)|^{-1}\le C(C/l)^l\) 及球谐加法公式，
\[
 \|F\|_\infty\le C(N+1)\|F\|_2+C r^{-1}(C'/N)^N .
\]
这里 \(N\) 改为角阶截断，取 \(\lceil3\log(1/r)/\log\log(1/r)\rceil\)。与物理总场及其共轭分别作 Green 配对，
\[
 \int f U=4\pi F(-d),\qquad
 \int f\bar U=4\pi F(d)-2ik\int_{S^2}F\bar A .
\]
共轭项带有入射球面波，不能直接丢弃。两式绝对值均为
\(O(r^{-1/2}\log(1/r)/\log\log(1/r))\)。

若 \(W_X(k,r)\) 限制到 \(B_S\) 后至多一维，从 \(\Re U,\Im U\) 的复线性组合中取系数向量长度一、输出 \(v\) 与该空间厄米正交。实系数下界分用于系数的实虚部得 \(\|v\|_2\ge M\)。取 \(f=\bar v/\|v\|_2\)，满足双线性消去条件，从 \(\int f v=\|v\|_2\) 得
\[
 M\le C r^{-1/2}\log(1/r)/\log\log(1/r).
\]
代入 (1) 的半径，取其常数充分大便矛盾。

## 4　如何检验精确同测

对[临界匹配](round-seventy-one-amplify.md)，取 \(X=J_n\)，外体的物理稳定性与精确同测给远幅一致有界。较大球内相位范数下界不小于夹层中的 \(M_n\)。故在相位不平行假设下，真极点至少两维必须落入
\[
 |z-k_n|< C\exp(-c/\sqrt{h_n}),
\]
其中 \(h_n\) 可由该稿第 2 节的纸笔证明换成 \(e_n\)。因此在更大的窗口内若极点维数不足，已经可以排除匹配。例如若 \(e_n>0\)，在半径 \(e_n^p\) 的盘内始终只有零或一维主部像，任一固定 \(p>0\) 都与精确匹配矛盾。这个结论不限制内外壁的共同曲率，也不限制夹层重数。若 \(\lambda_2(D)=\lambda_3(D)<\lambda_4(D)\)，[独立的二重证明](../../experiments/danus/signed-runs/round71-phase-poles/062e9614aad7d851.md)在能量参数上给 \(O(M_n^{-2})\) 和恰好两维，无需上述投影估计。

最后，[真实有限角阶构造](round-seventy-one-tail.md)本身也可使 \(M\) 任意大、远幅有界，故同样迫出任意近的二维极点像。**这一必要条件不是充分条件。** 还要辨别它们所产生的两个真实 Cauchy 列能否在全部角阶上同时匹配。
