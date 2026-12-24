# 第 1432 轮　铺在整个大曲壳上的室能量与方向谱的最低费用

[基本定理与记号](slab-1432.md) · [长管的不同幂律](cost-1429.md)

## 一　结论

使用基本定理的全部假设及记号，\(dS_y\) 为固定 \(\Sigma\) 上的面积元。定义
\[
 Z_\omega=\{y:-\omega\cdot n(y)>0,\quad
              L(y)(-\omega\cdot n(y))\in\pi\mathbb N_{>0}\}.
\]

1. 若每个方向的 \(Z_\omega\) 面积为零，则
\[
                    (\|\nu\|_{\rm TV}-1)/B\longrightarrow+\infty .
                                                                    \tag{1}
\]
2. 假定 L 光滑，另有对所有 \(\omega\) 一致的面积界
\[
 \left|\{y\in\Sigma:\operatorname{dist}(
 -L(y)\omega\cdot n(y),\pi\mathbb N_{>0})<t\}\right|\le C t^\beta ,
                \qquad 0<t<1,\quad 0<\beta\le1 .                    \tag{2}
\]
则对全部充分大 R、充分小 \(\epsilon\) 有
\[
          \boxed{\quad \|\nu\|_{\rm TV}-1\ \ge\
                c(\epsilon+R^{-1/2})^{-\beta/2} B .\quad}           \tag{3}
\]
例如正高斯曲率且 L 常数时可取 \(\beta=1\)，因为 Gauss 映射的逆面积密度有界，而球面上线性高度的边际密度恒定。实际两壁没有对称、曲率、斜率或面积限制。这里不声称指数最优。

## 二　用一个固定乘子读出整份室能量

令 \(a(\xi)\) 光滑径向，紧支于开单位盘，在[基本稿式 (5)](slab-1432.md)中 \(\{|\xi|\le\tau\}\) 的邻域恒为一。写
\[
 T_b(y)=\int K_{b_y}(x',z')\chi(z')\,d\mu(X')
\]
表示基本稿式 (7) 的压力积分，允许任意在固定紧子盘中横频光滑有界的乘子族。下文无下标的曲面二范数均在固定 \(\Sigma\) 上。则
\[
                c B\le\|T_a\|_2,\qquad \|T_b\|_2\le C_b B.          \tag{4}
\]
上界另有如下带权版本。置
\[
          m_j(y)=\|w\|_{L^2(B_j(Ry))},\qquad
          F(y)=\sum_{j\ge1} j^{-8}m_{j+4}(y).
\]
由 Fubini，\(\|m_j\|_2\le Cj B\)，因为半径 j 的球在 \(R\Sigma\) 上截出的面积至多 \(Cj^2\)。选固定整数 \(J>M+5\)，则 \(\|m_J\|_2\ge c B\)，因每一室点对应脚点附近至少 \(c/R^2\) 的面积可取。故 \(\|F\|_2\le CB\)。基本稿式 (3) 在各整数壳层用单位球覆盖，给出
\[
      \int(1+|X'-Ry|)^{-20}\,(d|\mu|+d|\lambda|)(X')\le C F(y).
                                                                    \tag{5}
\]
核在有效高度范围内快速下降，故 \(|T_b|\le C_b F\)。

若下界不成立，取 \(\|T_a\|_2=o(B)\) 的序列。在
\(\mathcal G=\{F\le C_0m_J,\ m_J>0\}\)
上仍有 \(\int_{\mathcal G}m_J^2\ge c B^2\)，只须 \(C_0\) 固定充分大。又
\[
 \int_\Sigma\sum_{j\ge1} j^{-5} R^2
   \int_{|y'-y|<j/R}|T_a(y')|^2\,dS_{y'}\,dS_y
                  \le C\|T_a\|_2^2=o(B^2).
\]
所以可选好中心 y 使内层和除 \(m_J(y)^2\) 趋零。取 \(m=m_J(y)\)，基本稿 (4) 成立且局部极限 v 非零。对任一有界切向平移 h，在曲面上取中心 \(Ry'=Ry+h+O_h(1/R)\)，标架连续变化。则 \(T_a(y')/m\) 收敛到
\[
                   \int K_a(x-h,0)\partial_z v(x,0)\,dx .
\]
这是基本稿 (8) 的平移形式，按紧集上一致核收敛与一致尾界得到。由好中心的选择，该极限在每个 h 盘上二范数为零。其 Fourier 乘子 \(ia/(2\kappa)\) 在 (5) 所述频支的邻域处处非零，这里频支指基本稿式 (5)。故整个外端导数为零，矛盾。下界得证。

由基本稿 (7)，以下可使用
\[
          B\le C\|G_a\|_2+C_P R^{-P}S,\qquad
             \|G_a\|_2\le C B+C_P R^{-P}S .                         \tag{6}
\]

## 三　乘上竖直传播的正弦

记 \(s_y(\xi)=\sin(L(y)\kappa(\xi))\)。则
\[
       \|T_{as}\|_2=o(B),\qquad
       \|T_{as}\|_2\le C(\epsilon+R^{-1})B\quad\text{若 L 为 Lipschitz}.
                                                                    \tag{7}
\]
在切平面坐标中用如下齐次解测试基本稿式 (2) 的第一式，
\[
  P_y(x,z)=\int\frac{i a(\xi)}{2\kappa}
    e^{-ix\cdot\xi}\sin\!\big(\kappa(z+L(y))\big)\,\frac{d\xi}{(2\pi)^2}.
\]
先乘 z 的光滑截断，在 \([-M-2,2]\) 为一，支于 \((-M-3,3)\)。截断导数与室支集交处必有 \(|x|\ge c\sqrt R\)，因为两端均在参考面的固定宽带内。故交换子作用 w 后所得任意次小量为 \(O_P(R^{-P}B)\)。在 \(|x|\le c\sqrt R\)、截断带内，外端满足 \(|z|\le C(\epsilon+|x|^2/R)\)，内端满足
\[
     |z+L(y)|\le C(\epsilon+|x|^2/R)+\omega_L(C|x|/R),
\]
\(\omega_L\) 为 L 的连续模。这些界直接由管坐标的脚点与切图比较给出。取 c 小使截断在两端为一、\(\chi\) 在外端为一。此处 \(P_y(x,-L(y))=0\)，\(P_y(x,0)=K_{a s_y}(x,0)\)。由两核在有界 z 上的快速下降及法向导数界，配合 (5) 得 (7)。一般连续模可先截去大固定 \(|x|\) 的尾再取极限。被截去的远端背面在同一竖线上也无贡献，因为 P 已截断且 \(T_{as}\) 中有 \(\chi\)。

相同证明允许将 a 换成上述一致光滑的 \(b_y\)。设反例列 \(E/B\) 有界，由基本稿 \(S\le C E\)，则 \(S=O(B)\)。取实光滑函数 \(\psi\)，在 \([-1,1]\) 为一，在 \([-2,2]\) 外为零，\(0\le\psi\le1\)。固定小正 \(\delta\)，将 a 分成
\[
         a\psi(s_y/\delta)+s_y\,b_y,\qquad
        b_y=a(1-\psi(s_y/\delta))/s_y .
\]
第二项对应的 G 在曲面二范数为 \(o_\delta(B)\)。第一项的单方向函数为
\[
   e^{iRy\cdot\omega} a(\omega_T)\mathbf1_{\omega\cdot n<0}
                           \psi(\sin(-L(y)\omega\cdot n)/\delta).
\]
其支集面积随 \(\delta\downarrow0\) 一致趋零。若不然抽取方向收敛子列，用乘子远离掠射及极限方向的面积假设，支集指标几乎处处趋零。对方向前两阶导各除以相应 R 幂次，固定 \(\delta\) 后，导数落在振幅上的贡献为 \(O_\delta(1/R)\)，其余保留同样的支集估计。短弦延拓可将方向径向归一后取值。由基本稿 (6) 以曲面二范数作目标范数，令 R 趋无穷再令 \(\delta\downarrow0\)，得 \(\|G_a\|_2/B\to0\)，违反 (6)，证明 (1)。

## 四　只在单方向一侧作窄带截断

以下证明 (3)。设 L 光滑，满足 (2)。关键在于不对三节的压力核作宽度随 R 变化的截断。只把窄带用在与其配对的单个光滑平面波上。

写 \(s_\omega(y)=\sin(-L(y)\omega\cdot n(y))\)，
\(a_\omega(y)=\mathbf1_{\omega\cdot n<0}a(\omega_T)\)。取 \(\delta\) 小，\(R^{-1/2}\le\delta\)。考虑任意光滑振幅 \(q_\omega\)，支在 \(-\omega\cdot n(y)\ge c_0>0\)，在 y 上有统一的 \(C^1\) 范数界。目标是
\[
 \left|\int_\Sigma G_a(y)e^{-iRy\cdot\omega}q_\omega(y)\,dS_y\right|
 \le C B\left(\delta^{\beta/2}
       +(\epsilon+R^{-1})\delta^{\beta/2-1}
       +R^{-1}\delta^{\beta/2-2}\right)+C_P R^{-P} S .              \tag{8}
\]
常数可依赖 \(c_0\) 及振幅界。换成 \(T_a\) 只花费基本稿 (7) 的误差，含 B 的任意次小项并入第一项。插入 \(\psi(s_\omega/\delta)\) 的部分由 (2)、(4) 和 Cauchy 不等式至多为 \(CB\delta^{\beta/2}\)。因 \(l c_0>0\)，零次正弦零点在该支集上隔开。其余部分可将振幅写为 \(s_\omega h\)，其中
\[
        h=q_\omega(1-\psi(s_\omega/\delta))/s_\omega .
\]
令 \(\nabla_\Sigma\) 表示固定曲面上的导数。按 \(|s_\omega|\) 自 \(\delta\) 起二进分层，(2) 给
\[
          \|h\|_2\le C\delta^{\beta/2-1},\qquad
          \|\nabla_\Sigma h\|_2\le C\delta^{\beta/2-2}.             \tag{9}
\]
换成 \(h T_{as}\) 后，由 (7) 和 (9) 得 (8) 的第二项。所需交换估计为
\[
 \left|\int_\Sigma e^{-iRy\cdot\omega} h(y)
                  (s_\omega(y)T_a(y)-T_{as}(y))\,dS_y\right|
               \le C R^{-1}B\big(\|h\|_2+\|\nabla_\Sigma h\|_2\big).
                                                                    \tag{10}
\]

给出 (10) 的细节。对固定 \(X'=Ry'+t n(y')\) 在真外壁上，\(|t|\le\epsilon\)，先积分 y。核为
\[
 e^{-iRy\cdot\omega}\chi(z')
  \left[s_\omega(y)K_a(x',z')-K_{a s_y}(x',z')\right].
\]
此处 \(x',z'\) 依赖 y。它被 \(C_N(1+R|y-y'|)^{-N}\) 支配，因有效高度有界且 K 凸。按单张曲面参数图内紧支的单位分解切 h，记 \(y'=Y(u),\ y=Y(u+v/R)\)。若 y' 在该片的略大图外，积分为任意次小量。图内冻结在 u，令 \(D Y(u)v\) 在 \(y'\) 的正交切标架中坐标为 \(D_*v\)，面积密度为 \(J(u)=|\det D_*|\)。除去因子 \(R^{-2}e^{-iRy'\cdot\omega}\)，冻结的主项为
\[
 h(y')J(u)\int_{\mathbb R^2} e^{-i v\cdot D_*^T\omega_T}
       [s_\omega(y')K_a(-D_*v,t)-K_{a s_{y'}}(-D_*v,t)]\,dv=0 .
\]
确实 Fourier 反演在 \(\xi=\omega_T\) 取值，该处 \(s_{y'}(\omega_T)=s_\omega(y')\) 对 \(h(y')\ne0\) 成立。这里保留了真实法距 t，无须把 t 的误差再乘上窄带导数。

除 h 外的冻结误差在去掉上述因子后逐 v 至多
\(C_N R^{-1}(1+|v|)^{-N}\)。在 \(|v|\le c\sqrt R\)，
\(x'=-D_*v+O((|v|+|v|^2)/R)\)，
\(z'=t+O((|v|+|v|^2)/R)\)，标架、面积和 L 的变化均为 \(O(|v|/R)\)，相位余项为 \(O(|v|^2/R)\)。取 c 小，核的各阶导保持快速下降。在更远处用原核和冻结核的任意高阶下降。图截断的尾部也在后一区间。故只须控制 h 在物理单位尺度上的局部值和变化。

具体地，将 \(|\mu|\) 按脚点推到图内，记为 \(\sigma_R\)。把参数域分为边长 \(1/R\) 的小方块 Q，则
\[
               \sum_Q \sigma_R(Q)^2\le C R^2 B^2                 \tag{11}
\]
由 (3) 的局部压力估计和有界覆盖得到，这里 (3) 指基本稿。单凭此界不能对任意 \(H^1\) 函数的点值用抽样估计。故冻结 h 时在每个 Q 上**使用局部平均**。为使主项仍为零，先把 h 分解在一组固定小图上，支集连同略大图均满足 \(-\omega\cdot n>c_0/2\)。可按固定细网格分解，常数统一。对每个 Q 采用其平均 \(h_Q\)，若此值非零则整个 Q 上均属向内区。冻结主项中的 \(h(y')\) 以 \(h_Q\) 代替仍为零。

对 \(y'=Y(u), u\in Q\)，令 \(Q_j\) 为 Q 同心放大 \(C(1+j)\) 倍的方块，图截断后的 h 在参数平面上补零。则
\[
 \int_{|v|\le j}|h(Y(u+v/R))-h_Q|\,dv
       \le C(1+j)^3\|\nabla(h\circ Y)\|_{L^2(Q_j)}.
\]
左边代换变量，先减 \(Q_j\) 平均后用 Cauchy 与方块 Poincaré，再用
\(|h_Q-h_{Q_j}|\le R\|h\circ Y-h_{Q_j}\|_{L^2(Q_j)}\) 即得。故把 h 换成 \(h_Q\) 的总代价至多
\[
 C_N R^{-2}\sum_{j\ge1} j^{3-N}\sum_Q
                  \sigma_R(Q)\|\nabla(h\circ Y)\|_{L^2(Q_j)}
                 \le C R^{-1}B\|\nabla(h\circ Y)\|_2 ,
\]
由 (11) 及 \(Q_j\) 的 \(O(j^2)\) 重叠度，取 N 足够大。冻结其余因子的误差至多
\[
         C R^{-3}\sum_Q\sigma_R(Q)|h_Q|
                        \le C R^{-1} B\|h\circ Y\|_2 .
\]
将图及分解相加得 (10)，进而证明 (8)。

## 五　从列估计返回全谱

取 \(\delta=\epsilon+R^{-1/2}\)。对
\[
             F(\omega)=\int_\Sigma G_a(y)
                           e^{-iRy\cdot\omega}\overline{a_\omega(y)}\,dS_y
\]
用 (8)，右端至多 \(C B\delta^{\beta/2}+C_P R^{-P}S\)。取短弦上的径向归一延拓后，对一阶和二阶导分别除 R 和 \(R^2\)，所得仍为同类积分的有限和。振幅只多出 y 的低阶单项式、有界的球面坐标导数及 \(a_\omega\) 的角导数，仍光滑并支在固定向内区。故同一上界对这两个缩放导数也成立。将基本稿 (6) 用于共轭测度得
\[
          \|G_a\|_2^2=\int F\,d\bar g
                   \le C S B\delta^{\beta/2}+C_P R^{-P}S^2.
\]
由 (6) 取 P 充分大，解二次不等式得 \(B\le C S\delta^{\beta/2}\)。最后用基本稿的 \(S\le C E\)，即得 (3)。

此法利用的共振仅是有限个竖直驻波条件。对随位置调节 L 使一固定方向在整片共振的几何，不能由 (2) 直接得到增长速度。对偏离固定宽度剖面的形变、内外不嵌套或任意固定有限尺寸的几何，也没有给出费用下界。
