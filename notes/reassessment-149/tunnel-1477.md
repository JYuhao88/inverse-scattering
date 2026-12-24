# 第 1477 轮　闭通道的穿隧上界及临界常数的排除

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [周期极限及导模](connect-1476.md) · [指数下界](twiststrong-1476.md) · [固定幂版本](twist-1476.md)

**纸笔候选，待独立反查。** 保持[指数下界](twiststrong-1476.md)中的精确几何。取假想相异同测列的子列，使两截面光滑收敛，\(\omega_R\to\omega>0\)，并令
\[
 M_R=\sum_i\|1_{Q_i}U_i\|_{L^2(\text{长胞})},\qquad
               R^{-1}\log M_R\to\alpha\in[c,\infty] .
\]
c 取上轮指数下界的常数。按 [周期极限稿第七、八节](connect-1476.md) 同时归一两边的物理壁荷和临界系数，得到一对在外管一致的非零极限导模。纵轴短周期为 \(P=2\pi/(q\omega)\)，物理轴阶 h 指 \(\exp(ihq\omega s)\)，与随动 Fourier 阶有别。对任一在管外非零的物理轴阶，写 \(\nu=|h|q\omega\)。则
\[
 \boxed{\quad \nu>k,\qquad
        0<c\le\alpha\le
        S(\nu,k)=\nu\operatorname{arcosh}(\nu/k)-\sqrt{\nu^2-k^2}.\quad} \tag{1}
\]
特别 \(\alpha\) 必有限。若只假设 \(\liminf R^{-1}\log M_R>0\)，下述证明仍成立，不另用指数下界的推导。

由 (1) 和截面紧性，假想同测列的 \(M_R\) 也有 \(e^{CR}\) 上界，否则可取 \(\alpha=\infty\) 得矛盾。每个极限导模在管外都没有临界分量，连允许的常数项也消失。所有非零闭通道都一致离开阈值，因为 \(S(\nu,k)\) 在 \(\nu>k\) 严格递增且在 k 右极限为零。给定数值下界 c 时，任何有 \(S(\nu,k)<c\) 的必出非零通道均足以排除该组匹配导模。没有证明一般导模必有这样的通道。

## 一　归一量及球面全角上界

取每张真壁的物理法导 \(g_{i,R}\)，用短胞面积二范数。令 \(B_R\) 为两边这些范数加上各自临界标量绝对值之和的最大值。临界标量只在 \(kP\in 2\pi\mathbb Z\) 时需要，具体为[周期极限稿第八节](connect-1476.md)所用
\[
   H_{i,\pm,R}=b_{\pm,R}
            \int_{\rm cell} e^{\pm iks} g_{i,R}\,dS_R,\qquad
   |b_{\pm,R}|\le C(1+\log A_R),\qquad
   A_R=\min\big(|kP_R-kP|^{-1},R^{2/3}\big),
\]
零分母按无穷计。这里 \(P_R=2\pi R/N_R\)。有
\[
                     |\log B_R-\log M_R|\le C\log R.                 \tag{2}
\]
一向用 \(U_i=e^{ikp_2}-\Phi*(g_{i,R}\,dS_R)\)，全壁荷总变差至多 \(C R B_R\)，\(\Phi=e^{ik|x|}/(4\pi|x|)\) 在半径 \(O(R)\) 的球中二范数至多 \(C\sqrt R\)。故 \(M_R\le C R^{3/2}(1+B_R)\)，而 \(M_R\) 已指数大。反向可在[共同荷第二节](common-1007.md)取总变差，得到两份全壁荷至多 \(C R M_R\)。在任意单位球用同一表示，真场二范数至多 \(C(1+R M_R)\)，每张本件壁各自有统一光滑图，Dirichlet 局部估计控制其法导，遂得 (2)。

记 \(\mathcal A_R\) 为真实共同远幅，以 \(e^{ik|x|}/|x|\) 归一。即使不假设 \(\alpha\) 有限，也有
\[
               \|\mathcal A_R\|_{L^2(S^2)}
                       \le C[R+\log(2+B_R)].                        \tag{3}
\]
确实远幅为物理壁荷的 Fourier 限制乘 \(-1/(4\pi)\)。取 \(m=\lceil C_1[R+\log(2+B_R)]\rceil\) 作平面波核 Taylor 截断，则一致余项 \(C R B_R(C R/m)^{m}\) 至多一，因支集半径 \(\le R+L\)。至 m 阶球面多项式的点值受 \((m+1)/\sqrt{4\pi}\) 乘二范数控制。代入 \(k\|\mathcal A_R\|_2^2=4\pi\Im\mathcal A_R(e_3)\) 即得 (3)。

按 [周期极限稿](connect-1476.md) 的核紧性及归一化，取子列使两侧 \(g_{i,R}/B_R\) 在识别后短胞强二范数收敛于 \(g_i\)，临界标量除 \(B_R\) 也收敛，归一入射消失。得到的非零齐次场在外管一致。以下固定任一侧，记
\(d\lambda_R=(g_{i,R}/B_R)dS_R\) 于一短胞，极限为 \(d\lambda=g_i dS\)。这些测度总变差有界，s 以同一起点的基本区间取代表。只用实际壁荷，不把两件在隐藏口袋内的场等同。

## 二　方位投影及精确的指数代价

以 \(t\in(-1,1)\) 为观测方向的第三坐标，\(\phi\) 为方位角，\(dS_{S^2}=dt\,d\phi\)。写
\[
 \kappa=k\sqrt{1-t^2},\qquad
 \xi_R=h N_R/R,\qquad \nu_R=|\xi_R|,\qquad m_R=|h|N_R .
\]
由短周期性，远幅仅有 \(hN_R\) 方位阶。以 \(\exp(ihN_R\phi)\) 的系数为 \(\mathcal A_{h,R}(t)\)，则
\[
 \frac{\mathcal A_{h,R}(t)}{B_R}
 =-\frac{N_R}{4\pi}(-i)^{m_R}
     \int_{\rm cell} e^{-i\xi_Rs-iktp_2}
                  J_{m_R}(\kappa(R+p_1))\,d\lambda_R.               \tag{4}
\]
这是对真实三维核直接作方位积分，每个旋转副本贡献相同。负 h 时用 \(J_{-m}=(-1)^mJ_m\)。

对固定 \(h\ne0\)，在 \(\nu_R>\kappa>0\) 置
\[
 \gamma_R=\sqrt{\nu_R^2-\kappa^2},\qquad
 S(\nu_R,\kappa)=\nu_R\operatorname{arcosh}(\nu_R/\kappa)-\gamma_R .
\]
当 \(\kappa\) 有固定正下界且 \(R\gamma_R^3\to\infty\)，一致于 \(|p_1|\le L\) 有
\[
 J_{m_R}(\kappa(R+p_1))=
 \frac{e^{-R S(\nu_R,\kappa)}}{\sqrt{2\pi R\gamma_R}}
       \left[e^{\gamma_R p_1}+O\big((R\gamma_R^3)^{-1/2}\big)\right]. \tag{5}
\]
核查此处的符号和近阈误差。用 \(J_m(x)\) 的周期积分 \((2\pi)^{-1}\int_{-\pi}^{\pi} e^{imv-ix\sin v}dv\)，移到 \(v+i\operatorname{arcosh}(\nu_R/\kappa)\)。抽出 \(e^{-R S+\gamma_Rp_1}\)，余下指数实部为
\(-(R+p_1)\gamma_R(1-\cos v)\)，虚部为
\(R\nu_R(v-\sin v)-p_1\nu_R\sin v\)。实部指数换成 \(-R\gamma_R v^2/2\) 的积分相对误差 \(O((R\gamma_R)^{-1})\)，用 \(1-\cos v\gtrsim v^2\) 及四次余项积分可得。删去虚相的相对误差至多
\(C[R(R\gamma_R)^{-3/2}+(R\gamma_R)^{-1/2}]\)，由 \(|e^{ix}-1|\le |x|\) 及高斯矩。这给 (5)。

## 三　由小远幅逼迫外部模消失

对 \(\nu=|h|q\omega\ge k\)，取任何紧区间 \(I\subset(-1,1)\) 满足
\[
               \inf_I(\nu-\kappa)>0,\qquad
               \sup_I S(\nu,\kappa)<\alpha .
\]
由 (3)–(5) 及 \(\|\mathcal A_{h,R}\|_{L^2(dt)}
 \le (2\pi)^{-1/2}\|\mathcal A_R\|_2\)，必有
\[
  \mathcal M_h(t)=
   \int_{\rm cell}
       \exp\!\left[-ihq\omega s-ikt p_2+
                     p_1\sqrt{\nu^2-k^2+k^2 t^2}\right]d\lambda=0
                  \quad (t\in I).                                  \tag{6}
\]
确实将 (4) 除以 (5) 前因子及 \(N_R\)，其左边在 I 的二范数趋零。即使 \((\log B_R)/R\to\infty\)，
\((R+\log(2+B_R))B_R^{-1}\exp(R\sup_I S(\nu_R,\kappa))\) 也压倒任意固定幂。右边的矩由归一荷收敛而一致收敛。

若 \(\nu>k\) 且 \(S(\nu,k)<\alpha\)，可取含零的 I。置 \(\beta=\sqrt{\nu^2-k^2}\)，则
\[
              \int e^{-ihq\omega s}
                 e^{\beta(p_1\cos z+p_2\sin z)}\,d\lambda
\]
关于 z 整，取 \(z=-i\operatorname{arsinh}(kt/\beta)\) 即为 (6)。故此函数恒零。该阶平直外段是轴源 \(e^{-ihq\omega s}d\lambda\) 推到 p 后与 \(K_0(\beta|p|)/(2\pi)\) 的卷积乘 \(-1/P\)。在大圆上的各角阶，其外径函数是衰减的 \(K_{|j|}(\beta r)\)，系数正比于源对
\(I_{|j|}(\beta |p|)e^{-ij\arg p}\) 的矩。这也可直接通过径向分离和 Wronskian 得到。上述整函数的全部 Fourier 系数为零，恰使所有这些矩为零。因此这个轴阶在管外恒零。

若 \(\nu=k\)，零点两侧分别可取靠近零的小开区间使 (6) 成立。两侧指数分别给 \(k|t|(p_1\mp i p_2)\)，取整函数导数即得两种符号的全部谐矩为零。由对数核在大圆外的幂级数，极限临界阶的对数层势外段全消，包括总荷的对数项。尚须单独排除归一化的临界常数。

## 四　阈值漂移可任意慢

仅在 \(\nu=k\) 考虑本节，此时 \(kP=2\pi|h|\)。记 \(L_R=\log A_R\to\infty\)，则
\[
               |\nu_R-k|\lesssim A_R^{-1},\qquad
                     L_R\le (2/3)\log R .
\]
取 \(u_R=L_R^{-2}\)，对 \(u_R\le t\le 2u_R\) 有 \(\gamma_R\asymp u_R\)，\(R\gamma_R^3\to\infty\)，且 \(S(\nu_R,\kappa)=o(1)\)。由 (3)–(5) 在此区间至少有一点，使
\[
 \left|\int e^{-i\xi_Rs-ikt p_2+\gamma_Rp_1}\,d\lambda_R\right|
       \le C (Ru_R^3)^{-1/2}+o(L_R^{-2})=o(L_R^{-1}).
\]
缩区间取点的 \(u_R^{-1/2}\) 损失仍被指数差吸收。去掉横向指数并把 \(\xi_R\) 换成 \(\operatorname{sgn}(h)k\)，误差至多 \(C(u_R+A_R^{-1})=o(L_R^{-1})\)。这就给 \(H_{i,\pm,R}/B_R\to0\)，两种符号分别取 h 及其相反数。故临界常数也不可能留下。

严格传播阶已由归一齐次场通量为零而消失。非零导模在外管不恒零，因而至少有一个有限 h 的非零闭通道。第三节遂给 (1) 和 \(\alpha<\infty\)。本稿对 (1) 中取等没有作额外断言。仍需处理全部可见轴阶的穿隧代价都大于等于实际增长率的共同导模。
