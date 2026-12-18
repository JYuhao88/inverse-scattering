# 第 630 轮　凸面上出射势的法向能量恒等式

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [球面先例](../audit-20261212/round-forty-two-normal.md) · [真辐射像上的切向能流](current-626.md)

## 一　结论和范围

在三维取光滑有界凸域 \(D\)，记 \(\Sigma=\partial D\)，法向 \(n\) 指向外侧。用 \(H=dn\) 作用在实切平面，主曲率 \(\kappa_1,\kappa_2\) 非负，球半径 \(R\) 时均为 \(1/R\)。允许平片和退化主曲率。固定紧集 \(K\subset D\)、任意有限复测度 \(\mu\) 支撑于 \(K\)，以及任意实 \(k>0\)。置
\[
 \Phi_y(x)=\frac{e^{ik|x-y|}}{4\pi|x-y|},\qquad
 V(x)=\int_K\Phi_y(x)\,d\mu(y).
\]
则有
\[
 \boxed{\displaystyle
 -\Re\int_\Sigma\bar V\,\partial_n V\,dS
   \ \ge\ \int_\Sigma
        \frac{2\kappa_1\kappa_2}{\kappa_1+\kappa_2}|V|^2\,dS .}       \tag{1}
\]
两曲率都为零时分式记零。下文给出含全部余项的平方和恒等式。无需对支撑 \(K\) 的形状、密度的相位、频率或出射方向作限制。对原题内件的真实法导层，可在每一张严格包住内件的光滑凸面上直接使用，不需要证明任意外域解的表示稠密性。

## 二　固定两个源的恒等式

取 \(x\in\Sigma\) 和两个源 \(y,z\in K\)，允许 \(y=z\)。用实单位向量从源指向 \(x\)，分出切向及法向
\[
 r=|x-y|,\qquad s=|x-z|,\qquad
 \frac{x-y}{r}=p+c n,\qquad
 \frac{x-z}{s}=q+d n.
\]
这里 \(p,q\) 是实切向量。因切面支撑凸体，\(c,d>0\)，在 \(\Sigma\times K^2\) 上一致离零。事实上若每个源心的半径 \(\delta\) 球都在 \(D\) 内，则 \((x-y)\cdot n\ge\delta\)，另一源同理。

在局部正交单位标架中把实切平面识别为 \(\mathbb C\)，实内积写成 \(a\cdot b=\Re(a\bar b)\)。定义
\[
 \zeta=\frac{p}{1+c},\qquad \eta=\frac{q}{1+d},\qquad
 U=\frac{\zeta}{1-\zeta\bar\eta}+
   \frac{\eta}{1-\eta\bar\zeta}.                                    \tag{2}
\]
此处的复数仅编码切向量，与出射相位的复数分开使用。两参数模有统一上界 \(\rho<1\)。标架旋转时 \(U\) 同步旋转，反射时同步反射。因此 \(U\) 是全局光滑的实切向量场。以下求导保持 \(y,z\) 不动。

### 1　切向量的代数

反解给
\[
 c=\frac{1-|\zeta|^2}{1+|\zeta|^2},\qquad p=\frac{2\zeta}{1+|\zeta|^2}
\]
以及 \(d,q\) 的对应式。令 \(w=\zeta\bar\eta\)。则
\[
 c+p\cdot U=d+q\cdot U
   =\frac{1-|w|^2}{|1-w|^2}=\Re\frac{1+w}{1-w}.                     \tag{3}
\]
确实，(2) 的共同分母为 \(|1-w|^2\)，分子为
\(\zeta(1-|\eta|^2)+\eta(1-|\zeta|^2)\)。故
\[
 \Re(\bar\zeta U)=
 \frac{|\zeta|^2(1-|\eta|^2)+(1-|\zeta|^2)\Re w}{|1-w|^2}.
\]
代入即得第一式，交换两参数得第二式。特别地
\[
                   (p-q)\cdot U=d-c .                              \tag{4}
\]

### 2　消去相位导数

置 \(P=\Phi_y\overline{\Phi_z}\)。直接微分给出
\[
 \begin{split}
 -\partial_n P&=P\big(c/r+d/s-ik(c-d)\big),\\
 \nabla_\Sigma P&=P\big(ik(p-q)-p/r-q/s\big).
 \end{split}
\]
第二式中的实切向量各自乘以复标量。与 \(U\) 的点积对这些系数线性。由 (4) 及闭面上分部积分，
\[
 -\int_\Sigma\partial_n P\,dS
 =\int_\Sigma P\left[
 \frac{c+p\cdot U}{r}+\frac{d+q\cdot U}{s}
                      -\operatorname{div}_\Sigma U\right]dS.        \tag{5}
\]
这里作用于 \(P\) 的法导对两个因子都求导。

### 3　逐项求散度

在计算点 \(x\) 选联络系数为零的局部正交标架。以下 \(D_v\) 表示该点沿切向 \(v\) 的协变导数，对标量则为通常方向导数。由法切分解
\[
 D_v p=\frac{v-p(p\cdot v)}{r}-c Hv,\qquad
 D_v c=-\frac c r (p\cdot v)+p\cdot Hv .
\]
取 \(\zeta=p/(1+c)\) 的导数。用
\(1/(1+c)=(1+|\zeta|^2)/2\) 和 \(a\cdot b=\Re(a\bar b)\) 得
\[
 D_v\zeta=\frac{v-\zeta^2\bar v}{2r}
             -\frac{Hv+\zeta^2\overline{Hv}}2 .                    \tag{6}
\]
\(\eta\) 满足相同公式，\(r\) 换成 \(s\)。由 (2)
\[
 D_vU=\frac{D_v\zeta+\zeta^2\overline{D_v\eta}}{(1-w)^2}
       +\frac{D_v\eta+\eta^2\overline{D_v\zeta}}{(1-\bar w)^2}.
                                                                       \tag{7}
\]
在该点取两个正交主方向 \(e_1,e_2\)，写 \(He_j=\kappa_j e_j\)。不要求主方向在邻域光滑。散度就是
\(\sum_{e=e_1,e_2}\Re(\bar e D_e U)\)。有 \(\sum_e\bar e^2=0\)。把 (6) 的 \(1/r\) 项代入 (7)，在散度中得到
\[
 \frac1{2r}\sum_e\Re\left[
   \frac{1-\zeta^2\bar e^2}{(1-w)^2}
   +\frac{\eta^2(\bar e^2-\bar\zeta^2)}{(1-\bar w)^2}
                       \right]
      =\frac1r\Re\frac{1-w^2}{(1-w)^2}
      =\frac{c+p\cdot U}{r}.                                      \tag{8}
\]
\(1/s\) 项对换即得。它们与 (5) 中前两项完全相消。

对方向 \(e=e_j\)，(7) 第一项中的曲率部分乘 \(\bar e\) 后等于
\[
             -\frac{\kappa_j}{2}
                     \frac{1+2\zeta^2\bar e^2+w^2}{(1-w)^2}.
\]
第二项对换 \(\zeta,\eta\)，在取实部前还可共轭。相加后取实部得到
\[
 -\kappa_j\Re\frac{(1+\zeta^2\bar e^2)(1+\bar\eta^2 e^2)}
                          {(1-w)^2}.
\]
故得到
\[
 \boxed{\displaystyle
 -\int_\Sigma\partial_n(\Phi_y\overline{\Phi_z})\,dS
 =\int_\Sigma\Phi_y\overline{\Phi_z}
      \sum_{j=1}^2\kappa_j
       \Re\frac{(1+\zeta^2\bar e_j^2)(1+\bar\eta^2 e_j^2)}
                   {(1-\zeta\bar\eta)^2}\,dS .}                    \tag{9}
\]
实部只取有理核，不能把整个复势乘积都取实部。主方向只在相消完成后用于写曲率张量的缩并。遇到重曲率，任取正交标架给出的和相同。

## 三　复测度的平方和与调和平均曲率

在每一固定点把 \(\zeta\) 的源变量写回 \(\zeta_y\)。对 \(m\ge0\) 和主方向 \(e\)，设
\[
 \begin{split}
 A_{m,e}(y)&=\zeta_y^m(1+\zeta_y^2\bar e^2),\\
 L_{m,e}^+&=\int_K\Phi_y A_{m,e}(y)\,d\mu(y),\qquad
 L_{m,e}^-=\int_K\Phi_y \overline{A_{m,e}(y)}\,d\mu(y).
 \end{split}                                                       \tag{10}
\]
第二列仍用同一份出射核和同一份复测度。取共轭的只有切向系数。由 \((1-w)^{-2}=\sum_{m\ge0}(m+1)w^m\)，(9) 中第 \(j\) 个实部等于
\[
 \frac12\sum_{m\ge0}(m+1)
   \left[A_{m,e_j}(y)\overline{A_{m,e_j}(z)}
       +\overline{A_{m,e_j}(y)}A_{m,e_j}(z)\right].
\]
一致绝对收敛来自 \(|\zeta_y|\le\rho<1\)。各势和一阶导数也一致有界。对 (9) 用 \(d\mu(y)\,d\bar\mu(z)\) 积分，得
\[
 \boxed{\displaystyle
 -2\Re\int_\Sigma\bar V\,\partial_n V\,dS
   =\frac12\int_\Sigma \sum_{j=1}^2\kappa_j\sum_{m\ge0}(m+1)
            \left(|L^+_{m,e_j}|^2+|L^-_{m,e_j}|^2\right)dS .}       \tag{11}
\]
左边的 2 来自对 \(|V|^2\) 求法导。右边可逐点取主方向，因为内层求和后是 (9) 里的不变量。也可在不同主曲率处局部光滑选取主标架，在其余闭集用任意可测正交标架。

现在仅用 \(m=0\)。由于 \(\bar e_1^2+\bar e_2^2=0\)，对每个符号有
\[
                     L^\pm_{0,e_1}+L^\pm_{0,e_2}=2V .
\]
当两主曲率都正时，加权 Cauchy 给
\[
 \sum_{j=1}^2\kappa_j |L^\pm_{0,e_j}|^2
 \ \ge\ \frac{4|V|^2}{1/\kappa_1+1/\kappa_2}.
\]
有零曲率则仍可用零作下界。两符号相加再代入 (11) 即为 (1)。只要 \(\kappa_1\kappa_2>0\) 和 \(|V|>0\) 在同一个非空开片成立，(1) 的右端即严格正。

**归一化检查。** 对以源 \(y\) 为心、半径 \(R\) 的球和 \(\mu=\delta_y\)，两方向的零阶项均为 \(\Phi_y\)，其余阶全零。直接有 \(\partial_n\Phi_y=(ik-1/R)\Phi_y\)。故 (11) 两侧均为 \(2R^{-1}\int_\Sigma|\Phi_y|^2\)，(1) 恰好取等。

## 四　与严格嵌套的接口

若原题内件 \(I\) 和外件 \(O\) 满足 \(\bar I\subset O\)，用内件真实总场 \(u_I\) 的外法导 \(q_I=\partial_{\nu_I}u_I\) 取 \(d\mu=q_I\,dS_{\partial I}\)，\(K=\partial I\)。在内件外部
\[
                        V=p_{\rm inc}-u_I .
\]
确实，将 \(u_I\) 补零到实体内，分布意义下 \((\Delta+k^2)u_I=q_I\,dS_{\partial I}\)，而 \((\Delta+k^2)\Phi_y=-\delta_y\)。两式给出相同的辐射解，差为整空间出射解，故为零。若两件同测，Rellich 唯一性及外域唯一延拓给出 \(u_I=0\) 于 \(\partial O\)。于是 \(|V|=1\) 同时在两壁成立。

设 \(h\) 在 \(W=O\setminus\bar I\) 内调和，内壁值零，外壁值一。若 \(h\) 的每个内部等位面 \(\Sigma_t\) 都正则并围成包含 \(\bar I\) 的凸域，取 \(n=\nabla h/|\nabla h|\)。则
\[
 0=\int_{\partial W}\partial_{\nu_W}h\,dS
  =\int_W\nabla h\cdot\nabla |V|^2\,dx
  =2\int_0^1\Re\int_{\Sigma_t}\bar V\,\partial_n V\,dS\,dt .        \tag{12}
\]
中间等号用两壁单位模和 Green 公式，最后一步为余面积公式。内件外侧的真实场光滑至壁，故体积分无奇性。每个固定的 \(0<t<1\) 对源都有正净空，(1) 给出内积分实部非正。这里不需要当 \(t\downarrow0\) 时源点的立体投影模仍统一小于一。

在全部充分小的正 \(t\) 上，\(|V|\ge1/2\) 于 \(\Sigma_t\)，因为 \(\partial I\) 上模为一且 \(h\) 在远离它的闭壳部分有正下界。每张紧凸面至少有一个两主曲率都正的点。取内点为心的最小同心包围球，在最远点局部以共同切面写两张图，凸面在球内，故两个向外主曲率都至少为该球半径的倒数。于是当 \(t\) 充分小时，(1) 右端严格正，与 (12) 矛盾。

因此只需另证所用调和环的等位面几何。本篇不将这一几何假设用于一般非凸对。对于相交对，单在两壁的公开部分拥有同一单位模也不直接给出 (12)。

本篇给出独立纸笔推导，尚无 Lean 全链核验、外部同行评审或文献首创性认定。

## 五　用实切向量复算消项

为独立核对 (3)、(7) 和 (8)，可不经立体投影求 \(U\) 的散度。由 (2) 的共同分母直接得到
\[
       D_0=1+cd-p\cdot q>0,\qquad U=(d p+c q)/D_0,\qquad
       c+p\cdot U=d+q\cdot U=(c+d)/D_0.
\]
先只取由 \(y\) 的距离给出的 \(1/r\) 项，保持标架和平面固定。记 \(N_0=d p+c q\)，则
\[
 r D_vN_0=d v-N_0(p\cdot v),\qquad
 r D_vD_0=(1-D_0)(p\cdot v)-q\cdot v .
\]
两式只表示所取的这一项。相除得 \(rD_v U=[d v-U((p-q)\cdot v)]/D_0\)，取实二维迹给
\((2d-U\cdot(p-q))/D_0=(c+d)/D_0\)，与 (8) 一致。另一距离项对称。

再只取 \(He=\kappa e\) 引起的项，记 \(A=p\cdot e,\ B=q\cdot e\)。此时 \(D_eD_0=2\kappa(dA+cB)\)，\(D_eN_0=\kappa(Bp+Aq-2cd e)\)。负散度在此方向的贡献为
\[
       \kappa\left[\frac{2(cd-AB)}{D_0}
                      +\frac{2(dA+cB)^2}{D_0^2}\right].
\]
这也可由 (9) 的有理核实部通分得到。特别是对角 \(y=z\) 时它是
\(\kappa(1+A^2/c^2)\)。混合项不需逐点取正，(10) 和 (11) 用的是整个源变量核的正半定性。
