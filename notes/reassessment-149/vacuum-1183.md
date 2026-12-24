# 第 1183 轮　删去辅助屏后的真空能量下界

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1182 内移屏](inset-1182.md) · [1177 外幅读数](order-1177.md) · [222 单实相正交](quadrature-222.md)

## 一　用完整的低谱空间检验任意有限候选

固定任意合法 \(I\Subset O\)。记 \(P=O\setminus\bar I,\ S=\partial O,\ q=\partial_\nu U_O\)，
\[
 m=\#\{\lambda_j(P)<k^2\},\qquad
 \mathcal E=\ker(-\Delta_{P,D}-k^2),\qquad
 W=\{\partial_\nu x|_S:x\in\mathcal E\},
\]
按重数计，取复空间，法向指向 O 外。所有模在两端零迹。令 \(\Pi_W\) 为壁面二范数正交投影。令 J 为任意合法真件，
\[
 I\subseteq J\Subset O,\qquad
              \lambda_m(O\setminus\bar J)\le k^2-\epsilon           \tag{1}
\]
其中 \(\epsilon>0\) 固定；\(m=0\) 时不要求谱条件。允许 J 接触 I，甚至相同。给定非空开观测片 B，置
\[
 \begin{split}
 f&=U_J|_S,\quad b=A_J-A_O,\quad
 g=\min\{g_0,\operatorname{dist}(\partial J,S)\},\\
 \mathcal L(b)&=\Re(4\pi\overline{b(d)}+2ik\int A_O\bar b),\quad
 \delta=\operatorname{dist}_{L^2(S)}(q,W).
 \end{split}
\]
这里 \(0<g_0\le1\) 只依赖固定壁的法管，取足够小。若 I 与 O 不同测，则 \(\delta>0\)。因为 \(\mathcal E\) 中命中 q 的元可和 \(U_O\) 精确拼接成 I 外的物理解，逆向取实际室场即可。

**定理。** 不要求 J 由任何给定微结构实现，不引入势。存在与 J 无关的常数 C，使每个满足 (1) 的 J 都有
\[
 g\,\delta^2\ \le C\left(
   [\mathcal L(b)]_+ +\|b\|_{L^2(B)}^2
       +\|\Pi_W f\|_2+g^{-1}\|\Pi_W f\|_2^2\right).                \tag{2}
\]
常数允许依赖固定 I、O、k、d、B 和 \(\epsilon\)。特别地

* \(k^2\) 不是 P 的根时，右端只用真远幅。此时 \(\|b\|_\infty\ge c g\)。即使夹层有低模、J 光滑性全无一致界，只要保留 (1) 就成立。\(W\ne0\) 时下文给出依赖 g 的纯远幅版本。
* 对任意 J 列，只要每个 \(K\Subset P\) 中 \(\operatorname{cap}(\bar J\cap K)\to0\)，就最终有同一个正 \(\epsilon\) 适用。位置允许同时贴两端，不限制体积消失速度、不限因子层数，不要求与旧件的形状收敛。若 \(b=o(g)\) 于全角一致范数且 \(\Pi_W f=o(g)\)，则原对 I 和 O 必须已经同测。
* 对**精确**同测的 J、O，在 (1) 下只能有 \(J=I\) 且 I、O 同测。这个定性结论单由严格谱单调也可得到。新的内容是任意观测片的差能量控制、随真壁距的定量下界以及重根时确需保留的有限迹项。没有从 (1) 推出一般唯一性。

第二项的容量推论是取 P 中固定的 m 维光滑紧支严格负试探空间，用容量截断避开新件，Gram 型保持严格负。只在这里需要这种极限假设。

## 二　统一控制去核余项

取大球 \(B_T\) 包住 \(\bar O\)，用 [1178](branch-1178.md) 的出射型 a。总场在各自真件内补零。置
\[
 w=U_J-U_O,\quad x=\Pi_{\mathcal E}^{L^2(P)}w,\quad
 r=w-\mathbf1_P x,\quad N=\|r\|_{H^1(B_T)} .
\]
则 \(r|_P\perp\mathcal E\)，r 在 O 外出射，迹 f，远幅 b。先证明存在一致 \(C_0\) 使
\[
             N^2\le C_0\big([\Re a(r,r)]_++\|b\|_{L^2(B)}^2\big).   \tag{3}
\]
若失败，除以 N，取一阶弱、二范数强极限 R。固定外球 Cauchy 数据按内估计和出射表示收敛。远幅在 B 为零，解析性与 Rellich 迫 R 在 O 外为零。因此 R 限制到 P 属 \(H^1_0(P)\)，仍与 \(\mathcal E\) 正交。

从每个变化的 \(O\setminus\bar J\) 取前 m 个实正交归一模 \(v_{j,l}\)，补零到 P。由 (1) 一阶有界，抽取同时一阶弱、二范数强极限 \(v_l\)。令
\(Q(u,v)=\int_P(\nabla u\cdot\nabla\bar v-k^2u\bar v)\)。
极限的 m 个元保持正交归一，任意组合的 Q 值由下半连续性至多为 \(-\epsilon\) 乘其二范数平方。要注意两份弱梯度不能直接相乘。逐级却有
\[
             Q(r|_P,v_{j,l})=0
\]
因为模在 J 和 S 上零迹，\(U_J\) 在剩余域内齐次，投影 x 在 P 内齐次。故对**任意固定**系数 \(c_l\) 有
\[
 Q(R+\textstyle\sum c_l v_l,R+\sum c_l v_l)
 \le\liminf_j\Re a\left(r_j/N_j+\sum c_l v_{j,l},
                                  r_j/N_j+\sum c_l v_{j,l}\right)
 \le -\epsilon\sum|c_l|^2 .                                        \tag{4}
\]
此处在球上对模补零，外球项由外领收敛消失。左侧 R 取在 P 内，右侧第二个不等式用归一化实能量上极限非正。

若 R 非零，(4) 给出 m 加一维的非正子空间，且其中与核相交只能在全部 \(c_l=0\) 的直线上，该直线又因 R 的体正交不含非零核元。严格负空间有维数 m，将这个子空间投影到严格负空间，必有非零元在投影核内，按谱分解非正只能为零模，矛盾。这里 R 不在各 \(v_l\) 的张成中也由 (4) 取抵消系数直接给出。故 R 为零。二范数和球面项趋零，单位一阶范数迫实能量趋一，再矛盾。这就证 (3)，未使用变化域法导的统一估计。

## 三　真实净距的代价

由 [1177](order-1177.md)，以及 x 在 P 的零迹与齐次性，
\[
        \Re a(r,r)=\mathcal L(b)-2\Re\int_S q_x\bar f,
           \qquad q_x=\partial_\nu x|_S .                           \tag{5}
\]
只需 \(q_x\) 在 W 中。对任意 \(\psi\) 光滑于 S，向内沿长 \(g/2\) 法管线性截断延拓到零，一阶范数至多 \(C g^{-1/2}\|\psi\|_{H^1(S)}\)。管内 r 从内侧解自由方程；由外侧导数 \(\Lambda_O f\)、U 的原压以及内投影法导，
\[
           \partial_\nu r|_{S,-}=q+\Lambda_O f-q_x .
\]
分部并用 \(\|\Lambda_O f\|_{H^{-1/2}}\le C N\)，得
\[
              \|q-q_x\|_{H^{-1}(S)}
                         \le C g^{-1/2} N .
\]
在固定有限维空间 \(W+\mathbb C q\) 上负一阶与二范数等价。因此
\[
           \sqrt g\,\delta\le C N,\qquad
                 \|q_x\|_2\le C(1+N/\sqrt g).                     \tag{6}
\]
代入 (3)、(5)，用 Young 不等式吸收 \(N\|\Pi_W f\|_2/\sqrt g\) 即得 (2)，且其右端同样控制 \(N^2\)。

若 \(b=0\)，则 \(f=0\)，故 \(N=0\)。于是 \(U_J=x\) 在 P 中补零后相等。若 J 严格增加，x 在开集差中零，唯一延拓给 \(x=0\)，违反 (6) 前的完整压力估计及 q 不恒零。所以只能 \(J=I\)。

## 四　有重根时仍可只比较远幅

固定 \(0<g\le g_0\)，记 \(\mathcal T_B:H^{1/2}(S)\to L^2(B)\) 为外件出射迹到 B 远幅的映射。其核为零，故伴随像在 \(H^{-1/2}(S)\) 中稠密。取 W 的正交归一基 \(p_l\)，定义有限数
\[
 C_W(\eta)=\inf\left\{
    (\sum_l\|z_l\|_{L^2(B)}^2)^{1/2}:
    \sum_l\|p_l-\mathcal T_B^*z_l\|_{H^{-1/2}}^2<\eta^2\right\}.
\]
零维取零。由迹估计和 \(b|_B=\mathcal T_B f\)，
\(\|\Pi_W f\|_2\le C_{\rm tr}\eta N+C_W(\eta)\|b\|_{L^2(B)}\)。
当 \(\delta>0\)，(6) 还给 \(1+N/\sqrt g\le C_\delta N/\sqrt g\)。故取 \(\eta=c_\delta\sqrt g\) 且 \(c_\delta>0\) 足够小，直接在 (3)、(5) 吸收，得
\[
 g\le C_\delta\left(
    [\mathcal L(b)]_+ +
       (1+g^{-1} C_W(c_\delta\sqrt g)^2)\|b\|_{L^2(B)}^2\right).     \tag{7}
\]
常数亦依赖第一节固定数据。这里没有给 \(C_W\) 随 \(\eta\) 趋零的一致增长率，故没有声称重根时仍有线性下界。若要求只看片 B，也可在 (5) 的
\(\Re\int_S q\bar f\) 上做同一逼近，把 W 扩大为 \(W+\mathbb C q\)，删除 (7) 的 \(\mathcal L\) 项，改变常数即可。

**原题边界。** 任意假想严格嵌套同测对 \(J,O\)，在 J 内再选任意更小参考件 I，则 (1) 必失败。实际谱计数还有更直接的理由，原 P 的负指标须足以容纳新域的全部负模及至少两个由严格域单调从低处升到临界的实模。故本轮没有用这一条件排除任意固定的孤立对。它排除了以保留全部严格低模的任意真空微结构来消掉原来固定压力缺额的办法。下一步只有在允许负指标确实下降时，才能逼近最后的谱障碍。
