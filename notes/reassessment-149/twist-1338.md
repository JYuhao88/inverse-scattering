# 第 1338 轮　允许旋转的直线场与任意正频率的出射迹不等式

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [凸层双源](convex-630.md) · [变参数](flux-650.md) · [径向迹](radial-777.md) · [角向可变权](lipschitz-779.md) · [偏心球](moving-782.md)

## 一　固定两壁

取原题光滑件 I 和另一光滑有界域 B，\(\bar I\subset B\)。区域 \(\Omega=B\setminus\bar I\) 连通。置 \(K=\operatorname{conv}(\bar B)\setminus I\)，在 K 的邻域内给出光滑单位向量场 n，满足
\[
    D_v n=A\{v-(n\cdot v)n\}+T n\times v,\qquad A\ge0.             \tag{1}
\]
这里 A 和 T 为位置的实函数，v 为任意实三维向量。故 \(D_n n=0\)，沿 n 的积分线是直线。其正交平面不必是任何曲面的切平面，事实上 \(n\cdot\operatorname{curl}n=2T\)。不再要求 n 为球面层或任一等位面的法向。

取非负局部 Lipschitz 函数 Q，定义于 K 的邻域且在 K 有界，令
\[
 H=\log(1+Q),\qquad
                  |\nabla H-A n|\le A \quad\text{几乎处处}.         \tag{2}
\]
对两壁分别以指向各自实体外的法向 \(\nu\) 记
\[
 \gamma=n\cdot\nu>0,\qquad
 \tau=|\nu\times n|/\gamma,\qquad
 \sigma=|\nu\times n|,\qquad s=(Q-1)/(Q+1).
\]
以下要求
\[
        s<-\sigma \text{ 于 }\partial I,\qquad
        s\ge\sigma\text{ 于 }\partial B.                            \tag{3}
\]
式 (1)、(2) 要求在 K 的一个邻域成立。用凸包是为了覆盖从内源到积分点的整段，以免线段离开又进入非凸 B。置
\[
  M(q,\tau)=\frac{2\tau^2}
           {|1-q|+\sqrt{(1-q)^2-4q\tau^2}},\qquad M(1,0)=0 .         \tag{4}
\]
由 (3)，分母有意义，\(M(0,\tau)=\tau^2\)，外壁 \(M<1\)。

**定理。** 对任意 \(k>0\)，任一在 I 外光滑至壁、满足 Sommerfeld 条件的 Helmholtz 解 V 有
\[
 \boxed{\quad \int_{\partial B}\gamma(1-M(Q,\tau))|V|^2\,dS
          \le \int_{\partial I}\gamma(1+M(Q,\tau))|V|^2\,dS.\quad}  \tag{5}
\]
因此只要某件 O 的壁和 \(\partial B\) 重合的公开部分 P 满足
\[
         \int_P\gamma(1-M)\,dS >
                       \int_{\partial I}\gamma(1+M)\,dS,             \tag{6}
\]
就对 I、O 全部实入射方向及全部正频率排除同测。公开指 P 可由 I 和 O 的无界公共外域逼近。特别可令 \(O=B\) 直接检验严格嵌套。事实上相同复远幅仅在无界公共外域保证等场，已经使 I 的出射散射场 V 在 P 上模长一，而 I 上本就模长一。外壁余部权非负，故 (5) 给出矛盾。

(1) 是几何限制。以下的关键是其反对称部分可以任意大，且与 (2) 和通量端点系数均无直接关系。[具体构造](spiral-1338.md)使内件既没有星心，也不容许 [782](moving-782.md) 的缓慢移动球心。

## 二　沿直线严格避开级数奇点

由光滑外域 Green 表示
\[
 \Phi_y(x)=\frac{e^{ik|x-y|}}{4\pi |x-y|},\quad
 V=\langle\mu,\Phi_\cdot(x)\rangle,\quad
 \mu(g)=\int_{\partial I}(V\partial_\nu g-g\partial_\nu V)\,dS .
\]
对于 \(x\in\bar B\setminus\bar I,\ y\in\partial I\)，记 \(r_y=|x-y|,\ v=(x-y)/r_y,\ c=n\cdot v\)。在从 y 到 x 的最后一个内壁接触点 u，\(v\cdot\nu_I\ge0\)，故 \(c(u)\ge-\sigma(u)>s(u)\)。从 u 到 x 的线段属于 K。沿此方向以弧长为参数，(1)、(2) 给
\[
 c'=A(1-c^2),\qquad H'\le A(1+c),\qquad
 (c-s)'\ge -A(1+c)(c-s).                                          \tag{7}
\]
具体地 \(s'=(1-s)H'\)。固定线段上 H 的导数界也成立，尽管其三维可微点集不一定含这条线。把 H 在邻域中磨光，卷积上界 \(A(1+n\cdot v)\) 在紧段上一致趋于原上界，先积分再取极限即可。由 (7) 得 \(c>s\ge-1\)。在 x 远离内壁的任意闭子带上结论对 x 和所有 y 一致严格。

取 \(p_y=v-cn\)，在 \(n^\perp\) 上选右手正交标架，以复数编码切向量，记
\[
             \zeta_y=p_y/(1+c),\qquad
           Q|\zeta_y|^2=Q\frac{1-c}{1+c}<1 .                        \tag{8}
\]
这也处理 \(Q=0\) 情形，此时只须 \(c>-1\)。闭子带中可把 y 向四周小幅移动，严格性仍在。因而下文的级数在场变量一次微分和两份源变量各一次微分后仍绝对收敛，Q 的微分在局部几乎处处取，等价地可用局部 Lipschitz 范数控制。最终只在离开内壁的闭子带上用散度，再由 (3) 取内壁极限。

## 三　扭转项消失的计算

两源记为 y、z。用
\[
 \zeta=\zeta_y,\quad\eta=\zeta_z,\quad
 Z=\zeta\bar\eta,\quad b=(1-QZ)^{-1},\quad f=(1-Z)b,\quad
 U=\zeta b+\eta\bar b .
\]
此处 U 只编码一个实切向量。定义三维实向量场
\[
 J(x)=\left\langle\mu_y\otimes\bar\mu_z,\,
     \Phi_y(x)\overline{\Phi_z(x)}\{(\Re f)n+U\}\right\rangle .
\]
换标架是等变的，交换 y、z 不改变大括号内的实向量，故配对后为实。注意切面复编码和声场复相位独立，须对向量的各实坐标分别配对。依 [650 §二](flux-650.md)，两源的单位射线方向点乘大括号都给
\(\Re((1+Z)b)\)，代入 \(p_y=2\zeta/(1+|\zeta|^2)\) 即可核对。于是微分 \(\Phi_y\overline{\Phi_z}\) 的两份 \(ik\) 项相消，只余
\[
                 -(1/r_y+1/r_z)\Re((1+Z)b)
\]
乘原两核。以下均先提出两核。

可在计算点选切面正交标架，使三个方向上的投影联络系数均为零。确实局部旋转角的一阶微分可指定，从而抵消该点的一形式。这不要求 \(n^\perp\) 可积。对 \(e=1,i\) 两个单位切向量，写 \(L=A+iT\)，有
\[
 D_e\zeta=\frac{e-\zeta^2\bar e}{2r_y}
         -\frac{Le+\zeta^2\bar L\bar e}{2},\qquad
 D_n\zeta=-\zeta/r_y .                                               \tag{9}
\]
这是对 \(p_y/(1+c)\) 求导，用 \(D_e v=(e-(e\cdot v)v)/r_y\)，\(D_e n=Le\)，标架的法向导数分量由正交性确定。η 同理。

先固定 Q。因 \(D_n n=0\)，切向量 U 的三维散度就是
\(\Re\sum_{e=1,i}\bar e D_e U\)。其中
\[
 D_e U=b^2(D_e\zeta+Q\zeta^2\overline{D_e\eta})
             +\bar b^2(D_e\eta+Q\eta^2\overline{D_e\zeta}),
 \qquad f_Z=(Q-1)b^2 .
\]
把 (9) 代入，连同 \(\Re D_n f\)，\(1/r_y\) 的系数为
\(\Re[b^2(1-QZ^2-(Q-1)Z)]=\Re[(1+Z)b]\)，z 同理。两项刚好抵消上述两核的导数。关于标架的余项，连同 \(\operatorname{div}n=2A\)，等于
\[
 2A\Re f-
 \Re\!\left(L\{b^2(1+QZ^2)+\bar b^2(1+Q\bar Z^2)\}\right)
       =-2A(Q+1)\Re(Z b^2).                                        \tag{10}
\]
这里两次出现的都是 L。具体地 \(\sum\bar e(Le)=2L,\ \sum\bar e^2=0\)，对 \(\overline{D_e\eta}\) 只保留 \(-\bar\eta^2 Le/2\) 的贡献。大括号为实，故 **T 整项消失**。最后用
\((1-Z)(1-QZ)-(1+QZ^2)=-(1+Q)Z\)。

## 四　可变权的散度

令 \(\partial_n H=h,\ |\nabla_T H|=l\)。由 (2) 得
\[
                 0\le h\le2A,\qquad l^2\le h(2A-h).
\]
记 \(\zeta_y^+=\zeta_y,\ \zeta_y^-=\bar\zeta_y\)，
\(L_j^\pm=\langle\mu_y,\Phi_y(\zeta_y^\pm)^j\rangle\)。令 \(u_j=|L_j^\pm|\)，两种符号各算一列，\(u_0=|V|\)。级数展开后
\[
        \operatorname{div}J\ \le\
       \frac{1+Q}{2}\sum_{\pm}\sum_{j\ge1} jQ^{j-1}
            \big(-(2A-h)u_j^2+2l u_ju_{j+1}-h u_{j+1}^2\big)
               \le0.                                                \tag{11}
\]
核对第一步，(10) 贡献 \(-2A\) 项。对
\(f=1+\sum_{j\ge1}(Q-1)Q^{j-1}Z^j\)
只微分 Q 的法向导数，重新编号即给 \(h(u_j^2-u_{j+1}^2)\)。U 的 Q 导数贡献
\(\Re[(\zeta\bar l_0+\bar\eta l_0)Zb^2]\)，其中 \(l_0=\nabla_TQ\) 作切面复编码。由 \(|l_0|=(1+Q)l\) 及展开式的两列相邻矩就得交叉项。第二步是二阶实对称矩阵半负定。\(Q=0\) 处按 \(Q^0=1\) 取值，非负 Lipschitz 函数在其为零处几乎处处梯度零，此时只余第一对角项。J 局部 Lipschitz，取正部的折面没有额外的分布散度。

## 五　两端比较和远幅代价

在离开内壁的比较面上，用 \(\nu\) 表示其外法向，\(q=Q(x)\)。展开 \(J\cdot\nu/\gamma\) 时，每列权重为二分之一，法向项为
\[
         u_0^2+(q-1)\sum_{j\ge0}q^j u_{j+1}^2 ,
\]
切向项绝对值以 \(2\tau\sum_{j\ge0}q^j u_ju_{j+1}\) 为上界，见 [777 §四](radial-777.md)。这是因为 U 各次项分别为 \(\zeta Z^j,\eta\bar Z^j\)，各实坐标配对后取绝对值得此界。若 (3) 的相应不等式成立，\(M=M(q,\tau)\) 满足
\[
 \tau^2=M(|1-q|-qM),\qquad
 2\tau u_j u_{j+1}\le M u_j^2+(|1-q|-qM)u_{j+1}^2.
\]
乘 \(q^j\) 相加，内壁一侧取上界 \( (1+M)|V|^2\)，外壁一侧取下界 \((1-M)|V|^2\)。\(q=1,\tau=0\) 时直接取等。外壁 \(q>1\) 时 \(0\le M\le(q-1)/(2q)<1\)。

在 \(\partial I\) 外取充分近的平行面，(3) 的内壁严格不等式仍成立，其法向即原壁相应法向。对去掉内领的区域使用 (11) 及两端估计，令厚度趋零，得到 (5)。无须证明内壁源处矩列本身可求和。

另有不需要外壁的结论。若 (1) 在整个闭外域成立，\(n(x)=x/|x|+O(1/|x|)\)，且内壁 \(\gamma>0\)，取全局 \(Q=0\)，则
\[
 \int_{S^2}|V_\infty|^2\,d\omega+
        \int_{\mathbb R^3\setminus\bar I}
            A(|L_1^+|^2+|L_1^-|^2)\,dx
          \le \int_{\partial I}|V|^2/\gamma\,dS .                    \tag{12}
\]
确实 (11) 在此有精确负的对角项。无穷远处 \(\zeta_y=O(|x|^{-1})\)，对 y 一阶微分仍是此界，故 \(L_1^\pm=O_k(|x|^{-2})\)。大球通量趋于远幅二范数平方。内端 \(M=\tau^2\) 给出所写系数，体项用非负单调极限。

## 六　权的选择

式 (2) 等价于沿任意分段光滑路径对 H 的增量给上界
\[
 H(x_1)-H(x_0)\le
            \int_0^1 A(x)\big(|x'|+n(x)\cdot x'\big)\,dt .          \tag{13}
\]
正向用第二节的局部磨光，反向在可微点取各方向小段。特别可以在 (1) 成立的连通开邻域中，从 \(\partial I\) 的所有点出发，取右侧对终点 x 的下确界作 H。该函数非负，在内壁为零，局部 Lipschitz 由短直线双向估计给出，拼接路径给 (13)。所以若到外壁各点的此下确界至少为 \(\log(2/(1-\sigma))\)，则外端角度条件成立。此时还须检验积分 (6)。此距离不一定对称或严格为正。[实例](spiral-1338.md)使用显式 H，不需要求路径下确界。

## 七　核验范围

[Lean 源码](../../InverseScattering/TwistedRayFlux.lean)核对 (10) 中扭转相消和曲率因式、(7) 的标量不等式、(11) 的单个相邻二次型以及[实例](spiral-1338.md)的权恒等式。Linux 定向构建[日志](../../experiments/devcloud/20261220T193458Z-f2466de1/run.log)、[公理清单](../../experiments/devcloud/20261220T193458Z-f2466de1/lean-axioms.log)及[两份源码哈希](../../experiments/devcloud/20261220T193458Z-f2466de1/source-sha256)已核对。形式化没有覆盖标架求导、无穷级数、Helmholtz 层势、法向极限或实例的整体几何，完整结论是纸笔推导。
