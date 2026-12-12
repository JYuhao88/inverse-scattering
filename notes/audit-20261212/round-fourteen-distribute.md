# 第十四轮　任意正测度的多窗实现

[第十三轮的流体谱隙估计](round-thirteen-large.md) · [单窗整圆响应](round-thirteen-window.md)

第十三轮固定一处窗心，调节薄壳厚度得到整个响应圆。多处开窗时，实核在各窗的质量和相对符号都未知。本节用一个不动点同时指定实核的零特征值与每个窗上的绝对质量。再用真实出射场选定实核的符号，得到所有窗同号的极限。无需已知单孔的渐近展开。

## 1　结论与量词

取三维有界连通光滑域 \(\Omega\)，边界 \(\Gamma\) 和外域 \(X\) 均连通。固定 \(k>0\) 且 \(k^2=\lambda_1(\Omega)\)，即 Dirichlet 首特征值。取外法向 \(\nu\) 指向 \(X\)。对任一声软障碍物 \(D\)，记

\[
 U_D(x,d)=e^{ikd\cdot x}+s_D(x,d),\qquad
 s_D(r\omega,d)=\frac{e^{ikr}}r A_D(\omega,d)+O(r^{-2}).
\]

对 \(\Gamma\) 上任意 Borel 概率测度 \(\mu\) 定义

\[
 q(z,d)=\partial_\nu U_\Omega(z,d),\quad
 q_\mu(d)=\int_\Gamma q(z,d)\,d\mu(z),\quad
 H_\mu(\omega)=q_\mu(-\omega)/(4\pi),\quad M_\mu=\|H_\mu\|_{L^2(S^2)}^2 .
\]

**定理。** \(M_\mu>0\)。给定任意 \(C\in\mathbb C\) 满足
\[
                         kM_\mu|C|^2=\Im C ,
 \tag{1}
\]
存在一列光滑连通声软障碍物 \(D_j\subset\Omega\)，各自的外域连通。在 \(\Gamma\) 上除有限多个互不相交的坐标盘外，\(\partial D_j\) 与 \(\Gamma\) 重合。坐标盘的直径之和趋于零，\(|D_j|\to0\)，\(\overline D_j\) 按 Hausdorff 距离趋于 \(\Gamma\)。同一列几何对所有实单位方向 \(d\) 同时满足
\[
\begin{split}
 A_{D_j}(\omega,d)&\longrightarrow
               A_\Omega(\omega,d)+ C q_\mu(d)H_\mu(\omega),\\
 \gamma U_{D_j}(\cdot,d)\,dS &\overset{*}{\rightharpoonup}
                 Cq_\mu(d)\,\mu .
\end{split} \tag{2}
\]
第一行对两个角变量一致。第二行的 \(\gamma\) 是将总场在 \(D_j\) 中补零以后取到 \(\Gamma\) 的迹，对每个连续测试函数，收敛对 \(d\) 一致。若 \(\mu\) 恰由 \(m\) 个点质量构成，整列可只用这 \(m\) 个固定窗心。对于一般 \(\mu\)，允许各步所用的窗数增加。

任意非零有限正测度可按总质量归一化。若改用 \(a\mu\)，\(a>0\)，则 \(H,q\) 分别乘 \(a\)，\(M\) 乘 \(a^2\)，\(C\) 改取 \(C/a^2\) 即可。每次真实实验仍只需一个方向。若 \(q_\mu(d)=0\)，该方向的极限修正就是零。本定理没有断言任何有限 \(j\) 上的精确等远场。

## 2　固定外域的输入

记 \(T=R+iJ\) 为 \(\Gamma\) 上出射 Dirichlet 到 Neumann 算子，法向仍指向 \(X\)，\(\mathcal P\) 为同一 Dirichlet 数据到远场的映射。用[单窗证明](round-thirteen-window.md)中的 Green 公式，配对在第一槽线性，
\[
 \mathcal P f(\omega)=\frac1{4\pi}\int_\Gamma f(z)q(z,-\omega)\,dS_z,
 \qquad
 \langle Jf,g\rangle=k\langle\mathcal P f,\mathcal P g\rangle .
 \tag{3}
\]
\(R,J\) 对实数据是实对称算子。第一式也给出有限测度到 \(C(S^2)\) 的有界映射。

该映射对有限测度单射。若 \(\mathcal P\mu=0\)，用总变差有界的光滑密度弱星逼近 \(\mu\)。Poisson 提升在外域紧集上光滑收敛，包括在包围球附近。由球面出射表示，极限仍出射且远场为零，故由 Rellich 消失。对任意紧支于开外域的光滑右端，以零迹出射解作双线性 Green 配对并过极限，得到其法向导数与 \(\mu\) 的配对为零。

这些法向导数一致逼近任意给定的 \(\psi\in C^\infty(\Gamma)\)。取支在闭外领圈的光滑函数 \(v\)，使迹为零、法向导数为 \(\psi\)，再选二阶法向 Taylor 系数使 \((-\Delta-k^2)v\) 在壁上为零。把这个右端在宽度为 \(\delta\) 的近壁层中截去。因右端在层中为 \(O(\delta)\)，截断误差在 \(H^1\) 中为 \(O(\sqrt\delta)\)。固定光滑外域的出射估计与边界正则性使解在近壁处按 \(H^3\) 收敛到 \(v\)，从而按 \(C^1\) 收敛。故 \(\mu\) 与任意 \(\psi\) 的配对为零，单射得证。特别地，每个概率测度都满足 \(M_\mu>0\)。

## 3　带闭孔参数的实自伴问题

先取
\[
 \mu=\sum_{i=1}^{m}\lambda_i\delta_{y_i},\qquad
 \lambda_i>0,\quad \sum_i\lambda_i=1
\]
且各 \(y_i\) 两两不同。固定 \(\tau\in\mathbb R\)。先实现 \(C=1/((\tau-i)kM_\mu)\)。

在各窗心附近取互不相交的坐标图。令 \(\alpha\) 遍历闭单纯形 \(\Delta=\{\alpha_i\ge0,\sum_i\alpha_i=1\}\)。第 \(i\) 个窗的坐标半径为 \(\epsilon\alpha_i\)。正半径时取同一光滑径向剖面缩放成 \(b_i\)，使中心四分之一半径内为 2，坐标盘外为零，在 \(0<b_i<2\) 上严格递减且导数非零。零半径时取 \(b_i=0\)。记 \(b=\sum_i b_i\)。在固定领圈中以 \(t\) 表示内向法距，取
\[
 D(h,\epsilon,\alpha)
   =\{(z,t):(1-t/h)^2+b(z)<1\},
 \qquad h>0.
 \tag{4}
\]
厚度至多 \(2h\)。在 \(b=1\) 处切向导数非零，其余边界点有非零法向坐标导数。非空实体纤维均含 \(t=h\)，底面为连通闭曲面挖去有限个不交闭盘，实体因而连通。小 \(h\) 时去掉厚度 \(2h\) 的内领圈仍有连通核心，它经每个开窗的中心通道连到外域。对 \(0<b<1\) 上的外侧窄缝，保持 \(t\) 不变向窗心移动即可进入中心通道。因此 \(\Omega\setminus\overline D\) 和全外域均连通。

在固定空间 \(H^1(\Omega)\) 中取闭子空间
\[
 V_D=\{u:u=0\text{ a.e. 于 }D\},\qquad
 Q(u,v)=\int_\Omega(\nabla u\cdot\nabla\bar v-k^2u\bar v)
               -\langle(R+\tau J)\gamma u,\gamma v\rangle .
 \tag{5}
\]
用复形式时按上式作实对称形式的复化。记 \(L_i\) 为第 \(i\) 个窗心处固定半径 \(\epsilon\) 的坐标盘。所有迹均支在 \(\bigcup_i\overline L_i\)。

对固定的有限窗心及 \(\tau\)，只要 \(\epsilon\) 充分小，\(-R-\tau J\) 在上述支撑的整个迹子空间上非负。否则取迹在 \(H^{1/2}\) 中单位化的反例。支集表面积趋零迫使迹弱趋零，提升在固定截断外域弱 \(H^1\) 趋零且强 \(L^2\) 趋零，在包围球上光滑趋零，远场也趋零。由 (3) 可去掉 \(J\) 项的 \(o(1)\) 贡献。Green 公式将 \(-R\) 的配对化为截断外域的梯度能量加 \(o(1)\)。反例的负号迫使提升的梯度范数也趋零，与迹单位化矛盾。因而 \(Q+(k^2+1)\|\cdot\|_2^2\) 控制 \(H^1\) 范数平方并弱下半连续。以 \(L^2(\Omega)\) 为质量内积，前两个变分值 \(\nu_1,\nu_2\) 都达到。

当 \(h,\epsilon\to0\) 时，一致于 \(\alpha\)，有
\[
 \nu_1\to0,\qquad
 \nu_2\ge\frac12(\lambda_2(\Omega)-k^2)>0
 \quad\text{对充分小的参数成立。}
 \tag{6}
\]
上界取 \(\Omega\) 的单位正基态 \(e\)，在 \(t\le 2h\) 处截为零、在 \(t\ge3h\) 处保留原值，因光滑零迹在 \(H^1\) 中只损失 \(o(1)\)。反向任取单位质量、形式值有上界的向量，它们在 \(H^1\) 有界，弱极限由迹到 \(L^2\) 的紧性和支撑收缩而属于 \(H^1_0(\Omega)\)。代入第一向量得 \(\liminf\nu_1\ge0\)。若第二值违反 (6)，取两个正交单位向量的共同子列，极限仍正交归一。因边项非负且梯度弱下半连续，整个二维极限空间上移位后的 Rayleigh 商至多为半个谱隙，矛盾。故第一值单重，且其 \(L^2\) 正交补上 \(Q\) 一致控制 \(H^1\) 范数平方。

### 闭孔处的连续性

固定小 \(\epsilon\)，令 \((h_n,\alpha^{(n)})\to(h,\alpha)\)，其中 \(h>0\)。若可行向量弱 \(H^1\) 收敛，极限在极限实体上为零。事实上，该实体内部避开消失窗心有限条法向纤维的任一紧集，最终都在变化实体中。被略去的纤维体积为零。

反向先把所有正在消失的孔视作闭合。对极限半径为正的窗，在坐标盘内按新旧半径比缩放，在图内稍大一圈平滑变回恒等。另在整个相关法向薄层用 \(t\mapsto h_n t/h\)，更深处平滑变回恒等。这给出趋于恒等的光滑微分同胚，将极限实体送到闭合上述孔后的新实体。重新开孔只会减少实体约束。因此任一极限可行函数经输运后成为新参数的可行函数，并由光滑逼近和换元在 \(H^1\) 中强收敛。

用输运后的极小元得上半连续性，反向以新极小元的弱紧性、质量强收敛及共同支撑迹子空间上的弱下半连续性得下半连续性。故 \(\nu_1\) 连续。设 \(v\) 是实的归一化第一向量，单重性及迹的紧性给出 \(g=\gamma v\) 在 \(L^2(\Gamma)\) 中模整体正负号连续。

## 4　同时指定权重和零特征值

\(g\) 不可能为零。否则中央开口的一片上由变分方程得零 Cauchy 数据，方程为 \((-\Delta-k^2-\nu_1)v=0\)。唯一延拓及内侧流体连通性与归一化矛盾。定义
\[
 W_i(h,\alpha)=\frac{\int_{L_i}|g|\,dS}{\|g\|_{L^1(\Gamma)}} .
\]
该映射连续、非负且总和为一，\(\alpha_i=0\) 时 \(W_i=0\)。

先取任意充分小的固定 \(h_+>0\)，再取充分小的 \(\epsilon\)，则 \(\nu_1(h_+,\alpha)>0\) 对所有 \(\alpha\) 成立。否则在缩窗极限中，上节的紧性给出 \(\Omega\) 的单位基态，在整层 \(0<t<2h_+\) 上为零，矛盾。固定此 \(\epsilon\)，取充分小的 \(h_->0\) 则 \(\nu_1(h_-,\alpha)<0\) 对所有 \(\alpha\) 成立。的确，至少某个 \(\alpha_i\ge1/m\)。在相应中心半径 \(\epsilon/(5m)\) 的通道中，取固定光滑提升 \(v_i\)，迹非负且不恒零。暂在 \(H^1(\Omega)\) 上计算 (5)，得
\[
 Q(e,e)=0,\qquad Q(e,v_i)=\int_\Gamma \partial_\nu e\,\gamma v_i<0
\]
其中严格号来自 Hopf 引理。先为 \(e+\delta v_i\) 取小正数 \(\delta\) 得负形式值，再按上节截断 \(e\) 得可行的负值试验。只有有限个 \(i\)，故可统一取 \(h_-\)。

在 \([h_-,h_+]\times\Delta\) 上作连续自映射
\[
 h'=\operatorname{proj}_{[h_-,h_+]}(h-\nu_1),\qquad
 p_i=(\lambda_i-W_i)_+,\qquad
 \alpha_i'=\frac{\alpha_i+p_i}{1+\sum_\ell p_\ell}.
\]
取 Brouwer 不动点。厚度的两端严格号给 \(\nu_1=0\)。若 \(\sum p_i>0\)，总和相等迫使某个 \(W_i>\lambda_i\)。此处 \(p_i=0\)，不动点条件给 \(\alpha_i=0\)，与 \(W_i>0\) 矛盾。因而每个 \(W_i=\lambda_i\)，所有窗都打开。让 \(h_+\) 任意小、再让 \(\epsilon\) 任意小，得到一列 \(h,\epsilon\to0\) 的调准几何。

## 5　绝对质量怎样变成真实有符号迹

固定有限窗心和 \(\tau\)。取略外扩的光滑域 \(\Omega\Subset V\Subset W\)，使 \(\lambda_2(W)>k^2\)。由域单调性，[流体谱隙估计](round-thirteen-large.md)给出所有 \(d\) 的真实远场一致有界。对调准几何按 \(L^2(\Omega)\) 分解
\[
 U_D|_\Omega=a_d v+w_d,\qquad w_d\perp v,\qquad f_d=\gamma U_D .
\]
记号中已将场补零。取任一 \(u\in V_D\)，有
\[
 Q(U_D,u)=\langle q(\cdot,d)+(i-\tau)Jf_d,\gamma u\rangle .
 \tag{7}
\]
的确，在 \(X\) 中总场为 \(U_\Omega\) 加上 \(f_d\) 的出射提升。将 \(u\) 在外领圈以相同迹作紧支延拓，在真实障碍物外域的全局弱方程中测试，再按 \(\Gamma\) 分开。这样无需对固壁与参考壁之间带尖点的窄缝单独作分部积分。

由 \(\mathcal P f_d=A_D-A_\Omega\) 一致有界和 (3)，(7) 右端受常数乘 \(\|u\|_{H^1}\) 控制。取 \(u=w_d\)，用 \(Q(v,\cdot)=0\) 及正交补上的一致强制性，得 \(\|w_d\|_{H^1}\) 一致有界。因此 \(\|\gamma w_d\|_1=o(1)\)，这里用到迹的支撑面积趋零。设
\[
 g_0=\frac{g}{\|g\|_1},\qquad b_d=a_d\|g\|_1 .
\]
于是
\[
                         f_d=b_dg_0+o_{L^1}(1)
 \tag{8}
\]
对所有 \(d\) 一致。取 \(u=v\) 再用 \(g_0\) 为实，得精确等式
\[
 (\tau-i)k\langle\mathcal P f_d,\mathcal P g_0\rangle
       =\int_\Gamma q(z,d)g_0(z)\,dS_z
       =4\pi(\mathcal P g_0)(-d).
 \tag{9}
\]

**选定符号。** 对每个几何仅在这一步选使 \(|(\mathcal P g_0)(-d)|\) 最大的方向。因 \(\mathcal P g_0\ne0\)，用最大值至少为 \(L^2\) 范数除以 \(\sqrt{4\pi}\) 和 Cauchy 不等式，可消去同一个非零范数，得到
\[
 \|\mathcal P f_d\|_2\ \ge\ \frac{\sqrt{4\pi}}{k\sqrt{1+\tau^2}} .
\]
由 (8) 及 \(\mathcal P:L^1\to L^2\) 有界，在这一方向 \(|b_d|\) 有统一正下界。由[谱隙估计第 4 节](round-thirteen-large.md)，可选单位复数 \(\zeta\) 使 \(\Im(\zeta U_D)\) 与 \((\Re(\zeta U_D))^-\) 在 \(W\) 中有一致 \(H^1\) 界。它们在 \(\Gamma\) 的迹都有趋零的 \(L^1\) 范数。代入 (8)，因 \(g_0\) 实且 \(\|g_0\|_1=1\)，得到 \(\Im(\zeta b_d)=o(1)\)。整体翻转 \(v\) 的符号可使 \(\Re(\zeta b_d)\) 具有统一正下界。再用负部函数为 1-Lipschitz 得
\[
 \Re(\zeta b_d)\int_\Gamma (g_0)^-\,dS
       \le\|(\Re(\zeta f_d))^-\|_1+o(1)=o(1).
\]
这个符号此后对该几何的所有入射方向共用。由于各盘绝对质量恰为 \(\lambda_i\)，上式排除了正负窗之间的抵消，故 \(g_0\,dS\overset{*}{\rightharpoonup}\mu\)。

固定核光滑，故 \(\mathcal P g_0\to H_\mu\) 以及 (9) 中间项趋于 \(q_\mu(d)\) 都是角变量上一致的。将 (8) 代回 (9)，用 \(M_\mu>0\) 即得
\[
 b_d=\frac{\int_\Gamma q(z,d)g_0(z)\,dS_z+o(1)}
              {(\tau-i)k\|\mathcal P g_0\|_2^2}
       \longrightarrow\frac{q_\mu(d)}{(\tau-i)kM_\mu}
       \quad\text{一致于 }d .
\]
这里并未先假定 \(b_d\) 有界。这样证明 (2) 的有限原子版本。遍历实 \(\tau\) 恰得 (1) 全部非零圆点，逆参数为 \(\tau=\Re C/\Im C\)。\(\tau\) 只用于挑选几何，物理边条件始终为声软 Dirichlet 条件。

## 6　任意分布与零响应

取有限原子概率 \(\mu_n\overset{*}{\rightharpoonup}\mu\)。固定核光滑给 \(q_{\mu_n}\to q_\mu\)、\(H_{\mu_n}\to H_\mu\) 一致及 \(M_{\mu_n}\to M_\mu>0\)。对 \(C\ne0\) 固定上述 \(\tau\)，对 \(C=0\) 则取 \(\tau_n\to+\infty\)。记 \(C_n=1/((\tau_n-i)kM_{\mu_n})\)。在 \(C(\Gamma)\) 中选可数稠密测试族。对每个 \(n\) 从相应的有限构造中选充分靠后的一项，使

* 远场相对于第 \(n\) 个目标的误差、前 \(n\) 个测试的测度误差均小于 \(1/n\)，均对 \(d\) 一致。
* \(\sup_d\|f_d\|_1\le 1+\sup_d|C_n q_{\mu_n}(d)|\)，这由 (8) 及系数一致收敛给出。
* 厚度和窗盘直径之和均小于 \(1/n\)。

总变差一致有界，故由稠密性可过渡到任意连续测试。有限原子的零响应可保持原窗心，只令 \(\tau_n\to+\infty\)。几何收敛直接来自 (4)，实体完全包含在厚度 \(2h\) 的领圈内，遗漏壁点距闭实体至多为对应窗盘直径。

## 7　对一般唯一性问题的含义

仅从缺口直径总和趋零，无法推出极限等效源只支在少数点，也不能用不同开口之间的耦合来否定给定正测度。概率测度和圆参数都可以实现。若想通过这种极限排除真实匹配，仍须证明相应极限场与竞争体迫使的零面或通路条件冲突。弱星极限不控制有限阶段的精确零迹，尤其在 \(q_\mu(d)=0\) 的相消方向，不能从极限等场直接构造反例。

本文使用的前驱为 [59712326e55bf102](../../experiments/danus/signed-runs/round13-large/receipt.json) 与 [7e6a920f3a4256bf](../../experiments/danus/signed-runs/round13-hole/receipt.json)。多窗构造已通过 Danus 独立 AI 审稿，事实 [62c5b085ad10ee40](../../experiments/danus/signed-runs/round14-distribute/62c5b085ad10ee40.md)，验证 [f1154b100a547f17](../../experiments/danus/signed-runs/round14-distribute/receipt.json)。这是纸面证明，尚未在 Lean 中形式化。
