# 第 1366 轮　纯束远端排除所有旋量方向的等号

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1366 共用室内能量](flow-1366.md) · [1365 单列及行迹接续](flow-1365.md)

**结论。** 在 [1366](flow-1366.md) 的 N、X 同测反设下，对每个固定非空室 W，存在 \(\epsilon_W>0\)，使该稿式 (2)、(7) 和 (9) 的右端均能乘以 \(1-\epsilon_W\)，式 (8) 的右端能换成 \(\sum_W(1-\epsilon_W)K_W\)。这对全部有限方向表、正权及允许选择的入流点同时成立，包含单列与相反双列。式 (9) 对所有给定的实 1-Lipschitz 函数同时成立。这里固定了真件、入射方向和波数，没有给出仅用壁压可计算的统一余量。

论证中需要 W 内的场是一个连通外域中纯平面波实验的真实总场的限制。无须将另一件的场穿过真壁，也不把口袋里的两份场合并。

## 一　延后一次 Cauchy

沿用 [1366 §§一、二](flow-1366.md) 的记号。取当前真件 j 的总场 \(U=U_j\)，其整个外域为 \(X_j\)。记
\[
 A=\Sigma(\nabla U)-ikU1_2,\quad
 L_m=\partial_m A+(ik/3)\Sigma_m A,\quad
 P=\sum_a\lambda_a c_a c_a^*=\tfrac12(1_2+\Sigma(v_*)).
\]
把室内量写成在 \(X_j\) 上有定义的函数
\[
 g_P=R^2=\operatorname{tr}(P A^*A),\qquad
 h_P=\mathcal T=\sum_m\operatorname{tr}(P L_m^*L_m).
\]
它们实解析且非负。由该稿式 (3)，
\(\int_W g_P=M_W>0,\ \int_W h_P=T_W(v_*)>0\)。

在该稿式 (6) 之前，直积曲线长度已经给出
\[
 d_*(x,\mathcal B_a(x))\le\int_0^l\sqrt{e_a}\,du .
\]
对每个 a 的入流集合 \(E_a\) 积分，弧长 u 所扫体积元为
\(d\mu_{W,a}^-\,du/|Ac_a|^2\)。弧上 \(g_P>0\)，且 \(g_P e_a\le 2h_P/3\)。同列首出弧扫掠无重叠，故
\[
\begin{aligned}
 \sum_a\lambda_a\int_{E_a}d_*(x,\mathcal B_a(x))\,d\mu_{W,a}^-(x)
 &\le \int_{W\cap\{g_P>0\}}\sqrt{\frac{2h_P}{3g_P}}
                          \sum_a\lambda_a|Ac_a|^2\,dx\\
 &=\sqrt{2/3}\int_W\sqrt{g_P h_P}\,dx
 \le \sqrt{2M_W T_W(v_*)/3}=K_W .                                  \tag{1}
\end{aligned}
\]
此处只在末步对两个非负函数用 Cauchy。若末步取等，便有 \(h_P=c g_P\) 于 W，其中 \(c=T_W(v_*)/M_W\)。由连续性这在开集上逐点成立。

## 二　等号迫使旋量强度在整个真外域调和

由于 \(\sum_m\Sigma_m\partial_m A=-ikA\)，展开平方得
\[
 h_P=\sum_m\|\partial_m A\sqrt P\|_F^2-\tfrac13k^2g_P,\qquad
 \Delta g_P=2h_P-\tfrac43 k^2 g_P .
\]
末式用 A 的每个分量满足 Helmholtz 方程。故若 (1) 末步取等，由实解析唯一延拓及 \(X_j\) 连通，
\[
                    \Delta g_P=(2c-4k^2/3)g_P
                                \qquad\text{在 }X_j .                \tag{2}
\]

令 \(x=r\omega,\ |\omega|=1\)，真散射远幅为 F，记 \(D(\eta)=ik(\Sigma(\eta)-1_2)\)。在无穷远
\[
 A(r\omega)= e^{ikr\,d\cdot\omega}D(d)
             +\frac{e^{ikr}}r\big(F(\omega)D(\omega)+O(r^{-1})\big).
                                                                         \tag{3}
\]
括号中余项对 \(1/r,\omega\) 光滑到 \(1/r=0\)，可由固定大球上的 Green 表示对核提取 \(e^{ikr}/r\) 后微分得到。F 实解析且不恒零。否则由 Rellich 和外域连通性，真散射场处处为零，与入射在声软壁上模为一矛盾。

令
\[
 \alpha=\operatorname{tr}(P D(d)^*D(d))=2k^2(1-d\cdot v_*),\qquad
 C_P(\omega)=\operatorname{tr}(P D(d)^*D(\omega)).
\]
若 \(\alpha>0\)，则
\[
 g_P(r\omega)=\alpha+\frac2r\Re\!\left[
    e^{ikr(1-d\cdot\omega)}F(\omega) C_P(\omega)\right]+O(r^{-2}).
                                                                         \tag{4}
\]
由 (3) 使用直角坐标微分，得 \(\Delta g_P=O(r^{-1})\)。在 (2) 中令 r 趋于无穷，得 \(2c-4k^2/3=0\)。

若 \(\alpha=0\)，则 \(D(d)\sqrt P=0\)，且 \(v_*=d\)。入射项在 \(A\sqrt P\) 中完整消失，所以
\[
 g_P(r\omega)=\frac{2k^2}{r^2}(1-d\cdot\omega)|F(\omega)|^2
                        +O(r^{-3}) .                                 \tag{5}
\]
此时 \(r^2g_P\) 对 \(1/r,\omega\) 光滑，因而 \(\Delta g_P=O(r^{-4})\)。取首项系数正的方向，在 (2) 中乘 \(r^2\) 再取极限，同样得 \(2c-4k^2/3=0\)。

## 三　调和性与两类真远端都矛盾

当 \(\alpha>0\) 时，若 \(g_P\) 调和，则
\[
            |y|^{-1}\big(g_P(y/|y|^2)-\alpha\big)
\]
在原点附近的穿孔球调和，且由 (4) 有界，可去奇点。故 \(r(g_P(r\omega)-\alpha)\) 沿每个方向都有极限。然而 \(C_P(d)=\alpha>0\)，在 d 附近能选到 \(\omega\ne d\) 且 \(F(\omega)C_P(\omega)\ne0\)。该方向上 (4) 的相位速度 \(k(1-d\cdot\omega)>0\)，给出非零振幅的振荡，不可能有上述极限。

当 \(\alpha=0\) 时，若 \(g_P\) 调和，大球面上的球均值必为 \(a+b/r\)，因其满足 \((r^2\overline g_P')'=0\)。由 (5) 知两常数均为零，然而 (5) 首项的球均值系数严格为正。这同样矛盾。

## 四　取一致余量

在所有半正定 Hermitian 矩阵 \(P\) 且 \(\operatorname{tr}P=1\) 的紧集上，函数
\[
          \frac{\int_W\sqrt{g_P h_P}}
               {\sqrt{(\int_Wg_P)(\int_Wh_P)}}
\]
连续。事实上每个 P 由谱分解都是允许的列组合，分母处处严格为正，分子由支配收敛连续。第二、三节排除了值一，故最大值小于一。若同时允许两种 Pauli 手性，可对两套标准矩阵取较大的最大值，酉换基不变。记所得最大值为 \(\rho_W\)，取 \(\epsilon_W=1-\rho_W>0\)，便得 (1) 的一致加强。

[1366 式 (7)、(8)](flow-1366.md) 的室内段均逐室使用 (1)，外段的扣除保持原样。式 (9) 用 \(v,-v\) 各半权，因 \(P=1_2/2\) 与 v 无关，对所有压力标记测试可用同一个严格余量。其左端对测试函数取上确界后仍严格。

[1365](flow-1365.md) 采用单列距离 D 的各项也适用同样加强。直接用该稿式 (4) 的单列速度，因直积曲线的端点距离至少为 D，沿该弧有 \(D\le\int\sqrt e\,du\)。取 \(P=cc^*\)，同样得到 (1) 的最后两步。此处不对含指定长度价格的 \(C_\xi\) 作相同断言。

以上排除的是等号。尚未证明不同真件的同测反设会强迫任一压力代价达到该端点。

## 五　用壁压计算单个测试的余量

可再由 (1) 得到一个只使用壁面资料的数值上界。写
\[
 T=T_W(v_*),\quad M=M_W,\quad c=T/M,\quad
 \rho(P)=\frac{\int_W\sqrt{g_Ph_P}}{\sqrt{MT}},\qquad
                 \beta=2c-4k^2/3 .
\]
任取在闭室邻域光滑的非零测试 \(\Delta\phi=\beta\phi\)，允许复值。记
\[
 \begin{split}
 B(P,\phi)=\int_{\partial W}
       \big[&-2\phi\big(H|q|^2+
                 \tau v_*\cdot(n\times\Im(\bar q\nabla_{\partial W}q))\big)
                    -|q|^2\partial_n\phi\big]\,dS .
 \end{split}
\]
则
\[
                 \rho(P)^2\le 1-
        \frac{|B(P,\phi)|^2}{16 T^2\|\phi\|_{L^\infty(W)}^2}.          \tag{6}
\]
事实上壁上 \(g_P=|q|^2\)，由[多列稿 §二](flow-1366.md) 的 \(\partial_n A\) 公式得 \(\partial_n g_P\) 为方括号内乘 \(\phi\) 的系数。Green 公式在横交室照常成立，棱零面积，各片从本份真实光滑场取值。因此
\[
 B(P,\phi)=2\int_W \phi(h_P-cg_P).
\]
将后一差写作
\((\sqrt{h_P}-\sqrt{c g_P})(\sqrt{h_P}+\sqrt{c g_P})\)，两个因子的平方积分分别为 \(2T(1-\rho(P)),2T(1+\rho(P))\)，由 Cauchy 得 (6)。例如取 \(\phi=e^{\zeta\cdot x}\)，其中 \(\zeta\cdot\zeta=\beta\) 不取共轭。给定 P 时任一非零读数都使 (1) 中 K 的乘数获得显式的严格上界。未证明这类读数对每个 P 总能非零，第四节的统一严格性不依赖这一点。
