# 第 130 轮　球场沿每条实射线的奇性与中心区的容量检验

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [球面 Mie 延拓](../ball-nodal-rigidity.md) · [第 129 轮 §§1–3](round-129.md) · [第 129 轮支撑与薄集](round-129-three.md)

## 1　结论

固定球 \(B=B_b(0)\Subset B_R\)，任意正频带 \(0<k_-\le k\le k_+<\infty\)，任意实单位入射方向 \(d\)。候选 \(I\subset B_R\) 满足原题光滑、内外连通条件。用同束平面波的复远幅，令
\[
       e(I)=\|a_I-a_B\|_{L^2(W)},\qquad
       M(I)=\|U_I\|_{L^2(B_{R+2})},
\]
其中固定可测 \(W\subset\mathbb S^2\) 的面积严格正，\(U_I\) 往实体内补零。容量用 \(1/|x|\)。给出三层结果。

**球的真实延拓。** 将球的总场从外侧延拓到去心空间，记作 \(U_B^{\rm ext}\)。对**每条**实单位方向 \(\omega\)，包括正背轴，均有
\[
            \limsup_{r\downarrow0}|U_B^{\rm ext}(r\omega)|=\infty .  \tag{1}
\]
非轴向还有下界
\[
       \limsup_{r\downarrow0} r\log^+|U_B^{\rm ext}(r\omega)|
                      \ge \tfrac12 k b^2 |d\times\omega| .          \tag{2}
\]
不主张沿射线单调，亦不由整球平均的发散推逐方向发散。

**有界场。** 给定 \(M_0<\infty\)。存在 \(\rho>0\)，对每个固定 \(h>0\) 有 \(\epsilon_h,c_h>0\)。只要 \(M(I)\le M_0,\ e(I)<\epsilon_h\)，对所有 \(|x|\le\rho\)、所有单位 \(e\)，都有
\[
       \operatorname{cap}\big(\bar I\cap N_h(x+[0,\infty)e)\big)
                          \ge c_h .                                  \tag{3}
\]
\(N_h\) 表示距离小于 \(h\) 的邻域。因而即使允许有界口袋和任意多低模，也不能从中心区选一个固定宽度且漏入实体容量趋零的直通道。这里的 \(h\) 可以远小于 \(\rho\)。

**只测一次的向内压缩。** 设 \(P\) 是任意秩 \(1,2,3\) 的正交投影，\(a\in\operatorname{ran}P\) 任意，定义
\[
 T_{\delta,P,a}(x)=x-\delta(Px-a),\qquad 0<\delta<1 .
\]
这沿垂直于仿射子空间 \(Px=a\) 的方向向它收缩，包含向平面、向直线和向点三种。存在 \(\rho>0\)，使对每个 \(h>0\) 可取 \(\epsilon_h,c_h>0\)，只要
\[
 \begin{split}
    e(I)<\epsilon_h,\qquad 0<\delta\le\epsilon_h,\qquad
   \operatorname{cap}\big(T_{\delta,P,a}\bar I\setminus\bar I\big)
                                                \le\epsilon_h\delta ,
 \end{split}                                                          \tag{4}
\]
就有**整个中心区**的容量下界
\[
               \inf_{|x|\le\rho}\operatorname{cap}(\bar I\cap B_h(x))
                         \ge c_h .                                   \tag{5}
\]
不要求给出多个倍率，不预设 \(a\) 有界，不要求场有界。这里不把 (5) 换成实际实体包含中心球，也不声称 \(h\to0\) 时仍有同一个容差。§§5–6 给出保留固定步长的版本。§7 把 (1)–(3) 延至正则解析弧，§8 由此处理在球心有非零漂移的仿射压缩。

以上都没有 \(\lambda_m(\Omega)\le k^2\)、谱间隔、球截面分支数或统一曲率要求。若外体 \(O\) 的远幅已在球容差内，则同测候选直接适用，无需认同口袋内的场。特别适用于 \(O\) 为充分小的球面光滑法向图扰动，这是固定球正问题拉回后的连续性及 \(k,d\) 紧性。与[第 66 轮](round-sixty-six-cauchy.md)不同，此处不假设星形截面的小分支数约束，所得限制为中心容量和通道，未证明所有星形内体都不可能。

## 2　把去心场写成倒半径整函数

写 \(s=kb,\ x=kr,\ t=s^2/(2x)\)，\(\tau=d\cdot\omega\)。本节 \(x\) 为标量。球的散射修正在去心空间有式
\[
 U_B^{\rm ext}(r\omega)-e^{ix\tau}
  =-\sum_{l\ge0}(2l+1)i^l
         \frac{j_l(s)}{h_l^{(1)}(s)} h_l^{(1)}(x)P_l(\tau) .
\]
其中 \(j_l,h_l^{(1)}\) 是球 Bessel 和球 Hankel 函数，\(P_l\) 为 Legendre 多项式。见[第 129 轮 §9](round-129-three.md)的去心延拓证明。使用有限式
\[
 h_l^{(1)}(x)=(-i)^{l+1}\frac{e^{ix}}x
              \sum_{m=0}^l\frac{i^m(l+m)!}{m!(l-m)!(2x)^m},
\]
有
\[
 \begin{split}
 U_B^{\rm ext}(r\omega)-e^{ix\tau}
            &=\frac{e^{ix}}x\,G_\tau(t),\qquad
               G_\tau(t)=\sum_{m=0}^{\infty}g_m(\tau)t^m/m!,\\
 g_m(\tau)&=\frac{i^{m+1}}{s^{2m}}\sum_{l\ge m}
                    A_l\frac{(l+m)!}{(l-m)!}P_l(\tau),\qquad
          A_l=(2l+1)j_l(s)/h_l^{(1)}(s).                             \tag{6}
 \end{split}
\]
关键在于 \(m\) 固定时所有 \(l>m\) 的贡献可以绝对估计，随后只看一个幂级数的边界奇性，无须在原级数中估算巨大项间的振荡抵消。

当 \(s\) 在正实紧区间内，令 \(D_l=(2l-1)!!\)，有
\[
             A_l=i\,s^{2l+1} D_l^{-2}\big(1+O((l+1)^{-1})\big).
\]
确实 \(j_l(s)\) 的首项为 \(s^l/(2l+1)!!\)，余项相对大小由常规 Bessel 级数的相邻项比 \(s^2/(2(p+1)(2l+2p+3))\) 控制。对 \(h_l^{(1)}(s)\) 将有限和除以末项，第 \(l-j\) 项变成
\[
      \frac{(-is)^j}{j!}
               \prod_{q=0}^{j-1}\frac{2(l-q)}{2l-q}.
\]
乘积与一的差至多 \(j(j-1)/(2l)\)（\(l\ge1\)），故归一和为 \(e^{-is}+O(1/l)\)。乘回得到
\(h_l^{(1)}(s)=-iD_l s^{-l-1}(1+O(1/l))\)。有限低阶由正实轴上分母非零单独吸收。

在 (6) 中，将 \(l=m+j\) 的绝对上界与 \(s(2m)!/D_m^2\) 比较。除统一常数外，因 \(|P_l(\tau)|\le1\)，所得比值至多
\[
        s^{2j}\prod_{q=1}^j
          \frac{2m+q}{q(2m+2q-1)^2}
          \ \le\ \frac1{j!}\left(\frac{s^2}{2m+1}\right)^j .
\]
因此 \(j\ge1\) 的和给相对这个尺度的 \(O(1/(m+1))\) 余量。又
\((2m)!/D_m^2=4^m(m!)^2/(2m)!=\sqrt{\pi m}(1+O(1/m))\)，故
\[
            g_m(\tau)=-s\sqrt{\pi m}\, i^m P_m(\tau)+O(m^{-1/2})
                        \qquad(m\ge1).                               \tag{7}
\]
这是加性误差，允许 \(P_m(\tau)=0\)。同一绝对界乘以 \(|t|^m/m!\) 后可和，已证明 (6) 换序及 \(G_\tau\) 的整性。

## 3　正半轴上的 Laplace 检验

固定 \(\tau\)，写 \(G=G_\tau\)。在 \(\Re z>1\) 中逐项积分得
\[
             L(z)=z\int_0^\infty e^{-zt}G(t)\,dt
                            =\sum_{m\ge0} g_m z^{-m}.                \tag{8}
\]
当正实 \(t\) 上有 \(|G(t)|\le C e^{a t}\)，\(a\ge0\)，左式在 \(\Re z>a\) 全纯，右式在 \(|z|>1\) 全纯，故在两域的连通交中仍相等。

**非轴向。** 令 \(u=\sqrt{1-\tau^2}>0,\ z_0=u+i\tau\)。若
\(\limsup_{t\to\infty}t^{-1}\log^+|G(t)|<u\)，可在 (8) 取 \(0<a<u\)。考察
\[
 L_{1/2}(z)=\sum_{m\ge1} \frac{g_m}{\sqrt m} z^{-m}
        =\frac1{\sqrt\pi}\int_0^\infty
                  (L(e^v z)-g_0)v^{-1/2}\,dv,\qquad |z|>1 .
\]
右端此时先用级数定义的 \(L\)，由 \(\int_0^\infty e^{-mv}v^{-1/2}\,dv=\sqrt{\pi/m}\) 得恒等式。沿 \(z=(1+\epsilon)z_0,\ \epsilon\downarrow0\)，该积分一致有界。确实 \(0<v<1\) 用 (8) 的积分在 \(\Re z>a\) 的紧集上有界，\(v\ge1\) 用级数估为 \(O(e^{-v})\)。

但由 (7) 和 Legendre 生成函数
\[
 L_{1/2}(z)=-s\sqrt\pi\left[
       (1-2i\tau/z-1/z^2)^{-1/2}-1\right]+O(1+|\log\epsilon|).
\]
余项用 \(\sum m^{-1}|z|^{-m}\) 即得。括号内的二次因子在 \(z_0\) 为单零，主项的模按 \(\epsilon^{-1/2}\) 发散，矛盾。因 \(t=kb^2/(2r)\)，由 (6) 得 (2)。这一步没有在指数增长方向上对有振荡的余项逐项取模。

**正背轴。** 此时 \(\tau=\pm1,\ z_0=i\tau,\ P_m(\tau)=\tau^m\)。有更具体的代数下界
\[
            \limsup_{r\downarrow0} r^{3/2}|U_B^{\rm ext}(r\omega)|
                           \ge b^2\sqrt{\pi k/2}.                    \tag{9}
\]
设 \(J=\limsup_{t\to\infty}|G(t)|/\sqrt t<\infty\)，否则已证。固定 \(\gamma>0\)，令 \(z=z_0(1+\gamma\epsilon)+\epsilon\)，故 \(|z|>1,\ \Re z=\epsilon\)。按 (8) 的积分表达，
\[
      \limsup_{\epsilon\downarrow0}\epsilon^{3/2}|L(z)|
                         \le J\Gamma(3/2) .
\]
按级数表达和 (7)，余项乘以 \(\epsilon^{3/2}\) 后趋零，主项给
\[
 \lim_{\epsilon\downarrow0}\epsilon^{3/2}L(z)
   =-s\sqrt\pi\int_0^\infty y^{1/2} e^{-(\gamma-i\tau)y}\,dy
   =-s\sqrt\pi\,\Gamma(3/2)(\gamma-i\tau)^{-3/2}.
\]
确实主项为 \(y=m\epsilon\) 处的 Riemann 和，模由固定的 \(C\sqrt y e^{-\gamma y/2}\) 控制。于是 \(J\ge s\sqrt\pi(1+\gamma^2)^{-3/4}\)，再令 \(\gamma\downarrow0\)，用 \(r^{3/2}/x=s/(\sqrt2 k^{3/2}\sqrt t)\) 得 (9)。至此证明 (1)。

## 4　有界场的中心通道

对候选 \(I\) 用非齐次平衡势 \(V_I\)，在 \(\bar I\) 为一，在外部解 \((-\Delta+1)V_I=0\) 并在无穷远衰减。定义 \(4\pi\mu_I=(-\Delta+1)V_I\)。测度非负，包含体积项。沿任意候选列取
\[
       k_j\to k,\quad d_j\to d,\quad \mu_{I_j}\rightharpoonup\mu,
       \qquad Y=\operatorname{supp}\mu .
\]
按[第 129 轮支撑稿 §§2、7](round-129-three.md)，这些势在 \(H^1\) 有界，且对有界球内的 Borel 集 \(E\)，
\[
                  \mu_{I_j}(E)\le C_R\sqrt{\operatorname{cap}(E)}.   \tag{10}
\]
在 \(Y\) 外势局部强 \(H^1\) 趋于 \(V\)，且 \(1-V>0\)。因而物理场的局部弱 \(H^1\) 极限在 \(Y\) 外解自由方程，将光滑测试乘以 \((1-V_{I_j})/(1-V)\) 即可传递。

设 \(M(I_j)\le M_0,\ e(I_j)\to0\)。由真实零迹截断能量估计及固定无源球面数据的 Green 表示，补零总场子列在局部弱 \(H^1\)、强 \(L^2\) 趋于 \(\widetilde U\)，远幅光滑收敛。极限远幅与球的实际远幅在正面积集上一致，由实解析性在全观测球一致。令 \(\mathcal E\) 为 \(\mathbb R^3\setminus Y\) 的无界分支，
\(\widehat Y=\mathbb R^3\setminus\mathcal E\)。Rellich 与连通开集去掉一点仍连通，给
\[
                \widetilde U=U_B^{\rm ext}
                          \quad\text{在 }\mathcal E\setminus\{0\}.
\]
此外 \(\|\widetilde U\|_{L^\infty(B_{R+1})}\le C(M_0,R,k_+)\)。补零总场模长均满足 \((\Delta+k_j^2)|U_{I_j}|\ge0\)，乘 \(e^{k_j x_4}\) 升维后用固定小球次平均即可，此处无移动壁常数。于是
\[
   \{x:0<|x|<b/2,\ |U_B^{\rm ext}(x)|>C(M_0,R,k_+)\}
                            \subset\widehat Y .                      \tag{11}
\]

**共同尺度。** 对紧参数集 \((k,d,\omega)\in[k_-,k_+]\times\mathbb S^2\times\mathbb S^2\)，由 (1) 和去心场的联合连续性，存在有限个半径 \(t_i\in(0,b/4)\) 和一个 \(\rho>0\)，\(10\rho<\min_i t_i\)，使每组参数至少有一个 \(i\) 满足
\[
                      B_{5\rho}(t_i\omega)\subset\widehat Y .        \tag{12}
\]
确实先在每组参数选择模值严格大于 (11) 中常数的点，再用有限个参数邻域覆盖并缩小空间半径。故每条从 \(\bar B_\rho\) 出发的射线都遇到 \(Y\)。它先有一点落在 \(\widehat Y\)，若这点不在 \(Y\)，从所在的有界补分支继续走向无穷远也必遇到 \(Y\)。这里没有把填充体误作原支撑。

若 (3) 对固定 \(h>0\) 失败，取坏列、起点和方向的收敛子列。极限射线与 \(Y\) 的交点有一个固定开球在最终各根管道内，且在该球有正的极限测度。弱收敛下的下界与 (10) 矛盾。这就得到 (3)。同样可直接将左侧换成 \(\mu_I\) 的管内质量。

## 5　一次离散压缩给中心区厚度

本节证明比 (4)–(5) 稍强的固定步长版。存在仅依赖固定数据的 \(\rho,\delta_*>0\)。对每个固定 \(h>0\) 可选 \(\epsilon_h,c_h>0\)，使在
\[
        e(I)<\epsilon_h,\qquad 0<\delta\le\delta_*,
        \qquad\operatorname{cap}(T_{\delta,P,a}\bar I\setminus\bar I)
                                    \le\epsilon_h\delta               \tag{13}
\]
时，有
\[
      \inf_{|x|\le\rho}
          \mu_I\big(B_{h+2\delta|Px-a|}(x)\big)\ge c_h,\qquad
      \inf_{|x|\le\rho}
          \mu_I\big(B_h((1-P)x+a)\big)\ge c_h .                      \tag{14}
\]
两个式子也可换为 Newton 容量。第二式是收缩固定子空间上的投影检验，不附加步长误差。秩一时要求整张二维圆盘，秩二时为整段直线，秩三时为星心一点。

**反列及中心的控制。** 先将 \(\delta_*\) 取在[第 129 轮主稿 §§1–3](round-129.md)允许的充分小范围。因为 \(A=1-\delta P\) 非扩张，
\[
        \delta\le1-|\det A|=1-(1-\delta)^{\operatorname{rank}P}
                                  \le3\delta ,
\]
且 \(k\) 在正紧带，上轮结论保证所有 (13) 的反列上 \(M(I_j)\le M_0\) 一致有界。具体取 \(x'=k x\)，变换在新坐标中共轭，容量乘 \(k\)，上轮包围球可预取覆盖全部 \(k B_{R+2}\)。选定这个 \(M_0\) 后固定 §4 的 \(\rho\)，以下允许进一步减小 \(\delta_*\)。

反列指 \(e(I_j)\to0\)、泄漏为 \(o(\delta_j)\)。其任一子列极限都满足 (12)。由此在整个反列的尾部 \(\operatorname{cap}(\bar I_j)\) 有正下界，否则 (10) 给空的 \(Y\)，违反 (12)。写 \(T_j=T_{\delta_j,P_j,a_j}\)。取 \(n=\lfloor1/\delta_j\rfloor\)，因
\[
  \operatorname{cap}(T_j^n\bar I_j\setminus\bar I_j)
       \le n\operatorname{cap}(T_j\bar I_j\setminus\bar I_j)
                 =o(1)
\]
且 \(T_j^n\) 的最小奇异值 \((1-\delta_j)^n\) 有统一正下界，存在某个点和它的第 \(n\) 个像都在 \(\bar I_j\)。由
\[
 T_j^n x=(1-P_j)x+a_j+(1-\delta_j)^n(P_jx-a_j)
\]
及 \(1-(1-\delta_j)^n\ge1-e^{-1/2}\)，得 \(|a_j|\le C_R'\)。此处容量不等式来自差集包含在初次差集各像之并，以及非扩张性。于是可设 \(P_j\to P,\ a_j\to a,\ \delta_j\to\delta\in[0,\delta_*]\)，且 \(P\) 仍为正秩正交投影。

**支撑和填充体。** 若 \(\delta>0\)，有 \(T Y\subset Y\)，其中 \(T=T_{\delta,P,a}\)。若 \(\delta=0\)，则对每个 \(0<q<1\) 有
\[
             \{(1-P)x+a+q(Px-a):x\in Y\}\subset Y .                  \tag{15}
\]
这里左侧指全体像点。取 \(n_j\delta_j\to-\log q\) 将前段的迭代用在 \(T_j^{n_j}\) 即得。具体地，若 \(S_j\to S\) 为上述相应的仿射变换，极限可逆，且
\(\operatorname{cap}(S_j\bar I_j\setminus\bar I_j)\to0\)，由逆映射的一致 Lipschitz 界和 (10)，未送回 \(\bar I_j\) 的原像部分在 \(\mu_{I_j}\) 下质量趋零。于是
\(\int(1-V_{I_j}\circ S_j)\,d\mu_{I_j}\to0\)，由[第 129 轮支撑稿 §2](round-129-three.md)得 \(S Y\subset Y\)。该步对每个固定 \(q\) 在同一极限上成立。

这些包含对 \(\widehat Y\) 同样成立，因可逆仿射映射保持有界和无界补分支，填充体关于原紧集单调。令 \(\pi(x)=(1-P)x+a\)。有 \(\pi\widehat Y\subset Y\)。确实 \(\pi Y\subset Y\) 由迭代取极限给出。若 \(x\in\widehat Y\setminus Y\)，从它沿 \(\operatorname{ran}P\) 内任一射线退出所在的有界分支时必遇到 \(Y\)，且投影未变。

**把高值点送回。** 断言 \(\bar B_\rho\subset\widehat Y\)。取 \(|x|\le\rho\)，先设 \(u=|Px-a|>0\)，沿 \(e=(Px-a)/u\) 用 (12)。当 \(\delta=0\)，可沿 (15) 的逆流从 \(x\) 到 \(x+t_i e\in\widehat Y\)，故 \(x\in\widehat Y\)。当 \(\delta>0\)，逆轨道为
\[
            T^{-n}x=x+\big((1-\delta)^{-n}-1\big)u e .
\]
取首次位移至少为 \(t_i\) 的那个 \(n\)，超出量至多 \(\delta(u+t_i)/(1-\delta)\)。由 \(u\le R+C_R'\)，可预先选 \(\delta_*\) 使超出量小于 \(\rho\)。于是该像仍在 \(B_{5\rho}(t_i e)\)，故 \(x\in\widehat Y\)。若 \(u=0\)，取任一 \(e\in\operatorname{ran}P\) 的单位向量，\(x+t_i e\in\widehat Y\) 的投影即为 \(x\)。

## 6　从填充体返回实体的支撑

由上段已知 \(\pi\bar B_\rho\subset Y\)。对每个 \(|x|\le\rho\) 另有
\[
                      \operatorname{dist}(x,Y)\le\delta|Px-a|.     \tag{16}
\]
当 \(\delta=0\)，对 \(x\notin Y\) 且 \(Px\ne a\)，整个向外的逆流均在 \(Y\) 外且通往无穷远，不可能有 \(x\in\widehat Y\)。在固定子空间上已知结论。当 \(\delta>0\)，若 (16) 不成立，可取
\(\delta|Px-a|<r<\operatorname{dist}(x,Y)\)。球 \(B_r(x)\) 含 \(Tx\)，故与 \(T^{-1}B_r(x)\) 相交。所有 \(T^{-n}B_r(x)\) 都在 \(Y\) 外，相邻两项相交，并集连通无界，即使 \(Px=a\) 亦因正秩而无界。这再次违反 \(x\in\widehat Y\)。

若 (14) 失败，可在反列上另取见证点 \(x_j\to x\)。由 (16) 或 \(\pi x\in Y\)，有一固定小开球包含支撑点且落在最终全部待测球内，违反测度弱收敛下的正下界。由 (10) 转为容量即可。为得 (4)–(5)，对 \(h/2\) 用 (14)，再使 \(\epsilon_h\) 小到 \(2\epsilon_h(\rho+C_R')<h/2\)。\(|a|\) 的统一上界对足够小的容差有效，否则可再取反列违反上述中心控制。对于真的弱星形或每条法纤维都在投影下向内封闭的实体，可任取小步长，泄漏为零。

## 7　射线可弯为正则实解析曲线

式 (1)、(2)、(9) 中的 \(r\omega\) 可换为任意正则实解析曲线从球心出发的点，\(r\) 为实际球心距，\(\omega\) 取初始单位切向。因此 (3) 也可换成任一固定的这类曲线从球心通到外球以外的 \(h\) 管。只有起始短段需解析，后段连续即可，常数可依赖曲线。此处的曲线检验不需要预先指定中心区半径。

沿曲线用球心距 \(r\) 作参数，方向 \(\omega(r)\) 在零有解析延拓，因为原参数的有号半径导数非零。置
\[
 z=1/t,\quad r=kb^2 z/2,\quad \tau(z)=d\cdot\omega(r),\quad
 \alpha(z)=\sqrt{1-\tau(z)^2},\qquad
 Q(z,\phi)=\tau(z)+i\alpha(z)\cos\phi .
\]
取与小正 \(z\) 一致的平方根解析芽，因根号内在零附近实轴非负，零点为偶阶或恒零。记 \(Q_0=Q(0,\phi),\ Q_1=\partial_z Q(0,\phi)\)。由 Legendre 生成函数
\[
                  P_l(\tau(z))=\frac1\pi\int_0^\pi Q(z,\phi)^l\,d\phi .
\]
式 (6) 的 \(G_{\tau(1/t)}(t)\) 在大圆外全纯，负次 Laurent 尾部为 \(O(1/t)\)。非负次部分为 \(\sum_{m\ge0}\widetilde g_m t^m/m!\)，有
\[
 \widetilde g_m=
 -s\sqrt{\pi m}\,\frac1\pi\int_0^\pi
                   (iQ_0)^m e^{iQ_1}\,d\phi+O(m^{-1/2}).               \tag{17}
\]
不能直接在 (7) 的振荡级数里将角度变化当成 \(O(1/t)\) 误差。

在固定小 \(z\) 圆盘中 \(|Q|\) 一致有界，由 §2 的阶乘界，(6) 在有界 \(t\) 集上对独立的 \(z\) 正规收敛。故可在大 \(t\) 圆上逐项取 Laurent 系数，
\[
        \widetilde g_m=\sum_{j\ge0}\frac{m!}{(m+j)!}
                          [z^j]g_{m+j}(\tau(z)).
\]
记 \(n=m+j\)，在 \(|z|=L/n\) 取 Cauchy 估计，\(L>2\mathrm e\) 固定，\(m\) 充分大。在此圆上因 \(|Q_0|\le1\)，有
\(|Q|^{n+p}\le C_L e^{C_Lp/n}\)。故按 §2 的比值界，(6) 中 \(l=n+p,\ p\ge1\) 的和及 \(l=n\) 的主系数近似误差至多 \(C_L/\sqrt n\)。取系数时用
\[
           \frac{m!}{n!}(n/L)^j\le(\mathrm e/L)^j ,
\]
因最后 \(j\) 个整数的几何平均至少为 \(1,\ldots,n\) 的几何平均。这些误差在 \(j\) 求和后为 \(O(1/\sqrt m)\)。

主项中将 \(Q^n\) 换成 \((Q_0+zQ_1)^n\)，同一圆上误差 \(O_L(1/n)\)，乘 \(\sqrt n\) 后仍适用刚才的估计。此时 \(j\) 次系数为 \(\binom nj Q_0^m Q_1^j\)。乘 \(m!/n!\) 及 \(i^n\) 后得到 \((iQ_0)^m(iQ_1)^j/j!\)。余下 \(\sqrt{m+j}\) 换成 \(\sqrt m\)，差至多 \(j/\sqrt m\)，求和即得 (17)。

对非负次整函数用 §3 的 (8)，负次尾部不影响正实轴增长检验。若 \(u=\alpha(0)>0\)，取 \(z_0=u+i\tau(0)\)，在 Laplace 变量 \(\xi=(1+\epsilon)z_0\) 处，半阶积分的主项除常数和有界项外为
\[
                    \int_0^\pi \frac{e^{iQ_1}}{1-iQ_0/\xi}\,d\phi .
\]
将分子换成它在 \(\phi=\pi\) 的非零值仅付 \(O(1)\)，因差为 \(O(1+\cos\phi)\)，而 \(\Re(\xi-iQ_0)=u(\epsilon+1+\cos\phi)\)。换后仍是射线检验中的平方根奇性。若 \(u=0\)，则 \(\tau'(0)=0,\ Q_0=\pm1\)，(17) 比原来主项多出因子
\(\pi^{-1}\int_0^\pi e^{-\alpha'(0)\cos\phi}d\phi\ge1\)。故两个结论都保留。对曲线管，在起始短段中选 (11) 的严格高值点，再沿曲线通到外球，照 §4 即得。

## 8　允许旋转和剪切的仿射步，球心有非零漂移

给定 \(L<\infty,\ \beta>0\)。考虑 \(T x=A x+b_T\)，满足
\[
 \|A\|_{\rm op}\le1,\quad
  0<\delta=1-|\det A|,\quad
  \|A-1\|\le L\delta,\quad |b_T|\ge\beta\delta .
                                                                         \tag{18}
\]
最后一项只限球心处的位移。存在 \(\rho>0\)，对每个 \(h>0\) 可取 \(\epsilon_h,c_h>0\)，使满足 (18) 及 (4) 的候选仍满足 (5)。本节 \(\rho\) 可另依赖 \(L,\beta\)。

沿反列 \(T_j,\ \delta_j\to0\)，§5 的场界和容量正下界仍成立。还有 \(|b_{T_j}|\le C_{R,L}\delta_j\)。取小固定 \(\gamma>0\)，令 \(n_j=\lfloor\gamma/\delta_j\rfloor\)。与 §5 同样有一点和第 \(n_j\) 次像都在 \(\bar I_j\)，因 \(s_{\min}(A_j)\ge1-\delta_j\)。又
\[
  \left\|n_j^{-1}\sum_{l=0}^{n_j-1} A_j^l-1\right\|
                          \le n_j L\delta_j <1/2
\]
可由 \(\gamma\) 的选取保证。展开平移和即得所需界。取子列
\[
       (1-A_j)/\delta_j\to M,\qquad
          b_{T_j}/\delta_j\to b_0,\qquad
          \operatorname{tr}M=1,\quad |b_0|\ge\beta .
\]
行列式在恒等附近展开给出迹。对每个固定 \(s\ge0\)，取 \(n_j=\lfloor s/\delta_j\rfloor\)，有 \(T_j^{n_j}\to\Phi_s\)，其中 \(\Phi_s\) 是仿射场 \(X(x)=b_0-Mx\) 的流。可将平移并入齐次矩阵坐标应用指数极限。迭代损失为 \(o(1)\)，§5 的支撑传递给
\[
                         \Phi_s Y\subset Y\qquad(s\ge0) .
\]
于是 \(Y=\widehat Y\)。确实若有有界补分支 \(C\)，则 \(\Phi_{-s}C\subset C\)，因为每点的逆轨道全程在补集。但体积乘以 \(e^s\)，矛盾。

轨道 \(s\mapsto\Phi_{-s}(0)\) 在零处有非零速度且实解析，§7 保证某个正的小时刻落在 (11) 左侧的严格高值区。该轨道点的一个开球属于 \(Y\)，再送回正向，即 \(0\in\operatorname{int}Y\)。这还给出共同半径。上述可能的 \(M,b_0,k,d\) 在固定紧集内，漂移下界和迹等式在其上保留。每组参数在某一固定小时刻及球心附近的起点都给严格高值，由连续性对邻近参数仍成立。有限覆盖后取最小半径，即 \(\bar B_\rho\subset Y\)。由 (10) 和中心点的紧性得 (5)。

## 9　范围与剩余条件

* 若极限流固定球心，§8 的曲线论证可能失效。§5 的正交投影压缩无需漂移下界。若没有任何近包含但总场有统一界，(3) 仍适用，不能把 \(\widehat Y\) 直接改成 \(Y\)。
* 对未给出奇点逐方向信息、只知有零容量奇集延拓的目标，本稿没有声称中心球结论。径向及曲线检验所用的系数来自单束真实球场。
* 固定 \(h\) 的正容量不排除每个微小区域都布有细针的近例，也不意味着实体在中心区填满体积。没有得到一般球邻域全部星形候选的唯一性。本稿为书面推导，未作数值或 Lean PDE 核验。


