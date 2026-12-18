# 第 252 轮　任意内重根下，容量饱和后的全核误差只余一个有限矩阵

[第 250 轮](saturation-250.md) · [第 251 轮](flux-251.md) · [第 13 轮真实小孔](../audit-20261212/round-thirteen-shield.md)

## 1　陈述

保持第 250 轮的固定 \(B,\Gamma,D,I,\delta,\tau,h,D_*\)，现在 \(k^2\) 是 \(B\) 内部重数 \(r>0\) 的任意 Dirichlet 值。取实正交归一基 \(w_l\) 并从 \(B\) 补零，\(P u=(\int_B u w_l)_l\)，\(P^t c=\sum_l c_lw_l\)，\(S=\Delta+k^2\)。所有实际体和字段依旧为原题真空声软模型，以下带约束的解只作辅助。每个固定 \(I\) 可用自身的外 Dirichlet 正问题及 \(r\) 个体源问题计算全部量。

对 \(D_*\) 充分小者存在辅助复远幅 \(F_c(\omega,d)\)、出射函数列 \(z_1,\ldots,z_r\) 及复对称可逆矩阵 \(A\)。记 \(Z(\omega)=(z_1^\infty(\omega),\ldots,z_r^\infty(\omega))^t\)，\(\mathcal Z b=Z(\cdot)^t b\)。则
\[
 \boxed{\quad F_I(\omega,d)=F_c(\omega,d)
                -4\pi Z(\omega)^t A^{-1} Z(-d).\quad}                 \tag{1}
\]
\(F_I=A_I,\ F_B=A_B\) 表示真实全双角核，字母 \(A\) 单独留给矩阵。在每个固定 \(C^m\) 范数中，
\[
 \|F_c-F_B\|_{C^m}+\|Z\|_{C^m}+\|A\|\le C_m D_*,
 \qquad
 \frac{A-A^*}{2i}=k\mathcal Z^*\mathcal Z .                           \tag{2}
\]
\(F_c\) 自身仍满足互易和散射幺正。特别地，容量饱和时只有秩至多 \(r\) 的一项可能妨碍全核收敛。若某个指定列或全核有固定正的 \(C^m\) 误差，则
\(\sigma_{\min}(A)\le C D_*^2\)，常数还依赖误差下界。小奇异值未必就产生可见误差，尚需看 \(Z\) 与给定方向。第 13 轮非零极限说明至少首模时不能一概删除该项。

## 2　约束测试的统一估计

记 \(X_I\) 为 \(D\) 内在 \(I\) 为零的 \(H^1\) 空间，\(X_I^0=X_I\cap\ker P\)。沿用前稿的 \(\kappa\)，将
\((1-\kappa)w_l\) 作有限维基变换得到 \(\phi_l\in X_I\)，紧支在固定内球，\(P\phi_l=e_l\)，
\(\|\phi_l-w_l\|_{H^1}\le C\sqrt h\)。
因为基变换前的投影矩阵等于单位阵加 \(O(\sqrt h)\)，此步对全部小 \(h\) 可行。对任何 \(v\in X_I\)，用第 250 轮 (3) 得
\[
 |\langle S v,\phi_l\rangle|
 \le C\sqrt{D_*}\|v\|_{H^1(D)} .                                     \tag{3}
\]
确实 \(\langle S v,w_l\rangle=\langle S w_l,v\rangle\)，其中
\(S w_l=-(\partial_\nu w_l)dS_\Gamma\)，由内侧补零的方向决定符号。

若出射 \(v\in X_I^0\) 在固定外环及以外齐次，且
\(|\langle S v,\phi\rangle|\le b\|\phi\|_{H^1(D)}\) 对每个 \(\phi\in X_I^0\)，则
\[
                      \|v\|_{H^1(D)}\le Cb.                          \tag{4}
\]
否则沿 \(D_*\to0\) 有归一化反例。任意 \(X_I\) 测试减去 \(\sum_l (P\phi)_l\phi_l\) 落入约束空间。由 (3)，未约束的归一化残差也趋零。重复第 250 轮 §3 的外球、容量及能量论证，极限在外为零、在内为 Dirichlet 模，但 \(P v=0\) 又消去全部内模。实部能量给矛盾。这里和下文 \(Sv\) 与不在外球消失的测试配对时在全部源附近插入固定截断。

## 3　构造、尺度和符号

以 \(R_I t\) 表示在真外域 \(\mathbb R^3\setminus\bar I\) 中解
\(S v=P^t t\)、壁上零、出射的解再补零。存在性可用全空间负体势和出射 Dirichlet 修正。若 \(P R_I t=0\)，则约束齐次，(4) 给 \(R_I t=0\)。再用 \(\phi_l\) 作测试得 \(t_l=0\)。故
\[
 A=(P R_I)^{-1},\quad z_l=R_I A e_l,\quad
 u_c^d=U_I^d-\sum_l(PU_I^d)_l z_l,\quad
 b(d)=-A P U_I^d .
\]
于是 \(Pz_l=e_l,\ Pu_c^d=0\)。在真外域 \(S u_c^d=P^t b(d)\)，其散射修正的远幅记 \(F_c\)。所有等式在整空间补零后测试时，要么使用 \(X_I\) 中的测试，要么保留壁荷。

对 \(z_l-\phi_l\) 用 (3) 的对称型与 (4)，得
\(\|z_l-w_l\|_{H^1(D)}\le C\sqrt{D_*}\)。
对 \(u_c^d-(1-\kappa)U_B^d\) 用 (4)，它已在 \(X_I^0\)，因 \(U_B^d\) 在 \(B\) 内为零。右侧同第 250 轮给
\[
         \|u_c^d-U_B^d\|_{H^1(D)}\le C\sqrt{D_*}.
\]
任意固定阶角导数同样成立，常数可随阶数改变。

要得到 \(O(D_*)\)，对 \(v=z_l,u_c^d\) 分别以 \(v_0=w_l,U_B^d\) 为参考，写 \(e_v=v-v_0\)。对另一列 \(s\) 同样记号。定义
\[
 H(v,s)=\langle S e_v,e_s\rangle
        +\langle S v_0,e_s\rangle+\langle S s_0,e_v\rangle .
\]
三项都是 \(O(D_*)\)。第一项用局部 \(H^{-1},H^1\) 配对。另两项是真壁 \(\Gamma\) 的光滑荷，测试 \(e_s\) 时可换成 \(s-(1-\kappa)s_0\in X_I\)，再用第 250 轮 (3)。不能对 \(e_s\) 直接使用零迹测试。只要 \(s_0\) 紧支，由 \(\langle Sv_0,s_0\rangle=0\) 及分部积分有 \(H(v,s)=\langle Sv,s\rangle\)。故
\[
             H(z_l,z_j)=A_{jl},\qquad H(u_c^d,z_l)=b_l(d).
\]
当两列均为入射时 \(\langle S u_c^d,u_c^a\rangle=0\)，因为 \(P u_c^a=0\)。第 250 轮 (4) 仍成立，故 \(\|F_c-F_B\|_{C^m}\le C_m D_*\)。

对 \(u_c^d,z_l\) 用外球双线性 Green 式，
\[
 -b_l(d)=\int_{\partial D}(u_c^d\partial_\nu z_l-z_l\partial_\nu u_c^d)
                       =-4\pi Z_l(-d).
\]
这给 \(Z\) 的界和 (1)。对两出射列作双线性及共轭 Green 配对分别得 \(A=A^t\) 和 (2) 的虚部。符号可由任一列组合 \(z=\sum z_l t_l\) 直接核对，
\(\Im(t^*At)=\Im\langle Sz,\bar z\rangle=k\|\mathcal Z t\|_2^2\)。

## 4　相对散射算子

用 \(\mathcal S_j=1+ik F_j/(2\pi)\)，\(j=c,I\)。对 \(u_c\) 诸列的 Green 公式没有体源贡献，因为与每个 \(w_l\) 正交，故同真散射一样给互易和幺正。改用 \(\bar u_c^d,z_l\) 给
\[
 -\overline{b_l(d)}=-4\pi Z_l(d)+
            2ik\int\overline{F_c(\omega,d)}Z_l(\omega)\,dS_\omega .
\]
于是 \((\mathcal S_c^* Z_l)(d)=\overline{Z_l(-d)}\)。代入 (1) 可得
\[
 \mathcal S_I\mathcal S_c^*=1-2ik\,\mathcal Z A^{-1}\mathcal Z^*,
 \qquad
 \det(\mathcal S_I\mathcal S_c^*)=\det(A^*)/\det A .
\]
行列式只取有限秩改动，使用 \(\det(1+XY)=\det(1+YX)\) 和 (2)。当 \(r=1\)，相对散射算子与恒等的算子范数距离恰为 \(2\Im A/|A|\)。\(A\) 很小时，不能用 \(O(D_*)\) 的截断误差替代对它的高精度控制。

**范围。** 对固定真实对、任意重数作精确分解，无首模简单性、旋转或单孔假设。仍需控制小矩阵与指定真实单束的耦合。若测量的是 \(F_I-F_B\) 而非 \(F_I-F_c\)，两项可能抵消。约束的极限空间和余量估计为内部纸笔推导。另一路 AI 核对了矩阵符号与幺正公式，没有外部评议或全篇 Lean 形式化。
