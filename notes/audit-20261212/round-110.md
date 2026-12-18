# 第 110 轮　相对负半圈、双法线和真实散射峰

[相对角流量](round-109.md) · [半圈投影](round-109-half.md) · [三叶反模型](round-110-model.md) · [双壁有向源](round-110-trace.md) · [高频支撑线](round-thirty-one-ray.md)

## 1　半圈质量消失迫使场沿一个方向振荡

设 \(\Omega\subset\mathbb R^3\) 为任意有界开集，\(-\Delta u=k^2u,\ u\in H^1_0(\Omega;\mathbb C),\ \int |u|^2=1\)，允许实本征函数及任意重数。令
\[
 a+ib=e^{-i\beta-ikd\cdot x}u=R e^{i\phi},\qquad
 E=\{a<0\},\quad W=\int_E R^2,\quad
 p=k^{-1}\Im(\nabla u/u),\qquad T=\int R^2|p|^2 .
\]
\(d\) 是任意实单位向量，\(\beta\) 是任意实数。零集上加权相位量记零。每个原始相位分布都在闭半圈端点无质量。若 \(a\) 在一个有非零场的连通分支恒零，\(\Delta b=-2k\partial_d a\) 与零迹即给出矛盾，否则用内域解析性。

**断言。** 沿任意序列，允许域、方向和频率一起变，
\[
 W\to0\quad\Longrightarrow\quad T\to0,\qquad
    k^{-2}\int|\nabla_\perp u|^2\to0,\qquad
    \phi_*(R^2 dx)\ \rightharpoonup\
       \tfrac2\pi 1_{\{|\phi|<\pi/2\}}\cos^2\phi\,d\phi .              \tag{1}
\]
\(\nabla_\perp\) 是垂直于该项 \(d\) 的梯度。这里的小量是负半圈的场能比例，不要求其体积按波长缩小。

**证明。** 如[第 109 轮投影稿 §2](round-109-half.md)，\(\|\nabla a\|_2=\|\nabla b\|_2=k\)。用负部测试有
\(k^{-2}\int_E|\nabla a|^2\le 2\sqrt W\)。
在负半圈取从 \(\pi/2\) 起长 \(h<1\) 的弧 \(J\)。由
\(R(p-d)=k^{-1}(\cos\phi\,\nabla b-\sin\phi\,\nabla a)\)，
以及[角流量公式 (5)](round-109.md)，有
\[
 B=\int_{\phi\in J}R^2|p-d|^2\le 2h^2+4\sqrt W,\qquad
 \frac{hT}{2\pi}=\int_{\phi\in J}R^2 p\cdot(p-d)
                         \le B+\sqrt{WB}.
\]
先取序列上极限再令 \(h\downarrow0\)，即得第一项。此步也给 \(T=O(W^{1/4})\)。

记 \(\mu\) 为沿一子列的相位概率弱极限，支撑在闭正半圈。该子列上再取
\(k^{-1}\|\partial_d R\|_2\to L\le1\)。任意圆上光滑实函数 \(g\) 都有
\[
 \int R^2g'(\phi)(1-p\cdot d)=
             \frac2k\int R g(\phi)\partial_d R,\qquad
 \left|\int g'\,d\mu\right|\le 2L\left(\int g^2\,d\mu\right)^{1/2}.     \tag{2}
\]
第一式来自对零延拓的 \(R^2g(\phi)\) 沿 \(d\) 分部，该积为 \(R\) 与 \(Rg(\phi)\) 两个 \(H^1_0\) 函数之积，第二式用 \(T\to0\)。在闭正半圈取 \(g=\tan(\lambda\phi),\ 0<\lambda<1\)，在外光滑周期延拓。若 \(Y^2=\int g^2 d\mu\)，则
\(\lambda(1+Y^2)\le2LY\)。于是 \(L=1\)，由
\(\|\partial_d R\|\le\|\partial_d u\|\le k\)
可得横向结论。并且 \(Y\to1\)，故由单调收敛知 \(\mu\) 不带端点原子且正切极限平方可积。

最后，把 \(g\mapsto\int g'\,d\mu\) 表为 \(L^2(\mu)\) 中与某个范数至多 2 的函数的内积。上述正切函数在此空间强收敛到 \(\tan\phi\)，范数趋一，泛函值趋二。因此表示元恰为 \(2\tan\phi\)。在开正半圈内分布意义下
\(\mu'=-2\tan\phi\,\mu\)，即 \((\sec^2\phi\,\mu)'=0\)，归一化得到 (1)。每个子列都给相同极限。

## 2　固定光滑室中的方向例外集

令 \(\Omega\) 固定、有界、光滑，\(\nu\) 为其外法向。定义 \(\mathcal B(\Omega)\subset S^2\) 为以下方向的集合。存在 \(x_-,x_+\in\partial\Omega,\ l>0\) 满足
\[
       x_+=x_-+ld,\qquad \nu(x_\pm)=\pm d,\qquad
                  [x_-,x_+]\subset\bar\Omega .                          \tag{3}
\]
中途允许贴边或相切。这个集合是闭的，因为相反法向的两点间距一致有正下界。

**定理。** 对每个与 \(\mathcal B(\Omega)\) 不交的紧方向集 \(K\)，存在 \(c(\Omega,K)>0\)，使第 1 节中所有频率、所有归一化本征函数、所有常相位以及 \(d\in K\) 均有
\[
                      W\ge c(\Omega,K).                             \tag{4}
\]

**证明。** 反设 \(W_j\to0,\ d_j\to d\in K\)。若频率有界，紧性给出归一化本征函数极限，(1) 迫使横向梯度全零。零延拓后不可能。故只须处理 \(k_j\to\infty\)。以下对角取弱极限
\[
 |u_j|^2dx\rightharpoonup \rho,\qquad
          k_j^{-2}|\partial_\nu u_j|^2dS\rightharpoonup \sigma.
\]
第一项为闭室上的概率。对任意光滑实向量场 \(V\)，分部两次给出
\[
 \int_{\partial\Omega} V\cdot\nu\,|\partial_\nu u|^2
 =2\Re\int_\Omega \partial_i V_l\,\partial_i\bar u\,\partial_l u
        -\tfrac12\int_\Omega\Delta(\operatorname{div} V)|u|^2 .          \tag{5}
\]
重复指标求和。取 \(V\) 延拓外法向得第二列测度有界。由本征方程，以 \(f\bar u\) 测试知 \(k_j^{-2}|\nabla u_j|^2dx\) 也收敛到 \(\rho\)，包括壁上的可能质量。由 (1) 横向梯度可删，故
\[
                 \int V\cdot\nu\,d\sigma
                      =2\int\partial_d(V\cdot d)\,d\rho .             \tag{6}
\]
取 \(V\perp d\) 及 \(V=x\)，得 \(\nu=\pm d\) 在 \(\sigma\) 几乎处处成立，且 \(\int x\cdot\nu\,d\sigma=2\)。

写 \(x=y+zd\)。把 \(\sigma\) 按两种法向拆成 \(\sigma_\pm\)。
(6) 给出全空间分布式 \(2\partial_z\rho=\sigma_- -\sigma_+\)。在横向平面上两项投影相同。更具体地，用三项投影之和作基测度分解，在几乎每根纤维上仍有该一维分布式。这只需先测可分离的函数，对纵向测试取可数稠密族。每根线上竖直法向的点有限，因为它们是横截交点且组成紧集。所以纤维上的 \(\rho\) 是分段常数密度，左端从零跳起处必为负法向，右端回到零处必为正法向。选一条非零纤维和一个这样的正密度区间。支撑在闭室即给 (3)，矛盾。此论证不假设双壁凸性或非掠射传播定理。

## 3　穿过外壁，只留下内体外部的双法线

固定原题光滑体 \(I\Subset O\)，不要求对称性、解析性、凸性或重数条件。记
\[
 X_I=\mathbb R^3\setminus\bar I,\quad \Omega=O\setminus\bar I,\quad
 H=\|U_I\|_{L^2(\Omega)},\quad U_I=P+s,\quad P=e^{ikd\cdot x}.
\]
用实体外法向 \(\nu_I\) 定义紧集
\[
 \mathcal T(I)=\{d:\ \exists x_\pm\in\partial I,\ l>0,\quad
 x_+=x_-+ld,\quad \nu_I(x_\pm)=\mp d,\quad [x_-,x_+]\subset\bar X_I\}.
\]
只计**外部**的线段。比如各条平行于 \(d\) 的直线与 \(I\) 的交都是区间或空集时，该方向不在此集。可以容许别的方向上有陷获。与 (3) 相比，两个端点均在内体，允许途中穿过 \(\partial O\)。

**物理定理。** 给定紧集 \(K\subset S^2\setminus\mathcal T(I)\)。对一切严格同测、\(d\in K\) 和任意 \(\beta\)，令 \(u=U_I/H\)，则
\[
                     \int_E |U_I|^2\ge c(I,O,K) H^2 .               \tag{7}
\]
不再排除方向集 \(\mathcal B(\Omega)\)。若一列同测中负半圈质量比例趋零，则方向的任何极限须同时属于 \(\mathcal T(I)\) 和 \(\mathcal B(\Omega)\)。

**证明。** 若 (7) 失败，第 2 节的紧性论证给出 \(d_j\to d\in K,\ k_j\to\infty\)。以下省略下标。令 \(q_I=\partial_{\nu_I}U_I\)，\(A\) 按 \(s=e^{ik|x|}A(\hat x)/|x|+O(|x|^{-2})\) 归一。由 (5) 和[第 31 轮 (1)](round-thirty-one-ray.md)，对某个 \(a>0\) 有
\[
   CkH\ \ge\ \|q_I\|_{L^1(\partial I)}\ \ge\ e^{ak}.                 \tag{8}
\]
严格嵌套时联合支撑面的接触只来自外体，故该引理中的 \(I\) 正是这里的内体。有限方向覆盖给出方向一致性。下文也适用于以 \(H/k^N\to\infty\)（每个固定 \(N\)）替换 (8) 下界的情形。

**局部延拓估计。** 在整个 \(X_I\) 上仍写 \(u=U_I/H\)。对每个固定球 \(B\) 都有
\[
 \|u\|_{L^2(B\cap X_I)}+\|\nabla u\|_{L^2(B\cap X_I)}/k=O_B(1),\qquad
                \|\nabla_\perp u\|_{L^2(B\cap X_I)}/k=o_B(1).         \tag{9}
\]
这里可用极限方向 \(d\)。取 \(\chi\) 在内体邻域为零、在外壁邻域和更外侧为一，过渡紧含于夹层。则 \(w=\chi s/H\) 补零后是全空间出射解，
\[
        (-\Delta-k^2)w=F=[-\Delta,\chi]s/H,\qquad
              \|F\|_2=O(k),\qquad \|\nabla_\perp F\|_2=o(k^2).
\]
最后一式用 (1)，并在过渡带对横向导数的齐次方程作内域能量估计，即在稍大开集上的 \(L^2\) 范数乘 \(C(1+k)\) 控制其一阶导数。入射项除以 \(H\) 可忽略。

紧源到固定球的出射自由解算子有 \(L^2\to L^2\) 界 \(C_B/k\)。三维时直接把
\(\sin(t\sqrt{-\Delta})/\sqrt{-\Delta}\) 的核 \(\delta(t-|x|)/(4\pi|x|)\)
乘 \(e^{ikt}\) 在 \(0\le t\le T_0\) 积分，取 \(T_0\) 大于源与观察区之间的全部点距。球面核公式由空间 Fourier 变换即得。分部后端点在观察区消失，余下余弦算子范数至多一。分别用于 \(F,\nabla_\perp F\)，再用内域能量估计控制全梯度，即得 (9)。这里并未用可能有陷获的障碍物外域解算子界。

**凸包之外无归一化质量。** 在外域写
\[
 w_\pm(x)=-\int_{\partial I}\frac{e^{\pm ik|x-y|}}{4\pi |x-y|}
                    \frac{q_I(y)}{H}\,dS_y,\qquad w_+=s/H .
\]
[单层分解和光学定理](round-forty-five-optical.md)给出
\[
 \|A\|_2^2=(4\pi/k)\Im A(d_j)\le C H,\qquad
 \|w_+-w_-\|_\infty\le Ck\|A\|_2/H=o(k^{-N})\quad(\forall N).
\]
第二式只需把 \(\sin(kr)/r\) 写成球面平均乘 \(k\)。对支撑紧含在闭凸包 \(\operatorname{conv}(\bar I)\) 之外的光滑 \(\psi\)，由 (9) 有
\[
       \int\psi |w_+|^2 =\int\psi w_+\overline{w_-}+o(1)=o(1).
\]
确实，展开右侧的双壁积分，空间相位是 \(|x-y|+|x-y'|\)。其梯度若为零则 \(x\in[y,y']\)，故在所用紧集上一致远离零。任意次空间分部给 \(O_N(k^{-N})\) 的内核，壁上两项只需 \(O(k^2)\) 的总变差乘积。这一步明确使用出射和光学定理。

**外域应力。** 在 \(\bar X_I\) 上用 (9) 取局部弱极限，得到支撑在上述闭凸包的有限质量 \(\rho\)。它非零，因为每项在闭夹层上至少有质量一。每个紧支向量场仍有 (5)，现在积分遍及外域，唯一的壁法向是 \(-\nu_I\)。相应壁测度由 (8) 左侧所用的 \(L^2\) 迹估计控制。与 (6) 同理可按 \(d\) 分解，因 \(\rho\) 有紧支撑，两端均须落在 \(\partial I\)，给出 \(d\in\mathcal T(I)\) 的矛盾。这个步骤若把夹层场在外壁补零就会错误地保留外壁的反射。

## 4　体积和指数阈值

对固定三维光滑有界室，[Smith–Sogge，Theorem 7.1](https://arxiv.org/pdf/math/0605682#page=35) 取 \(q=5\)，将波解取为 \(u(x)\cos(kt)\)，给出
\[
        \|u\|_{L^5(\Omega)}\le C_\Omega(1+k)^{2/5}\|u\|_2 .
\]
时间余弦的平方积分一致有正下界。复场分成两实相即可。这里只用该文已经证明的范围。由 Hölder，
\(\int_F |u|^2\le C_\Omega(1+k)^{4/5}|F|^{3/5}\)
对归一化场成立。所以 (4) 或 (7) 的条件各自推出
\[
                         |E|\ \ge\ c'(1+k)^{-4/3}.                 \tag{10}
\]
在 (7) 中取 \(\beta=0\)，就是量度
\(\Re(\bar P s)<-1\) 的部分。

更具体地，固定严格嵌套双壁的全部高频同测都必须满足
\[
      |\{x\in\Omega:|s(x)|>e^{bk}\}|\ \ge\ C k^{-4/3}              \tag{11}
\]
对某个 \(b,C>0\)，这里对方向**没有任何限制**。由 (8) 可取 \(0<b<a\)。在阈值以下的 \(|U_I|^2/H^2\) 总量至多 \(|\Omega|(1+e^{bk})^2/H^2=o(1)\)，故阈值以上保留趋一的质量。若方向还在避开 \(\mathcal T(I)\) 或避开 \(\mathcal B(\Omega)\) 的紧集中，(11) 左端可以再交上任意 \(\beta\) 的 \(E\)，因为仍保留一致正质量。

(11) 只约束固定双壁假想的高频匹配。它不推出某个固定频率下的匹配不存在，也没有给出全体几何一致的高频起点。三叶反模型的室随参数改变，且没有 \(w_+\) 的物理匹配，不能与 (7) 或 (11) 矛盾。


## 5　统一于未知外体，不需要外壁的曲率或高频射线估计

固定内体 \(I\)、紧方向集 \(K\subset S^2\setminus\mathcal T(I)\)，以及 \(\delta>0,\ L<\infty\)。允许所有原题外体满足
\[
  \{x:\operatorname{dist}(x,\bar I)<\delta\}\subset O\subset B_L .
\]
则 (7)、(10) 的两个常数均可只依赖 \(I,K,\delta,L\)，**对一切正波数、所有这样的同测外体、所有常相位统一**。不要求外体族有统一光滑界。此处不主张 (11) 的指数或起点有这种一致性。本节另证 (7)，不依赖 (8) 的指数下界。

**固定领圈和迎光支撑点。** 由室的本征值下界 \(k\ge\pi/L\)。取 (5) 的乘子延拓内壁法向且支撑在固定的内壁邻域内，便有
\[
             \|q_I\|_1\le C\|q_I\|_2\le C' k H .                      \tag{12}
\]
这里用室内估计，乘子在外壁为零。取与 \(-d\) 成 \(\pi/4\) 角的单位向量 \(\omega\)，令 \(p\) 为内体在此方向的支撑点。记 \(\psi\) 为紧支于半空间 \((x-p)\cdot\omega>0\) 的光滑函数。对 \(y\in\partial I\)，相位 \(|x-y|-d\cdot x\) 的 \(\omega\) 方向导数至少 \(1/\sqrt2\)。单层积分中空间分部给出
\[
       \left|\int\psi\,\bar P s\right|\le C_{\psi,N} k^{1-N} H
                                 \qquad (N\ge1).                    \tag{13}
\]
取非负非零固定光滑鼓包平移至 \(B(p+\delta\omega/2,\delta/8)\subset\Omega\)，此时该常数一致。取 \(N=1\)，由 \(\int\psi=\int\psi\bar P(U_I-s)\) 得 \(H\ge c>0\)。这一步不需要方向避开 \(\mathcal T(I)\)。

**负半圈质量消失强制增益发散。** 若 (7) 失败而 \(k\) 有界，把归一化场从各室补零到 \(B_L\)。由总梯度有界、紧嵌入和 (1)，得到横向导数为零、范数为一的零迹极限，矛盾。因此设 \(W\to0,\ k\to\infty,\ d_j\to d\)。第 3 节的截断函数可固定在内体的 \(\delta\) 邻域中。因 \(H\) 一致离零，\(P/H\) 有界且沿 \(d_j\) 的横向导数为零，所以 (9) 仍成立。对 \(u=U_I/H\) 取局部极限 \(\rho\) 和内壁测度 \(\sigma\)，(6) 在外域对紧支测试成立。

按极限方向 \(d\) 选上述 \(\omega,p\)。在 \(p\) 附近法向与 \(d\) 不平行，故 \(\sigma=0\)，补零后的 \(\partial_d\rho=0\)。以 \(d\) 为轴取穿过 \(p\) 的小柱，一端横截面连同一小段在 \(I\) 内，一端在上述支撑平面外，这由 \(d\cdot\nu_I(p)=-1/\sqrt2\) 保证。柱内 \(\rho\) 沿轴向恒定，因而全为零。在支撑平面外的柱内取非负非零紧支 \(\psi\)，(13) 对 \(d_j\) 仍一致有效。由
\[
           o(1)=\int\psi\bar P u=H^{-1}\int\psi+O(k^{-1})
\]
得 \(H\to\infty\)。

**任意慢的发散已经足够。** 若
\(\mathcal E_k F=\int_{S^2}e^{ikx\cdot\omega}F(\omega)\,d\omega\)，
对每个固定球有
\(\|\mathcal E_k F\|_{L^2(B)}\le C_B k^{-1}\|F\|_2\)。
用非负紧支光滑函数覆盖球的示性函数，展开平方后球面核的绝对值至多为 \(C_N(1+k|\omega-\theta|)^{-N}\)，两边积分均为 \(O(k^{-2})\)，即得所言。故第 3 节的单层差在球上满足
\[
        \|w_+-w_-\|_{L^2(B)}\le C_B\|A\|_2/H
                         \le C'_B H^{-1/2}\to0 .
\]
双壁非驻相论证不变，所需总变差由 (12) 给出。此时非零极限质量来自固定闭球 \(\bar B_L\) 中各项至少为一的质量。外域应力再次迫使 \(d\in\mathcal T(I)\)，完成统一的 (7)。

**统一的体积估计。** 只需证明 \(\|U_I/H\|_{L^5(\Omega)}\le C(1+k)^{2/5}\) 在这族室上一致。由 \(H\) 的正下界，第 3 节中对 \(U_I/H\) 的局部全梯度和质量估计仍统一成立，只需 \(F\) 的界，不用横向小量。取固定光滑截断，等于一于 \(B_L\)，支撑在 \(B_{L+1}\)，乘 \(U_I/H\) 得到固定光滑域 \(B_{L+2}\setminus\bar I\) 的 Dirichlet 函数 \(f\)，满足
\[
            \|f\|_2\le C,\qquad \|(-\Delta-k^2)f\|_2\le C(1+k).
\]
按 Dirichlet 频率单位区间 \([n,n+1)\) 分解为 \(f_n\)。谱定理给
\(\sum_{n\ge0}(1+|n-k|)^2\|f_n\|_2^2\le C\)，
因为对 \(\lambda\ge0\)，\(|\lambda-k|\le|\lambda^2-k^2|/k\)。由上述 [Smith–Sogge 文 §7 的单位频带版](https://arxiv.org/pdf/math/0605682#page=36)和 Cauchy 不等式，
\[
 \|f\|_5\le C\sum_n (1+n)^{2/5}\|f_n\|_2
     \le C'(1+k)^{2/5}.
\]
最后用 \(\sum_n(1+|n-k|)^{-6/5}\le C\)。只对固定域调用谱簇定理，避免把变化外壁的几何常数当成统一常数。这就证明了统一的 (10)。

