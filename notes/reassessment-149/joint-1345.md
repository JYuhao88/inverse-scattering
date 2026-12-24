# 第 1345 轮　共同外域与两份差室的指数权，单频排除及真实压力的分区代价

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [32 拼接](../audit-20261212/round-thirty-two-drift.md) · [33 退化仿射](../audit-20261212/round-thirty-three-escape.md) · [168 支撑差](support-168.md) · [1007 补零](common-1007.md) · [1343 单件](weights-1343.md)

## 一　要检验的对象

取任意两个原题光滑相异真件 \(D_1,D_2\)，固定 \(k>0,d\in S^2\)，设相同入射 \(P=e^{ikd\cdot x}\) 给出相同完整复远幅 A。以下推导只用一次实验。不需要壁面积先验、谱隙、全域非俘获、给定压力或对同测对作微扰。由[可达接触](front-1069.md)只需考虑严格嵌套和公开横交。置
\[
 G=(X_1\cap X_2)_\infty,\quad X_i=\mathbb R^3\setminus\bar D_i,\quad
 H=\mathbb R^3\setminus G,\qquad Q_i=X_i\setminus\bar G,\quad Q_0=G .
\]
在 \(Q_i,\ i=1,2\) 上取本件总场 \(U_i\)，在 G 上取共同场 \(U_0\)。记
\[
 T_i=\partial D_i\cap\operatorname{int}H,\quad
 E_i=(\partial D_i\cap\partial G)\setminus\partial D_{3-i},\quad
 q_i=\partial_{\nu_i}U_i,\quad T=\overline{T_1\cup T_2},\qquad
 M=\sum_i\int_{T_i}|q_i|.
\]
\(\nu_i\) 从实体指向流体。无标签求和 i 只取 1、2，空块略去。差室的外法向在 \(T_i\) 上为 \(-\nu_i\)，在 \(E_{3-i}\) 上为 \(\nu_{3-i}\)，后者的外法导恰是对方的 \(q_{3-i}\)。G 的外法向与其相反。各室均零迹。三者分别分部积分，公开交圈挖管后删去，管壁面积趋零，真解一阶导有界。隐藏口袋在两差室各出现一次，不将两场认作相同。可参看 [1032 §一](moment-1032.md)。

由 [168 式 (1)](support-168.md)，任取 \(e\perp d,\ |e|=1\)，记
\[
 h_H=\max_H e\cdot x,\quad g=h_H-\max_T e\cdot y>0,\quad
 u_y=h_H-e\cdot y,\quad D_y=\max_{z\in T}|z-y|,\quad
 \gamma_e(y)=\frac{g}{8\sqrt2}\left(\frac{u_y}{u_y+D_y}\right)^2 .
\]
则有两个尺度不同的下界
\[
 m_e=2\sqrt2\pi g\ \le\ \sum_i\int_{T_i}e^{-k\gamma_e}|q_i|,\qquad
 M\ge m_e e^{k\min_T\gamma_e}.                                       \tag{1}
\]
若 T 空，由隐藏层表示已经矛盾。将 \(U_i\) 向本件实体内补零，将 \(U_0\) 向 G 外补零。在同测假设下，\(U_1+U_2-U_0\) 满足 \((\Delta+k^2)(U_1+U_2-U_0)=\sum_i q_i\,dS|_{T_i}\)。故
\[
 U_0=P-\sum_i\int_{T_i}\Phi_k(x,y)q_i(y)\,dS_y\quad(x\in G),\qquad
 A(\omega)=-\frac1{4\pi}\sum_i\int_{T_i}e^{-ik\omega\cdot y}q_i(y)\,dS_y ,
                                                                         \tag{2}
\]
其中 \(\Phi_k=e^{ik|x-y|}/(4\pi|x-y|)\)。下文把 (1) 与只用候选几何的**上界**比较。

## 二　可直接代入的三组权

取 \(H\subset B_R,\ R<s<t\)。实光滑径向截断 \(\chi=1\) 于 \(r\le s\) 附近，\(\chi=0\) 于 \(r\ge t\) 附近。取 \(b\) 支于 \(s<r<t\) 的光滑截断，\(0\le b\le1\)，在 \(\operatorname{supp}\nabla\chi\) 邻域恒一。记
\[
 C_\chi=\|\Delta\chi\|_\infty+
        2\|\nabla\chi\|_\infty\sqrt{k^2+\|\nabla b\|_\infty^2}.
\]
分别在三个区域 \(Q_j\cap B_t,\ j=0,1,2\) 的闭包附近选非空有限组实 \(C^4\) 函数 \(\phi\in\mathcal F_j\)，每项另配非负实常数 h。要求 \(4D^2\phi+hI_3\succeq0\)，定义
\[
 c(\phi,h)=4D^2\phi(\nabla\phi,\nabla\phi)-\Delta^2\phi
                -h(k^2+|\nabla\phi|^2)-h^2/4,\qquad
 C_j=\sum_{\mathcal F_j} e^{2\phi}c(\phi,h),\quad
 B_j=\sum_{\mathcal F_j}e^{2\phi}\nabla\phi .
\]
下标 j 只标区域。条件为
\[
\begin{array}{ll}
 C_0\ge0,\quad C_i>0 &\text{在各自区域},\\
 B_i\cdot\nu_i\ge0 & (T_i),\\
 (B_0-B_{3-i})\cdot\nu_i\ge0 & (E_i).
\end{array}                                                            \tag{3}
\]
因此既可在全部区域用同组权而只查隐藏壁，也可让公开壁两侧权完全不同。第一种用法对有隐藏口袋者往往不可行。第二种中一张隐藏片只受本侧的权约束。

在各差室选 \(C^2\) 非负函数 \(\eta_i\)，光滑至闭包。记 \(\mathscr L=\Delta+k^2\)，
\[
 D_\eta=C_\chi\left(\sup_{s<r<t}\sum_{\mathcal F_0}e^{2\phi}\right)^{1/2}
       \left(\sum_i\int_{Q_i}\frac{[(\mathscr L\eta_i)_+]^2}{C_i}\right)^{1/2},
 \qquad D_{\rm flat}=D_{\eta\equiv1}.
\]
只使用有限的这些数值。

## 三　权给出的上界

取 \(w_0=\chi U_0,\ w_i=U_i\)。用 [1343 式 (7)](weights-1343.md)，此处把大参数放入 \(\phi\)，即取该式 \(\tau=1\)。对单项记
\[
 v=e^\phi w_j,\qquad L_+v=\Delta v+(k^2+|\nabla\phi|^2)v,\qquad
 L_-v=-2\nabla\phi\cdot\nabla v-\Delta\phi\,v .
\]
两者之和为 \(e^\phi\mathscr Lw_j\)。共轭式展开的梯度项下界
\[
 4\int D^2\phi(\nabla v,\nabla\bar v)
 \ge -h\|\nabla v\|^2
 =h\Re\langle L_+v,v\rangle-h\int(k^2+|\nabla\phi|^2)|v|^2
\]
与 \(\|L_+v\|^2\) 配方，至多再损 \(h^2\|v\|^2/4\)。由此
\[
 \int e^{2\phi}|\mathscr Lw_j|^2\ge
 \int e^{2\phi}c(\phi,h)|w_j|^2
 -2\int_{\partial Q_j} e^{2\phi}\partial_{n_{Q_j}}\phi
                               |\partial_{n_{Q_j}} w_j|^2 .
\]
截断外部球面无项。求和后 \(T_i\) 上边界系数为 \(2B_i\cdot\nu_i\)，\(E_i\) 上为 \(2(B_0-B_{3-i})\cdot\nu_i\)。配对只在同一个物理压力上进行。由 (3) 得
\[
        \sum_i\int_{Q_i} C_i |U_i|^2 \le
       \left(\sup_{s<r<t}\sum_{\mathcal F_0} e^{2\phi}\right)
                         C_\chi^2\|U_0\|_{L^2(s<r<t)}^2 .
\]
这里 \(\|\nabla(b U_0)\|^2=k^2\|b U_0\|^2+\|U_0\nabla b\|^2\)，使截断梯度常数可直接核算。

在每个 \(Q_i\) 中把 \(|U_i|\) 补零，用 Kato 式，给出
\[
 \sum_i\left(\int_{T_i}\eta_i|q_i|+\int_{E_{3-i}}\eta_i |q_{3-i}|\right)
       \le\sum_i\int_{Q_i}(\mathscr L\eta_i)_+|U_i|
       \le D_\eta\,\|U_0\|_{L^2(s<r<t)}.                              \tag{4}
\]
第一步也可在室内用 \((|U_i|^2+\delta^2)^{1/2}-\delta\) 取极限并在零迹面由内侧读斜率，详见 [1007](common-1007.md)。两个非负边项全保留。特别是 (4) 不要求 (3) 的壁面符号有统一正下界。

## 四　把远环的 U 消掉

任取非负整数 L 及 \(\rho>1\)，使
\(\alpha^2=1+(R/s)^2-2\rho R/s>0\)，\(\alpha>0\)。记
\[
 \begin{split}
 G_L(x)&=x^2|h_L^{(1)}(x)|^2,\qquad
 J_L=\frac{e^{k\rho R/\alpha}}{\sqrt{4\pi}\alpha(\rho-1)\rho^L},\\
 p&=\sqrt{4\pi(t^3-s^3)/3},\qquad
 Z(m)=p+\sqrt{t-s}\left[\sqrt{G_L(ks)}\min\left\{
       \sqrt{m/k},\ \frac{2\sqrt\pi(L+1)}k+
       \sqrt{\frac{(L+2)(kR)^{L+1}m}{k(L+1)!}}\right\}+J_Lm\right].
 \end{split}
\]
则
\[
                    \|U_0\|_{L^2(s<r<t)}\le Z(M).                    \tag{5}
\]
证明。对 \(r\in[s,t]\)，角阶不超过 L 的散射部分二范数（物理球面）至多 \(\sqrt{G_L(ks)}\|A\|_2\)。由 [1343 §二](weights-1343.md) 的正系数递推，\(G_\ell\) 随自变量非增、随角阶非减。对较高阶，在 (2) 的核中取 \(z=\omega\cdot\hat y\) 为复变量。当 \(|z|\le\rho\)，
\[
    w=(r^2+|y|^2-2r|y|z)^{1/2},\qquad
             \Re w\ge \alpha r,\quad |\Im w|\le \rho R/\alpha .
\]
Taylor 截到 L 次，实区余项至多 \(e^{k\rho R/\alpha}/(4\pi\alpha r(\rho-1)\rho^L)\)。低次多项式的高阶投影为零，故高阶物理球面二范数至多 \(J_L M\)。球心源直接用常数项。

由光学定理 \(k\|A\|_2^2=4\pi\Im A(d)\)，(2) 先给 \(\sqrt{M/k}\)。另在远幅核沿实相位作 Taylor 截断，A 与一份 L 次多项式的逐点误差至多
\(E=M(kR)^{L+1}/(4\pi(L+1)!)\)。球谐加法公式给该多项式逐点上界
\((L+1)(\|A\|_2+\sqrt{4\pi}E)/\sqrt{4\pi}\)。
故
\[
 k\|A\|_2^2\le 2\sqrt\pi(L+1)\|A\|_2+4\pi(L+2)E .
\]
用二次式得第二界。最后按半径积分并加上入射，得 (5)。

**单频几何检验。** 若 \(D_{\rm flat}\sqrt{t-s}\,J_L<1\)，记 \(m_*\) 是 \(m=D_{\rm flat} Z(m)\) 的非负解。它唯一，因为 \(Z(m)/m\) 在正半轴严格下降，若系数为零就取 \(m_*=0\)。由 (4)(5) 有 \(M\le m_*\)。所以同测必有
\[
 \boxed{\qquad
   m_e e^{k\min_T\gamma_e}\le m_*,
   \qquad m_e\le D_\eta Z(m_*)\quad
          \text{若 }\eta_i|_{T_i}\ge e^{-k\gamma_e}.
 \qquad}                                                             \tag{6}
\]
这是对给定 \(k,d\) 的条件，允许单独选择测试方向、三组权以及两份 \(\eta_i\)。无需先算三件外问题或假定口袋同支。若只取第一项，用 \(m_e e^{k\min_T\gamma_e}=m_0\) 时也可直接检查 \(m_0\le D_{\rm flat} Z(m_0)\)，不必先假设线性系数小。对任意固定 s 充分大时，L 可为固定 k 取到所需大小，但盲目增大 L 会使 \(G_L(ks)\) 增大。

## 五　允许正指数损失，且只查有问题的边界

先给一条可以定量使用的结论。固定相异对，记
\[
  g_*=\min_{|e|=1} \left(\max_H e\cdot x-\max_T e\cdot x\right)>0,
 \quad \gamma_*=\frac{g_*^3}{8\sqrt2(g_*+\operatorname{diam}T)^2}.
\]
若为每个充分大的 k 有 (3) 的权，使
\[
 \limsup_{k\to\infty} k^{-1}\log D_{\rm flat}<\gamma_* ,                \tag{7}
\]
其中固定 \(R\ge1,\ s=100R,\ t=200R\) 及截断，则全部实方向合起来只有有限多个可能匹配的正波数。若同一组几何有统一的正间隔、直径上界，且 (7) 的严格余量和起始 k 一致，就有统一高频排除。也可只在指定方向上用 \(\min_T\gamma_e\)。

取 \(\rho=3/2,\ L=\lfloor 12Rk\rfloor\)。由 [1343 §二](weights-1343.md) 得 \(G_L(ks)\le2\)。从 \(\alpha>0.98\) 及 \(n!\ge(n/e)^n\) 得 \(J_L\le C e^{-2Rk}\)，
\((kR)^{L+1}/(L+1)!\le e^{-12Rk}\)（k 充分大）。于是
\[
                   Z(m)\le C(1+e^{-5Rk}\sqrt m+e^{-2Rk}m).
\]
由 (1) 有 \(M\ge2\sqrt2\pi g_* e^{k\gamma_*}\)，且 \(\gamma_*\le 2R/(8\sqrt2)<R\)。代入 \(1\le D_{\rm flat} Z(M)/M\) 即矛盾。低频到固定上限，任取一个非空固定差室，\(k^2\) 必属其离散 Dirichlet 谱，得有限性。此处使用 (5) 的第二个光学上界很重要，只用 \(\sqrt{M/k}\) 要求损失小于半份指数。

### 两套可独立检查的参考几何条件

令两参考壁严格嵌套，或相交且所有交点横截。只需参考体满足下述任一条件，全部充分小的整壁 \(C^1\) 法图扰动就有统一的高频排除。两件可独立改动，无须实际保留法向符号。每一“族”是 [1343 §一](weights-1343.md) 的紧仿射族，所有斜率非零。在给定点，达到最大值的项称为活跃项。

* **共用一族。** 在每一 \(\bar T_i\) 上，所有活跃项与对应外法向的点积均非负。不查公开面内部。若只遇一张壁的隐藏层，则可改用至少一个活跃项非负。
* **分开三族。** 在各 \(\bar T_i\) 上各自有一族，每点至少一个活跃项与本壁外法向点积非负。第三族在所有 \(\bar E_i\) 上的每一个活跃项与该点对应外法向点积均非负。不要求三族使用相同的方向或中心。

在接缝点，指定在哪一张闭片上就对该片的法向查验。条件可按空区域简化。分开检验允许同一隐藏口袋的两份场使用不同的权。这里没有用一份全局解穿过口袋。

**证明。** 横截使各闭片在扰动下保持标签并收敛。一个直接论证是沿高度图线性变形，在交线附近求解两道面速度的法向约束，两法向一致独立，得环境速度。离开交线只须满足一面约束，分割单位插值保持法向速度。场可截断到固定球，模由图高常数倍控制。对每个光滑扰动积分这个随时间变的光滑场，就得把两参考体同时带到两真件的同胚，最大位移趋零，因此保留 G、各 \(Q_i\) 和全部标签。无须速度高阶界一致。严格嵌套用不交管即可。因此 \(g_*\) 也有统一正下界。

对只要求全部活跃项有利的一张或两张参考壁，先造一个实光滑函数 \(\psi\)，两壁上均有 \(\partial_\nu\psi\ge c>0\)。取两张有号距离分别经单调光滑函数截断后相加，截断在窄管之外为常数，导数在零附近为一、其余在零与一之间。双管交叠处两法向点积一致大于 \(-1\)，故可行。对仅一张壁可直接用截断有号距离。取
\[
   \phi=k\kappa(e^\ell+\delta\psi),\qquad 0<\kappa\le1.
\]
先定 \(\kappa\)，再定足够小的 \(\delta\le c_1\kappa^2\)。紧性使在参考闭片上接近活跃的项在修正后法导一致大于 \(c\delta/2\)（指除去 \(k\kappa\) 后）。取足够细的固定有限网，最大项保有此符号，所有坏项与最大权的差至少为 \(k\kappa\) 乘固定正数。收缩真件邻域后仍成立。故该族的 B 在所需壁上的法向分量至少为
\(c' k\kappa\delta\exp(2\max\phi)\)。对只要求某活跃项有利的单壁，改用
\(\phi=k\kappa[\exp(\ell+\eta\,a\cdot\nabla\psi)+\delta\psi]\)，\(a=\nabla\ell\)，按 [1343 §三](weights-1343.md) 先调 \(\eta\) 再取网，同样成立。只需在指定闭片取网。

各项取 \(h=C k\kappa\delta\)，由 [1343 (5)](weights-1343.md) 的统一导数界使 \(4D^2\phi+hI_3\succeq0\)。由 \(D^2(e^\ell)(\nabla e^\ell,\nabla e^\ell)>0\) 一致有余量，调小 \(c_1\) 再取 k 充分大，有 \(c(\phi,h)\ge c_2(k\kappa)^3\)。给某一整族加同一常数不改这条界。共用一族时公开面项严格相消。分开三族时，给 G 族加 \(C_0 k\kappa\)，使 G 族每个权比两差室所有权都至少高 \(k\kappa\)，故 (3) 的第二道法向式也成立。原函数值一致有界，\(C_0\) 可独立于 \(\kappa\) 选取。于是
\[
       D_{\rm flat}\le C_\kappa(1+k)^3 e^{C_3 k\kappa},
\]
\(C_3\) 独立于 \(\kappa\)。先使 \(C_3\kappa\) 小于 \(\gamma_*\) 的统一正下界，再依上述次序定参数，即得 (7)。本论证只用 [168](support-168.md) 的固定对约束和多权计算，不依赖 1029 的反射渐近。

## 六　与退化仿射场及单件检验的区别

[32](../audit-20261212/round-thirty-two-drift.md) 已使用公开面的两份法导抵消，[33](../audit-20261212/round-thirty-three-escape.md) 已允许三块分别使用退化仿射向量场。这里以不同标量权的指数和作法向比较，允许支撑方向随壁点改变，也允许 (7) 中的正指数损失。未断言覆盖全部仿射加转动乘子。若共用一族条件在所有活跃方向上严格有效，甚至可固定 \(\phi\) 不随 k 变，直接用 \(e^\ell\) 的有限组正倍数，\(h=0\)，则 \(c>0\) 对足够大正倍数成立。非严格号的邻域结论需要处理负 Hessian。

若有口袋，只在其边界查共用全局凸 G 的条件一般会失败。在一个边界光滑且完全由某一标签承担的封闭流体中，最大点要求每个活跃梯度指向材料，符号恰反。相交的两片也可能形成这种障碍。分开三族的判据只要求各自的隐藏片和共同的公开片分别可控。不应由此断言任意口袋都能通过。

固定实验可先检验 (6)，无需假定有高频同测列。即便 (7) 成立，有限个孤立正波数仍要逐个处理。没有证明任一相异同测假设均有满足这些条件且能推翻 (6) 的权。

## 七　两个公开盲腔不影响统一高频界

初始取 \(B_2(\pm e_1)\)。只在两球各自的远端改造。第一个取轴坐标 \(s=x_1-2.4,\ y=(x_2,x_3)\)，第二个取 \(s=-x_1-2.4\) 和相同 y。以下取 \(r=0.2,\ a=r/20\)。挖去轴坐标原点的开球 \(B_r\)，但保留其中 \(s\ge0,\ |y|\le 2a\) 的材料，再把 \(s\ge0,\ |y|<a\) 从外部向内挖穿，形成一根伸入内腔的短套管。沿子午轮廓把各接圈在任意小的互不相交邻域内光滑磨圆。具体可在角点以两弧局部都成图的方向作纵轴，用小正则化最大值或最小值接两图，使离开角点后精确等于原弧。轴附近没有接圈，旋转后是真光滑体。子午材料连通且所挖腔经管接外界，实体与流体均连通。所有改动都远离另一件，且管的外口直通无穷远。两壁仍只在原交圈横截。

各自的盲腔在 \(s=r/3\) 截取管内横盘。其盲端侧流体含 \(s=r/3\pm r/8,\ |y|=r/2\) 的两个整圆，故整个闭截盘严格在该流体凸包内部。由 [1343 §五](weights-1343.md)，各单件均不可能通过全局凸函数检验。

另一方面隐藏面完全未改动，仍是两个原球帽。取共用两项 \(\ell=\pm x_3\)，在帽上 \(x_3=0\) 时两项法导均零，其他点的活跃法导严格正。第五节遂给两件独立整壁 \(C^1\) 邻域的统一高频排除，不要求两个盲腔的真实响应有独立先验上界。此例旨在区分单件和共同条件，未声称原来两只球帽配对本身不能由更早的条件排除，也未声称在球腔实际产生了指数增长。

**复核。** 第一至四节的符号、截断与常数，第五节的指数及邻域量词均已分开作独立内部复核。第七节的构造由复核者提出，已按横截盘及原球帽位置复算。为纸笔结论，未形式化。
