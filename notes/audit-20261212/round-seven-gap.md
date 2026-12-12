# 第七轮　去掉四维差项下界中的矩阵条件数

[本轮报告](round-seven.md) · [第三轮校准、投影公式](round-three-gap.md) · [第六轮支撑界](round-six-gap.md) · [有界复方向排除](round-seven-modes.md) · [Danus 四次界 9a0d1ed9cd3bc07e](../../experiments/danus/signed-runs/round7-angle/9a0d1ed9cd3bc07e.md) · [Danus 紧族和选定外壁 6943ef18a496df49](../../experiments/danus/signed-runs/round7-joint/6943ef18a496df49.md) · [Lean 标量证明](../../InverseScattering/QuarticGap.lean)

## 1　对每个原几何成立的估计

取原题严格嵌套 \(I\Subset O\)，夹层连通，固定 \(k>0\)。完整实 Dirichlet 模态空间的维数 \(m=2\)，其外壁法向迹的出射单层势像的微分稳定空间复维数 \(r=1\)。用[第三轮](round-three-gap.md)同一对实模态和两张壁上的 Cauchy 数据，定义校准质量 \(\tau\ne0\)、无迹实对称矩阵 \(M\) 及四维空间
\[
  \mathcal B=\{B=B^\mathsf T:\operatorname{tr}B=\langle B,M\rangle_F=0\},
 \qquad G_*=\max_{B\in\mathcal B,\ \|B\|_F=1}\mathfrak g(B).
\]
\(\mathfrak g\) 是跨壁响应减校准方差后选定符号的半正定二次型。稳定线生成元归一化为 \(e^{ikz\cdot x}\)，\(z=X+iY,\ z\cdot z=1\)。有
\[
                    \boxed{\quad G_*/|\tau|\ \ge\ 2|Y|^4.\quad}              \tag{1}
\]
\(Y\ne0\) 时严格大于。这里允许校准矩阵趋于病态。第三轮估计在 \(|Y|\) 很小时有二次阶优势，但带 \(s_{\min}(M)^2/\|M\|_F^2\)。两界可取较大者。

### 证明

令 \(A\) 为上述指数在外体的散射远场，\(t=\int|A|^2>0\)，\(C_0=4\pi A(\bar z)/k,\ a=\Re C_0/t\)。令
\[
 H=\frac1t\int_{S^2}\omega\omega^\mathsf T|A|^2,\qquad
 S=XX^\mathsf T-YY^\mathsf T,\qquad R=-XY^\mathsf T-YX^\mathsf T .
\]
\(H\) 迹为一，在某个开片上 \(A\ne0\)，故正定。由第三轮投影恒等式和 \(\Im C_0=t\) 得
\[
             M/\tau=H-S-aR,\qquad
             G_*/|\tau|=(1+a^2)\|\operatorname{proj}_{M^\perp}R\|_F^2 .
\]
在 \(Y=0\) 时两边均为零。设 \(s=|Y|^2>0\)。以 \(X,Y\) 为前两轴的正方向，利用 \(X\perp Y,\ |X|^2=1+s\)。写
\[
 r_0=\|R\|_F,\quad B_0=H-S,\quad b=\langle B_0,R/r_0\rangle_F,\quad
 P=\|B_0-bR/r_0\|_F^2,\quad m_2=H_{22}>0 .
\]
则 \(r_0^2=2s(1+s)\)，且 \(R/r_0\) 只在 12 和 21 两处非零。因此
\[
 b^2=2H_{12}^2\le2H_{11}m_2\le2m_2,\quad
 P\ge(-s-m_2-H_{33})^2+(s+m_2)^2\ge2(s+m_2)^2 .
\]
正交投影给出
\[
 \frac{G_*}{|\tau|}=\frac{(1+a^2)r_0^2 P}{P+(b-ar_0)^2}.
\]
置 \(D=2s^2\)，有 \(P>D\) 以及
\[
 (r_0^2-D)(P-D)-Db^2
 =2s(P-2(s+m_2)^2)+2s^2(2m_2-b^2)+4sm_2(s+m_2)>0.
\]
对可能无界的 \(a\) 直接配方，
\[
\begin{split}
 &(P-D)\big[(1+a^2)r_0^2P-D(P+(b-ar_0)^2)\big]\\
 &\qquad=(ar_0(P-D)+Db)^2+P\big[(r_0^2-D)(P-D)-Db^2\big]>0 .
\end{split}
\]
这给出 (1)。[四项 Lean 审计](../../experiments/devcloud/20261212T063713Z-2406e177/lean-target-axioms.log)覆盖配方、行列式正性、除法和最后标量推论。物理矩阵恒等式与 \(H\) 的矩界仍是书面输入。

## 2　只要求外体紧性时的双向控制

设外体在一个光滑紧族内，\(0<k\le K<\infty\)。对所有满足上节前提的内体，存在只依赖外体族和 \(K\) 的常数 \(c,C>0\) 使
\[
 \frac{G_*}{|\tau|}\ge c|Y|^2(1+|Y|^2),\qquad
 \frac{G_*}{|\tau|}\le C|Y|^2\quad (|Y|\le 1).
\]
因此只对**归一化**差项有 \(G_*/|\tau|\to0\) 当且仅当 \(|Y|\to0\)。内体无须统一正则性。

全部外体包含在同一个大球内。把夹层模态补零到该球，Poincaré 不等式给出共同正频下界。只需在该正紧频带和 \(|Y|\le1\) 上考虑**外体本身**对指数入射的散射。频率和复方向均在紧集内。由[截断正问题](round-seven-open.md)对入射数据的连续性和至壁正则性，物理迹积分给出的 \(A(\omega),A(\bar z)\) 均连续。\(t=0\) 会迫使出射修正恒零，指数在壁面无零点，矛盾。因此 \(H\) 的最小特征值有共同正下界 \(h\)，\(|a|\) 有统一上界 \(a_0\)。

投影不增范数给出 \(C=4(1+a_0^2)\)。在 \(X^\perp\) 上，\(M/\tau\) 的二次型至少为 \(h\) 倍单位阵。由极小极大原理和无迹性，前两个特征值至少为 \(h\)，第三个至多 \(-2h\)。又 \(\|M/\tau\|_F\le B\) 一致有界，第三轮的下界给出系数 \(2h^2/B^2\)。在 \(|Y|\ge1\) 时直接用 (1)，取两者中较小的系数即可。

## 3　在稠密选择的外壁上有任意预定的正下界

固定 \(K,L>0\)，先按[复方向排除定理](round-seven-modes.md)以 \(N=1\) 选择实解析外壁 \(O\)。则 \(0<k\le K\) 的所有严格内体中，一旦有上述二重稳定线，就有
\[
                           G_*/|\tau|>2L^4 .
\]
因为所有共同特征方向都必须满足 \(|Y|>L\)。这是真正排除一块谱区域的结论，不要求先验压力满秩或两列辐射独立。没有证明这些选出的外壁存在这样的稳定线。若无这样的线，下界命题真空成立，实单波唯一性依然成立。

固定任意未选过的双壁，仍缺排除 \(Y=0\) 的独立论证。不能由 (1) 反推严格正性，也不能由定理中参考壁可以逼近指定外壁推出极限的 \(G_*>0\)。
