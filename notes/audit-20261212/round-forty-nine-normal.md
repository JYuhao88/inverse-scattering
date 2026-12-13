# 第四十九轮　四列壁迹的独立证明

[本轮总报告](round-forty-nine.md) · [任意可见秩的完整证明](round-forty-nine-coupling.md) · [本稿 Danus 记录](../../experiments/danus/signed-runs/round49-normal/159dfef405023438.md) · [Lean 轨道引理](../../InverseScattering/WallOrbit.lean)

这里保留一条与任意秩多项式证明不同的几何证明。它只需一张连通光滑闭壁、一条共振 Green 配对和切向方程，适合分辨曲率给出的条件与真正的体内延拓条件。对于完全拼接后的半正定检验，本稿的四列结论已被[一般秩定理](round-forty-nine-coupling.md)覆盖。

## 1　壁面命题

令 \(\Gamma=\partial D\) 为有界光滑域的连通壁，外法向为 \(\nu\)，且 \(k>0\)。不存在处处非零的光滑复行 \(F\)（四列）、三个常厄米矩阵 \(D_j\)、秩三的复 \(4\times3\) 矩阵 \(N\) 和在稠密集上非零的光滑标量 \(g\)，使
\[
 \partial_vF=ikFD_v,\qquad FN=g\nu^\top,\qquad
 \int_\Gamma\overline g F\,dS=0,\qquad D_v=\sum v_jD_j
\]
对一切切向 \(v\) 成立。这里 \(g\) 是一个不可见列的归一化法导，与早期研究的四维二次型符号无关。

由[第 48 轮列分解](round-forty-eight-gram.md)，设 \(X=CC^*\) 同时满足协方差及通量等式，可见秩 \(\ell=\operatorname{rank}(BXB^*)=4<\operatorname{rank}X\)。取独立可见列值迹组成 \(F\)，从不可见列取一个非零 Dirichlet 解 \(h\)，则 \(g=\partial_\nu h/(ik)\)。逐项提升值迹与一阶导数迹关系即给出上式前两式。局部 Cauchy 唯一性给出 \(g\) 的稠密非零性，法向满射给出 \(N\) 的秩。壁上的常系数切向方程沿路传递零值，所以 \(F\) 不会同时为零。最后一式由 \(h\) 和可见列的 Green 第二恒等式得到。这里的 \(X\) 属于第 48 轮缩减检验，不是第 41 轮较大矩阵的任意子块。

## 2　相反支撑点和秩

令单位行 \(wN=0\)，\(R=(N^*N)^{-1}N^*\)，写 \(F=g\nu^\top R+fw\)。置 \(B_0 v=(wD_vN)^\top\)，\(\Pi_n=I-nn^\top\)，\(n=\nu(x)\)。在 \(g\ne0\) 处令 \(\psi=f/g\)，投影微分给出
\[
 d\nu_x(v)=ik\Pi_n\big((n^\top RD_vN)^\top+\psi B_0 v\big).
\]
对 \(g=0\) 处保留未除式，得到 \(f\Pi_n B_0\Pi_n=0\)。曲面坐标的两次微分交换还给出
\[
 F C(n)=0,\qquad C(n)=\sum_{\rm cyc}n_1[D_2,D_3].
\]

在稠密开集上，\(n,-n\) 均为 Gauss 映射正则值，且所有原像上 \(g\ne0\)。这是紧性、Sard 定理与正则值附近有限张局部逆像的结果。取两侧支撑点 \(x_\pm\)，高度的二阶判别和正则性保证两个 \(d\nu\) 在同一切平面正定。相加得
\[
 d\nu_++d\nu_-=ik(\psi_++\psi_-)\Pi_n B_0|_{n^\perp}.
\]
两切平面有公共非零实向量，其二次值确定同一相位。调节 \(w\) 的单位相位并取极限，得 \(B_0\) 为实对称半正定矩阵，秩至少二。因此任意切平面上的压缩都不是零算子，未除式和 \(F\ne0\) 排除 \(g=0\)。两侧的 \(FC(n)=0\) 除以各自的 \(g\) 后相加，给出 \(w[D_i,D_j]=0\)。

若有实单位核向量 \(e\)，在 \(n\perp e\) 处 \(d\nu(e)\) 只依赖 \(n\) 且为奇函数。即使支撑点退化，两个半正定二次值互为相反数，故都为零，两算子均消去 \(e\)。同一公式给出凡 \(\nu\perp e\) 都有 \(d\nu(e)=0\)。从一点沿光滑切场 \(\Pi_\nu e\) 积分，法向满足前述微分式，将轨道上的 \(\psi\) 当作已知时间函数，则常法向亦为解。常微分方程唯一性迫使轨道在紧壁上沿直线走完所有时间，矛盾。故 \(B_0\succ0\)。

## 3　实结构和矛盾

置 \(b=w^*\)。四列 \(b,D_1b,D_2b,D_3b\) 为一组复基，因对偶行乘以 \(N\) 后可用 \(B_0\) 的可逆性判定线性独立。由 \(w[D_i,D_j]=0\) 及其伴随，\(b^*D_iD_j b\) 和 \(b^*D_iD_jD_l b\) 均在下标置换下不变。颠倒次序又等于共轭，因而这些数为实。实 Gram 正交化后，各 \(D_i\) 的矩阵元为实。\(N\) 的列与上述基的全部配对也为实，所以 \(RD_vN\) 为实。这里仅在一个向量上有交换子条件，未假定矩阵两两交换。

取法向微分式的实部得到
\[
 d\nu(v)=\rho A v,\qquad A=\Pi_\nu B_0|_{T\Gamma},\qquad \rho=-k\operatorname{Im}\psi .
\]
\(A^{-1}\) 一致有界。对正交单位切向 \(u,v\)，Codazzi 恒等式给出
\[
 (u\rho)Av-(v\rho)Au=\rho\big((\nabla_v A)u-(\nabla_u A)v\big).
\]
从而 \(|\nabla_\Gamma\rho|\le C|\rho|\)。在正则支撑点上 \(\rho>0\)，沿路积分即得全壁正。Green 配对右乘 \(w^*\) 却给出 \(\int |g|^2\psi=0\)，矛盾。

[Lean 核验](../../experiments/devcloud/20261213T063317Z-7b1dc21f/lean-target-axioms.log)仅覆盖两重、三重配对的实性、按测试向量检验相等和实配对条件的传递。上面的支撑点论证、PDE 与 Codazzi 部分均为文字证明。
