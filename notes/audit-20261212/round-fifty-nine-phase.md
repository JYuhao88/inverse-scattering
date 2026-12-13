# 第五十九轮　去相位的出射能量、填充体容量与差室体积

[第 45 轮容量下界](round-forty-five-optical.md) · [第 52 轮稀疏直管](round-fifty-two-tube.md) · [第 58 轮定相整场](round-fifty-eight-dual.md)

## 1　一个只检查单侧几何的唯一性定理

固定任意 \(k>0\) 和实单位向量 \(d\)。两障碍物 \(D,O\) 都是三维非空有界连通光滑域，各自外域连通。总场满足外部 Helmholtz 方程与零 Dirichlet 迹，入射为同一束 \(e^{ikd\cdot x}\)，散射修正出射。匹配指全部观察方向的复远场相等。

取 \(D\) 的一个内点为原点，以 \(k\) 乘物理坐标，把入射中共同的常相位除掉。下文实体均已缩放，波数为一，牛顿容量 \(C\) 用 \(C(\overline B_R)=R\) 归一。记 \(\langle\cdot\rangle\) 为球面面积平均，\(\nabla_S\) 为单位球面梯度。

**定理一。** 若一方 \(D\) 有光滑正径向图 \(R(u)\)，且
\[
 \boxed{\quad
 J_d(R)=\left\langle R+4|\nabla_S\sqrt R|^2+
                  R\left|\nabla_S\big((1-d\cdot u)R\big)\right|^2\right\rangle
      \ \le\ 2^{1/3}\pi ,
 \quad}                                                             \tag{1}
\]
则匹配必有 \(D=O\)。这对比较体没有径向性、尺寸或凸性要求。式 (1) 对一个 \(d\) 成立即可。若对 \(d\) 取上确界仍成立，则每个实方向各自一束均可。

* 第 4 节给出长 \(6\)、直径 \(8/5\) 的圆柱沿轴照明时的光滑圆角例。最小包围球半径可超过 \(5/2\)。
* 第 5 节给出包含半径 \(3/2\) 的实心球且最小包围圆柱半径趋于无穷的一族光滑例，每个实方向均通过。故此检验不要求统一的直管约束、容量趋零或逐格容量小。试函数内取一、外取 \(R(u)/r\) 仍给 \(C(\bar D)\le\langle R+4|\nabla_S\sqrt R|^2\rangle\le 2^{1/3}\pi\)，存在总容量上界。
* 第 6 至 8 节去掉对 \(D\) 的径向条件，得到另一组需输入单体物理数据的判据。夹层中两个实相的全部物理质量及其与入射波的相关量进入这些判据。

两条路线均无定相、微分稳定维数、室内谱序或重数假设。它们约束 \(m=2,r=1\) 的实际匹配，但没有证明该分支必满足 (1)。

## 2　任意几何的共同容量门槛

记 \(X_D=\mathbb R^3\setminus\bar D\)，\(U=p+s\) 为 \(D\) 的总场，\(p=e^{id\cdot x}\)。设 \(G\) 为公共外域的无界连通分支，\(K=\mathbb R^3\setminus G\)。它把两个闭体和所有被联合封住的口袋都填入。由 Rellich 引理与唯一延拓，匹配的两个总场在 \(G\) 上相同。每个 \(\partial G\) 点在至少一张物理壁上且不在另一实体内部。故两场从 \(G\) 侧的连续极限均为零，特别是
\[
                        |s|=1\qquad\text{于 }\partial G.                \tag{2}
\]
这没有把 \(G\) 上的相等关系跳过壁面传到有界口袋内。

任取实局部 Lipschitz 相位 \(\psi\)。只要下式右侧有限，就有
\[
            4\pi C(K)\le\int_G|\nabla|s||^2
                    \le \int_G|\nabla(e^{-i\psi}s)|^2.                  \tag{3}
\]
事实上，把 \(|s|\) 在 \(K\) 上补为一。物理外域侧的场在其光滑壁局部有 \(C^1\) 延拓，故每个 \(\partial G\) 点附近的补值函数都是 Lipschitz 的。比较一内一外两点时用连接线段的第一次触边点和 (2)。无穷远 \(O(1/|x|)\) 衰减允许远端截断，能量误差趋零。再乘 \(1+\epsilon\)，作尺度足够小的平滑，就在 \(K\) 的邻域至少为一。令 \(\epsilon\downarrow0\) 得容量不等式，后半用模的梯度不等式。

令 \(Q=\operatorname{int}K\setminus\bar D\)，\(V=|Q|\)。若 \(Q\ne\varnothing\)，则
\[
 \boxed{\quad
 V>2\,\frac{4\pi}{3}\pi^3,\qquad
 C(K)>\left(\frac{3|D|}{4\pi}+2\pi^3\right)^{1/3}.
 \quad}                                                              \tag{4}
\]
确实 \(\partial Q\subset\partial D\cup\partial G\)，\(U\) 在其上为零。即使边界含尖角、相切、隐藏缝线，仍有 \(U\in H^1_0(Q)\)。取值域中的软截断 \((|U|-\epsilon)_+U/|U|\)，在零点置零。它紧支于 \(Q\)，梯度一致受 \(|\nabla U|\) 控制，且在 \(H^1\) 中趋于 \(U\)。最后一步用 Sobolev 梯度在常值集几乎处处为零。实场符号部也可如此处理。

\(U\) 的两个实相在任一开室内独立。否则依唯一延拓，一个实相在 \(X_D\) 全零，与入射实相沿无穷远某列取一且散射项衰减矛盾。取积分为零的非平凡实组合。其正、负两部分在各严格符号开集上的 Dirichlet 商均为一，用这两部分测试方程即可。由 Faber–Krahn 不等式，每个开集体积至少为半径 \(\pi\) 球的体积。若发生等号，等号情形给出零测集意义的球。该符号部零延拓后属于此球的 \(H^1_0\)，故在球内与首径向模态成比例。在一个非空开片，所取实相就是某个中心的 \(\operatorname{sinc}|x-x_0|\) 的非零倍数。这是整解，延拓到 \(X_D\) 又与无穷远实相矛盾。最后用 \(|K|=|D|+V\) 和等容容量不等式得 (4)。

若 \(D\ne O\)，至少对其中一方有非空的 \(Q\)。由上文无论选谁计算式 (3)，都有
\[
                             C(K)>2^{1/3}\pi.                           \tag{5}
\]
单为 (5) 已可用 \(|D|>0\)，不需要 Faber–Krahn 的严格化。

## 3　径向图的精确能量恒等式

在 \(r\ge R(u)\) 令
\[
 w(r,u)=r e^{-ir}s(ru),\qquad
 g(u)=w(R(u),u)=-R\,e^{-i(1-d\cdot u)R}.
\]
对 \(w\) 作球面偏导时保持 \(r\) 不动。Helmholtz 方程等价于
\[
          w_{rr}+2i w_r+r^{-2}\Delta_S w=0.
\]
以 \(2r\overline{w_r}\) 乘方程并取实部，得
\[
 \partial_r\big(r|w_r|^2-r^{-1}|\nabla_S w|^2\big)
 +\operatorname{div}_S\!\left(2r^{-1}\Re(\overline{w_r}\nabla_S w)\right)
 =|w_r|^2+r^{-2}|\nabla_Sw|^2.                                         \tag{6}
\]
出射展开给 \(w=O(1), w_r=O(r^{-2}),\nabla_S w=O(1)\)。积到无穷远时上端通量消失。变量下端 \(R(u)\) 给球面散度项的积分贡献是
\(+2R^{-1}\Re(\overline{w_r}\nabla_S w)\cdot\nabla_S R\)，正号来自对变下限积分作角导。合入径向通量，再用 \(\nabla_S g=\nabla_S w+w_r\nabla_S R\)，得到
\[
 \int_{S^2}\!\int_R^\infty (|w_r|^2+r^{-2}|\nabla_S w|^2)\,dr\,dS_u
 =\int_{S^2}\left[\frac{|\nabla_S g|^2}{R}
       -\left(R+\frac{|\nabla_S R|^2}{R}\right)|w_r(R,u)|^2\right]dS_u .
\]
由于 \(|w_r-w/r|^2=|w_r|^2-\partial_r(|w|^2/r)\) 且 \(|g|=R\)，有
\[
 \boxed{\quad
 \frac1{4\pi}\int_{X_D}|\nabla(e^{-i|x|}s)|^2+
 \left\langle\left(R+\frac{|\nabla_S R|^2}{R}\right)|w_r(R,u)|^2\right\rangle
       =J_d(R).
 \quad}                                                              \tag{7}
\]
这是单体散射的恒等式。式 (3)、(5)、(7) 立即推出定理一。保留第二项还可用实际法导数据进一步缩小必要集合。具体地，
\[
 w_r(R,u)=e^{-iR}\left[R(u\cdot\nu)\,q-(1-i(1-d\cdot u)R)p\right],
 \qquad q=\partial_\nu U ,
\]
其中 \(\nu\) 指实体外法向。这一法导关系只作恒等式说明。

## 4　轴向圆柱的光滑邻域

对正径向图记 \(\delta=|x|-d\cdot x\)。有
\[
 4\pi J_d=\int_{\partial D}\frac{1+\delta^2}{x\cdot\nu}\,dS
        -2\int_D\left(1-\frac{d\cdot x}{|x|}\right)dx .                 \tag{8}
\]
由 \(dS/(x\cdot\nu)=(R+|\nabla_S R|^2/R)dS_u\)，展开式 (1) 后只需对
\(-\tfrac23(1-v)\nabla_S(R^3)\cdot\nabla_S v\) 积分分部，使用 \(v=d\cdot u,\ \Delta_S v=-2v,\ |\nabla_S v|^2=1-v^2\)。三次项除 \((1-v)^2R^3\) 外还剩 \(-\tfrac23(1-v)R^3\)。式 (8) 因此对分片光滑的正 Lipschitz 径向图也成立。

取 \(x=(Y,t),\,t=d\cdot x\)，半径 \(h=4/5\)，两端盘在 \(t=-c,T\)，其中 \(c=47/100,\ T=6-c\)。式 (8) 的体积分项可写为 \(2\int_{\partial D}\delta\,d\cdot\nu\)。两端盘满足 \(\delta^2+2(x\cdot\nu)\delta\,d\cdot\nu=|Y|^2\)，侧壁有 \(d\cdot\nu=0\)。因此
\[
 J_d=3+(h^2/4+h^4/8)(1/c+1/T)
               +(\ell^3-m^3)/12+h^2(\ell-m)/4 ,
\]
\(\ell=\sqrt{c^2+h^2}+c,\ m=\sqrt{T^2+h^2}-T\)。末两项来自侧面的
\(\tfrac12\int_{-c}^T(\sqrt{t^2+h^2}-t)^2dt\)，用括号内的量换元。由
\(\ell<1.4,\ 1/c+1/T<2.31\)，得 \(J_d<3.95<2^{1/3}\pi\)。

在球面上用正光滑径向图一致且强 \(H^1\) 逼近这个 Lipschitz 图。半径有一致正下界和有限上界，故 \(J_d\) 收敛。结论针对满足上述逼近的充分近的光滑圆角体，不额外改变物理壁的光滑假设。

## 5　任意多条极长尖峰

取一个正光滑图 \(R_0\) 及有限多个不同单位方向 \(u_j\)。对大 \(L\)，在它们周围取不交的角半径 \(L^{-2}\) 的球冠。以 \(\rho\) 表示到球冠中心的球面距离，取
\[
 \chi_j=\chi\!\left(\frac{\log(L^{-2}/\rho)}{L^4}\right),\qquad
 R_L^{3/2}=R_0^{3/2}+L^{3/2}\sum_j\chi_j .
\]
这里 \(\chi\) 光滑，值在 \([0,1]\)，于 \((-\infty,0]\) 为零，于 \([1,\infty)\) 为一。中心处补一。极坐标积分给 \(\int|\nabla_S\chi_j|^2=O(L^{-4})\)。所以 \(R_L\) 光滑且不小于 \(R_0\)，在指定射线上至少为 \(L\)。在球冠并集上
\[
 \int R_L^3=O(L^{-1}),\qquad
 \int |\nabla_S(R_L^{3/2})|^2=O(L^{-1}).
\]
下界 \(R_L\ge\min R_0>0\) 控制 \(\sqrt{R_L}\) 的导数。最后一项
\(R_L|\nabla_S((1-d\cdot u)R_L)|^2\) 受
\(C(R_L^3+|\nabla_S(R_L^{3/2})|^2)\) 控制，常数独立于 \(d\)。
故 \(J_d(R_L)\to J_d(R_0)\) 对全部实方向一致。

取 \(R_0=3/2\)，则 \(J_d(R_0)=R_0+2R_0^3/3=15/4\)。在六个带正负号的坐标轴方向同时加尖峰，任意包围圆柱半径至少为 \(L\sqrt{2/3}\)。这是因为圆柱轴对三个坐标向量中至少一个的内积绝对值不超过 \(1/\sqrt 3\)，相应两个相反尖峰投影后的间距至少为 \(2L\sqrt{2/3}\)。这些体是连通光滑的，外域连通，且无需对比较体作限制。

## 6　一般实体的出射能量预算

这部分不设径向图。令 \(\nu\) 为 \(D\) 的实体外法向，
\(q=\partial_\nu U,\ j=\Im(\bar s\nabla s)\)，以
\(s(r\omega)=e^{ir}A(\omega)/r+O(r^{-2})\) 归一散射远场。球面积分在本节起不取平均。设实向量 \(|a|\le1\)，\(L=\bar D\) 或 \(K\)，写 \(h_L(v)=\max_{y\in L}v\cdot y\)。定义单侧量
\[
 \begin{split}
 B(a,L)={}&2\int_{S^2}h_L(\omega-a)|A|^2\,dS_\omega-8\pi\Re A(d)\\
          &-\int_{\partial D}(x\cdot\nu)|q|^2\,dS+
                  2\int_{\partial D}((a-d)\cdot x)\,j\cdot\nu\,dS .
 \end{split}                                                          \tag{9}
\]
墙上 \(j\cdot\nu=d\cdot\nu-\Im(\bar p q)\)。\(B(a,\bar D)\) 只需一个参考体的数据。\(B(a,K)\) 另外需要填充并的支撑函数，第 8 节给出不需要知道 \(K\) 的推论。

**定理二。** 任意不同匹配在每一方同时满足
\[
 \begin{split}
 B(a,\bar D)&\ge 4\pi C(K),\\
 B(a,K)&\ge 4\pi C(K)+2M+2b(V-2\Re I),\\
 b&=1-a\cdot d,\qquad M=\int_Q|U|^2,\qquad I=\int_Q\bar p U .
 \end{split}                                                          \tag{10}
\]
若 \(D\Subset O\)，则 \(Q\) 就是整个夹层。取 \(a=d\)，等式中的差室代价为 \(2M\)，物理场从未另乘任意幅度。取 \(a=0\)，只要 \(Q\ne\varnothing\)，差室代价严格超过 \(V\)。

为证 (10)，取相位
\[
                  \psi(x)=\min_{y\in L}(a\cdot y+|x-y|).
\]
它全局 1-Lipschitz，在 \(L\) 为 \(a\cdot x\)。在 \(L\) 外的每个可微点，最小化所取的圆锥函数均由上触及 \(\psi\)，所以 \(|\nabla\psi|=1\) 几乎处处成立于该外部。远处一致有
\(\psi(r\omega)=r-h_L(\omega-a)+O(1/r)\)。

用实向量场
\[
 Z=2\Re\big[(x\cdot\nabla\bar s+\bar s+i\psi\bar s)\nabla s\big]
                               -x(|\nabla s|^2-|s|^2).
\]
因 \(\operatorname{div}j=0\)，有
\[
 \operatorname{div} Z
 =|\nabla s|^2+|s|^2-2\nabla\psi\cdot j
 =|\nabla(e^{-i\psi}s)|^2+(1-|\nabla\psi|^2)|s|^2\ge0 .                   \tag{11}
\]
在物理截断外域使用散度定理，局部 Lipschitz 正则性已足够。半径 \(r\) 的外球上，
\[
 Z\cdot\omega=
 r|\partial_rs-is|^2-r|\nabla_{\tan}s|^2+2\Re(\bar s\partial_rs)
                         +2(r-\psi)j\cdot\omega ,
\]
其中 \(\nabla_{\tan}\) 已带 \(1/r\)。前三项的积分由出射渐近趋零，末项给 (9) 的首项。物理壁上
\(s=-p,\ \nabla s=q\nu-idp\)。先以 \(\psi=d\cdot x\) 计算，混合导数项抵消，\(Z\cdot\nu=(x\cdot\nu)|q|^2-2\Re(\bar p q)\)。改用真实 \(\psi\) 时还要减 \(2((a-d)\cdot x)j\cdot\nu\)。将 \(U\) 向实体内补零并用自由空间出射核得到
\[
 s(x)=-\int_{\partial D}\frac{e^{i|x-y|}}{4\pi |x-y|}q(y)\,dS_y,
 \qquad \int_{\partial D}\bar p q=-4\pi A(d).
\]
外域的内边界取向为 \(-\nu\)。故 \(\int_{X_D}\operatorname{div}Z=B(a,L)\)，由 (3) 和 (11) 得 (10) 的第一行。

若 \(L=K\)，差室 \(Q\) 上 \(\nabla\psi=a\)。由第 2 节的 \(H^1_0(Q)\) 结论，弱方程分别以 \(U\)、\(x_jU\) 测试，后者取虚部。零迹分部积分给
\[
 \int_Q|\nabla U|^2=M,\qquad \int_Q\bar U\nabla U=0,\qquad
 \int_Q\bar p\nabla U=id I .
\]
于是
\[
 \int_Q j=d(V-2\Re I),\qquad
 \int_Q(|\nabla s|^2+|s|^2)=2M+2(V-2\Re I).
\]
代入 (11) 给出精确的差室代价。除去零测的两张墙，\(X_D\) 余下部分就是 \(G\)，再用 (3) 得 (10)。

## 7　双相与三列梯度一起投影

设 \(Q\ne\varnothing\)。定义
\[
 T_{ij}=\frac{1}{M}\int_Q\partial_iU\,\overline{\partial_jU},\qquad
 \beta=\frac{1}{1+d^{\mathsf T}T^{-1}d}.
\]
对补零的 \(U\) 使用 Plancherel，得 \(T\) 是实对称矩阵。没有非零实方向的导数可以恒为零，否则傅里叶变换支在平面上，与非零的 \(L^2\) 函数矛盾。故 \(T>0\)，且能量恒等式给 \(\operatorname{tr}T=1\)。

把 \(p\) 投影到 \(U\) 和三列偏导数的复张成空间，前者与后三者正交。由第 6 节末的分部积分及 Gram 矩阵的 Bessel 不等式，
\[
 V\ge \frac{|I|^2}{M}(1+d^{\mathsf T}T^{-1}d).
\]
记 \(\mu=\lambda_1(\pi_{d^\perp}Q)\) 为 \(Q\) 在垂直于 \(d\) 的平面上的开投影的第一 Dirichlet 特征值。对 \(Q\) 中光滑紧支逼近先逐横截面用投影域的 Dirichlet 不等式，再传极限，得 \(d^{\mathsf T}Td\le1-\mu\)。故
\[
       \beta\le\frac{1-\mu}{2-\mu}<\frac12 .
\]
所以实际差室必付
\[
 2M+2b(V-2\Re I)
 \ge 2(\sqrt M-b\sqrt{\beta V})^2+2b(1-b\beta)V .                      \tag{12}
\]
展开时 \(b^2\beta V\) 抵消，故用 \((1-\mu)/(2-\mu)\) 替换 \(\beta\) 仍成立。对于 \(a=0\) 右侧至少为 \(2V/(2-\mu)>V\)。对于 \(a=-d\) 仍至少为 \(4\mu V/(2-\mu)>0\)。不需要把两个实相取成等范数，也不需要远场经过常相位后具有反足对称性。

## 8　只检查参考体的后验判据与适用边界

令
\[
     S=\frac{1}{4\pi}\int_{\partial D}|q|,\qquad
     R_*=\left(\frac{3|D|}{4\pi}+2\pi^3\right)^{1/3},\qquad
     V_*=2\frac{4\pi}{3}\pi^3 .
\]
由 (2) 与单层表示，\(\partial G\) 到 \(\bar D\) 的距离至多 \(S\)。支持点可取在 \(\partial G\)，所以
\(h_K(v)\le h_{\bar D}(v)+S|v|\)。任何使 \(Q\) 非空的同测体均须满足
\[
 \begin{split}
 B(a,\bar D)&>4\pi R_*\qquad(|a|\le1),\\
 B(0,\bar D)+2S\int_{S^2}|A|^2\,dS&>4\pi R_*+V_* .
 \end{split}                                                         \tag{13}
\]
如果有一条失败，且 \(\lambda_2(D)>1\)（按重数），就已排除全部不同匹配体。因为若 \(Q\) 为空，\(O\subset D\)。若不同，交换两体，另一侧的非空差室在 \(D\) 里，两个实际实相补零后给出 \(D\) 上 Rayleigh 商恒为一的二维空间，矛盾。另由 (5) 可知，只要某个 \(B(a,\bar D)\le4\pi\,2^{1/3}\pi\)，甚至不需检查 \(\lambda_2(D)\)。

**反驳检查。** 任意几何的式 (10) 包含 \(x\cdot\nu\) 可能变号的壁项，不能在非星形体上把这项直接丢掉。式 (1) 明确要求正光滑径向图。即使是半径 \(2\) 的球也有 \(J_d=2+16/3\)，这条充分条件会失效。较大幅度的真实散射、较强俘获或大面积差室并未被一般性排除。估计靠整体能量给出严格禁区，没有证明原题的一般唯一性，也没有构造反例。

**后续纸笔补充。** 上述 \(\lambda_2(D)>1\) 可放宽为 \(\lambda_2(D)\ge1\)。在等号情形，从二维空间取非零列正交于第一特征函数。它的商达到第二特征值，按谱展开必为特征函数，却在非空开集 \(O\) 上为零，违反唯一延拓。此等号加强未送审。

## 9　核验记录

* [定理一独立自足提案](../../experiments/danus/signed-runs/round59-phase-geometry/proposal.json)有[本地文字审稿](../../experiments/danus/signed-runs/round59-phase-geometry/gateway-error/verification.json)及[网关回执](../../experiments/danus/signed-runs/round59-phase-geometry/gateway-error/receipt.json)。
* [定理二独立自足提案](../../experiments/danus/signed-runs/round59-phase/proposal.json)保留[首次文字审稿](../../experiments/danus/signed-runs/round59-phase/gateway-error/verification.json)、[首次回执](../../experiments/danus/signed-runs/round59-phase/gateway-error/receipt.json)、[原文第二次文字审稿](../../experiments/danus/signed-runs/round59-phase/gateway-error-2/verification.json)和[第二次回执](../../experiments/danus/signed-runs/round59-phase/gateway-error-2/receipt.json)。

三次运行写出的本地文字判定均为 `correct`。原生核验进程日志均出现提示被标记的信息，服务返回 HTTP 500，故均无有效入图回执。以上为书面证明与 AI 文字复查，未计作 Danus 已接受事实，未作整体 Lean 内核核验。[局部代数核验](../../InverseScattering/CubicTransport.lean)仅覆盖其中变下端通量的平方展开。
