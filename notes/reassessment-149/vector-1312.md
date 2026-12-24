# 第 1312 轮　两张真壁的完整复压力迹与向量调和延拓

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1069 可达交线](front-1069.md) · [1141 差室](transfer-1141.md) · [同轮 Pauli 次解](pauli-1312.md)

纸笔稿，待独立复核。原题同测反设下，以下检验同时适用于严格嵌套 N 和互不包含 X。它把相位不同的各处压力按原来的复数一起取迹，零点允许任意分布。只给固定对的必要条件。

## 一　按室和按两件整壁的检验

设两件不同而同测。记 \(X_i=\mathbb R^3\setminus\overline D_i\)，G 为公共外域的无界分支。取
\[
             Q_i=X_i\setminus\overline G.
\]
令 W 逐个取非空 \(Q_i\) 的各连通分量，\(U=U_i|_W\) 为该件真实总场的限制。N 只有内件的外域给出一间壳。X 在隐藏口袋若有两份流体，则各自用各自的场。

以 **W 的外法向** n 定义
\[
 H=\operatorname{div}_{\partial W}n,\qquad q=\partial_nU,\qquad
 g=\frac{q\,n}{\sqrt{|q|}},\qquad
 B=\frac{|\Im(\bar q\,\nabla_{\partial W}q)|}{|q|}.
\]
在零压处置 \(g=0,\ B=0\)。于是 \(B=b_*|q|\) 为 [Pauli 稿](pauli-1312.md) 的相位代价，且 \(B\le|\nabla_{\partial W}q|\)。设 \(Z\) 为在 W 内逐分量调和、迹为复三向量 g 的有限能量延拓，定义
\[
 \mathcal D_W(g)=\int_W|\nabla Z|^2,\qquad
 \mathcal C_W(g)=\int_W\big(|\operatorname{curl} Z|^2+|\operatorname{div} Z|^2\big),
 \qquad M_W=\int_{\partial W}(x\cdot n)|q|^2.
\]
这里 \(|\nabla Z|^2\) 取全部分量的一阶偏导模方之和。则此延拓存在唯一，且
\[
 M_W=2k^2\int_W |U|^2>0,\qquad
 \mathcal C_W(g)=\mathcal D_W(g)+\int_{\partial W}H|q|>0,                 \tag{1}
\]
\[
 \boxed{\displaystyle
 \mathcal C_W(g)+\frac12\int_{\partial W}(H|q|+B)
       =\mathcal D_W(g)+\frac12\int_{\partial W}(3H|q|+B)
       < k^2\sqrt{|W|M_W}.}                                            \tag{2}
\]
所有界面只取二维面积积分。两式都不要求星形，H 是两个主曲率之和，可以变号。这里的 \(\mathcal D_W\) 等于给定迹的最小 Dirichlet 能量，控制整组面之间的半阶迹差。它对整体乘同一单位复数不变，不允许分片各选最优相位来定义原来的 g。

明确写成**两件全壁**的式子。取实体外法向 \(\nu_i\)，写 \(H_i=\operatorname{div}_{\partial D_i}\nu_i,\ q_i=\partial_{\nu_i}U_i\)，由 \(q_i\) 定义 \(B_i\) 同上。记 \(\epsilon_i\) 在公开开片取 \(+1\)，隐藏开片取 \(-1\)。于是令
\[
 \mathcal V=\sum_W |W|,\qquad
 \mathcal M=\sum_i\int_{\partial D_i}\epsilon_i (x\cdot\nu_i)|q_i|^2 ,
\]
必有
\[
 \boxed{\displaystyle
 \sum_W\mathcal C_W(g)+\frac12\sum_i\int_{\partial D_i}
                  (\epsilon_i H_i|q_i|+B_i)
       < k^2\sum_W\sqrt{|W|M_W}\ \le\ k^2\sqrt{\mathcal V\mathcal M}.}    \tag{3}
\]
事实上每个隐藏开片为本件室的壁，此时 \(n=-\nu_i,q=-q_i\)。每个公开开片是另一件室的壁，在该处用 G 的等场及另一件的解析延拓，得 \(n=\nu_i,q=q_i\)。故 g 两处都是 \(q_i\nu_i/\sqrt{|q_i|}\)，H 则带 \(\epsilon_i\)。[1069 §一](front-1069.md) 排除可达相切和重片，[1141 §一](transfer-1141.md) 给出这样的分面，有限条公开交棱外每件整壁各出现一次。隐藏接触不使同一室中出现两张相贴壁。因而 \(\mathcal M=\sum_W M_W\)，(2) 求和即 (3)。在 N 中 \(\epsilon_i\) 对外件全为正、对内件全为负。

## 二　次解在每个真实开集都有严格余量

沿用 [Pauli 稿 §二、三、六](pauli-1312.md) 的局部结论。对任意一件真实外域总场 U 记
\[
\begin{split}
 &j=\Im(\bar U\nabla U),\quad
 N=-\operatorname{curl} j-2k j,\quad L=|\nabla U|^2+k^2|U|^2,\\
 &R=\|\sigma\cdot\nabla U-ikUI_2\|_{\rm op}=\sqrt{L+|N|},\qquad
 v=\sqrt R,\quad\mu=k^2/3,\quad \eta=(\Delta+\mu)v\ge0 .
\end{split}
\]
R 是光滑矩阵的算子范数，局部 Lipschitz 至真壁，且 \(\sqrt L\le R\le\sqrt{2L}\)。v 连续且局部属 \(H^1\)，\(\eta\) 为正 Radon 测度。由该稿式 (9) 的逐点计算，在任何非空外域开集 T 有
\[
       2\int_T v\,d\eta \ \ge\
       \int_{T\cap\{N\ne0\}}\frac{|N|}{2R}
                  \left|\nabla \frac N{|N|}\right|^2\,dx
                  \ >\ 0 .                                           \tag{4}
\]
核实严格号。N 在真外域实解析，远处 \(N=-2k^2d+O(1/|x|)\)，因为出射散射场及其前两阶导均为 \(O(1/|x|)\)。故 T 内有 \(N\ne0\) 的小球。若右端积分为零，在该球 \(N/|N|\) 为常单位矢量 \(\beta\)，从而 \(N\times\beta=0\) 延到整个连通真外域。在这件自己的真壁，按材料外法向 \(\nu\) 和真压力 \(q_0\)，有
\[
            \partial_\nu N=-2\nu\times\Im(\bar q_0\nabla_{\partial D}q_0).
\]
右端非零的点稠密。否则在一开片上，先由 Cauchy 唯一性知 \(q_0\) 不会处处为零，再缩到一张非零小片，压力相位局部恒定会使一份非平凡实投影有零 Cauchy 数据，违背入射平面波的远处行相。故 \(\beta\) 切于稠密点，进而处处切于闭壁，违反 \(\beta\cdot x\) 的极值。此证不要求 W 具有任何指定法向分布，也不需要穿过内部零集延拓单位方向。

## 三　横交室的弱边界公式

各室 W 为有界 Lipschitz 域，局部是光滑半空间或横截楔，只有有限条光滑棱。W 的个数有限，例如可用有限个这样的边界小盒覆盖所有界面，每盒只见本侧的一个局部连通室。U 光滑至该室闭包，在整壁零迹，沿棱按本件真外域一侧的光滑性理解。实部、虚部分别按零迹分部及 Rellich 乘子分部，得到
\[
 \int_W|\nabla U|^2=k^2\int_W|U|^2,\qquad
                     \int_W L=M_W .
\]
第二个等式用向量场
\(2\Re((x\cdot\nabla\bar U)\nabla U)+x(k^2|U|^2-|\nabla U|^2)\)。
棱管口面积随管径趋零，梯度有界，因而没有棱项。真实场不可能在开集恒零，得到 (1) 的第一部分。

在每个室内有分布式
\[
              \tfrac12\Delta R=|\nabla v|^2-\mu R+v\eta .
\]
在开面上从 W 内部取单侧外法导，据 [Pauli 稿式 (5)](pauli-1312.md)
\(\partial_n R=-H|q|-B\) 几乎处处。零压处只需沿面切导几乎处处也为零。为在有棱情形积分，先以离棱距离作光滑单调截断 \(\zeta_\delta\)，在半径 \(\delta\) 管内为零，\(2\delta\) 管外为一，梯度界 \(C/\delta\)。无棱则取一。再乘到壁内距在 \([\varepsilon,2\varepsilon]\) 线性由零升至一的截断。固定 \(\delta\)，先令 \(\varepsilon\downarrow0\)。所保留的法管均光滑，法管 Jacobian 为 \(1+O_\delta(\varepsilon)\)。乘 \(\zeta_\delta\) 的法距差商由 R 的 Lipschitz 界支配，得到
\[
 \int_W\zeta_\delta|\nabla v|^2+\int_W\zeta_\delta v\,d\eta
 =\mu\int_W\zeta_\delta R-\frac12\int_{\partial W}\zeta_\delta(H|q|+B)
                          -\frac12\int_W\nabla\zeta_\delta\cdot\nabla R .
\]
这里正项可先用单调收敛，截断本身由内紧支磨光作测试。最后一项绝对值 \(O(\delta)\)，因棱管体积 \(O(\delta^2)\)。再令 \(\delta\downarrow0\) 得 \(v\in H^1(W)\) 及
\[
       \int_W|\nabla v|^2+\int_W v\,d\eta
             =\mu\int_W R-\frac12\int_{\partial W}(H|q|+B).             \tag{5}
\]
这里 \(\int_W v\,d\eta>0\) 由 (4) 得到。

## 四　用三个偏导保留复相位

记 \(P=|\nabla U|^2,\ r_\varepsilon=R+\varepsilon,\ F_\varepsilon=\nabla U/\sqrt{r_\varepsilon}\)。各一阶偏导仍满足 Helmholtz，故
\[
 |\nabla F_\varepsilon|^2
       =\frac12\operatorname{div}\!\left(\frac{\nabla P}{r_\varepsilon}\right)
            +\frac{k^2P}{r_\varepsilon}
            +\frac{P|\nabla R|^2}{4r_\varepsilon^3}.                         \tag{6}
\]
事实上 \(\Delta P=2|\nabla^2 U|^2-2k^2P\)，而展开左边给出的混合项为
\(-\nabla P\cdot\nabla R/(2r_\varepsilon^2)\)。固定 \(\varepsilon>0\) 时用 Lipschitz 弱导即可，对 R 无二阶正则性要求。由 \(U=0,\ \partial_{nn}U=-Hq\)，开面上
\(\partial_nP=-2H|q|^2,\ R=|q|\)。
故 (6) 的散度积分趋于 \(-\int_{\partial W}H|q|\)，棱无面积且零压处无奇性。末项由 \(P\le R^2,\ \nabla R=2v\nabla v\) 控制在 \(|\nabla v|^2\) 以内。又 \(P/r_\varepsilon\le R\)。因此 \(F_\varepsilon\) 在 \(H^1(W;\mathbb C^3)\) 有界，极限
\[
                         F=\frac{\nabla U}{\sqrt R}
\]
在 \(R=0\) 处取零，连续至闭室。收敛亦一致，例如在 \(R\le a\) 上两者的模均至多 \(\sqrt a\)，在 \(R\ge a>0\) 上分母一致收敛。故 F 有所称的迹 g，特别是 \(g\in H^{1/2}(\partial W;\mathbb C^3)\)，跨棱也是同一个迹。求调和延拓即给 Z。用弱下半连续性及最小能量性质，
\[
 \mathcal D_W(g)\le \int_W|\nabla F|^2
       \le -\int_{\partial W}H|q|+k^2\int_W P/R+\int_W|\nabla v|^2.
\]
零分母处比值按零计。代入 (5) 得保留余项的估计
\[
 \mathcal D_W(g)+\frac12\int_{\partial W}(3H|q|+B)
                     +\int_W v\,d\eta
           \ \le\ k^2\int_W(P/R+R/3).                                 \tag{7}
\]

最后要同时处理 \(P/R\) 与 \(R/3\)。在 \(L>0\) 处写 \(a=P/L\in[0,1],\ t=R/\sqrt L\in[1,\sqrt2]\)。对固定 t，函数 \(a\mapsto(a/t+t/3)^2\) 为凸，端值依次不超过 \(2/9,16/9\)，因 \(1/t+t/3\) 在此区间递减。因此
\[
 \left(\frac PR+\frac R3\right)^2
    \le\frac{16P+2k^2|U|^2}{9},\qquad
 \int_W\left(\frac PR+\frac R3\right)^2
    \le 2k^2\int_W |U|^2=M_W .
\]
于是 (7) 右端至多 \(k^2\sqrt{|W|M_W}\)，没有再乘 \(\sqrt2\) 的因子。结合 (4) 得 (2) 的严格上界。

## 五　调和向量项的恒等式及其严格正性

对任一至闭室光滑、在各壁片纯法向的复向量场 Y，直接分部得
\[
 \int_W\big(|\operatorname{curl}Y|^2+|\operatorname{div}Y|^2-|\nabla Y|^2\big)
   =\Re\int_{\partial W}\Big((\bar Y\cdot n)\operatorname{div}Y
                         -\sum_{i,j} n_i\bar Y_j\partial_jY_i\Big)
   =\int_{\partial W}H|Y|^2 .                                         \tag{8}
\]
确实边界上 \(Y=(Y\cdot n)n\)，切向两导数在相应切向量上的投影之和为 \(H(Y\cdot n)\)。这里在室内作散度积分，未沿壁分部，故无棱项。

为取 \(Y=Z\)，先注意 \(F_\varepsilon\to F\) 甚至强收敛于 \(H^1(W)\)。因为
\[
        F_\varepsilon=\frac v{\sqrt{v^2+\varepsilon}}F,\qquad |F|\le v .
\]
乘子趋于一于 \(v>0\)，零集上 F 的弱导几乎处处为零。乘子求导后乘 F 的模至多
\(\varepsilon v(v^2+\varepsilon)^{-3/2}|\nabla v|\)，由 \(|\nabla v|\) 支配且逐点趋零。于是强收敛成立。对每个固定 \(\varepsilon\)，将标量 \(r_\varepsilon^{-1/2}\) 在 \(H^1(W)\) 中以光滑函数逼近，乘上光滑至壁的 \(\nabla U\)，得到仍为纯法向迹的光滑近似。再加上趋向 \(Z-F\in H^1_0(W)\) 的紧支光滑向量场，作对角选取就给出 Z 的强 \(H^1\) 近似。迹在边界二范数中收敛，H 分片有界，故 (8) 取极限给 (1) 的等式。

若 \(\mathcal C_W(g)=0\)，则 Z 无旋无散。在 W 外把 Z 补零，因迹纯法向，所得全空间场仍分布无旋。故它是某个复势 \(\phi\) 的梯度。这里也可先在全空间磨光补零场，取普通线积分势，在一个固定球减去均值后用 Poincaré 不等式逐球取得局部 \(H^1\) 势。Z 有界，因为每个实分量的迹有界，对调和解用超出上下界的截断作零迹测试即得。因此 \(\phi\) 有局部 Lipschitz 代表。在 W 内它调和，在 \(\mathbb R^3\setminus W\) 上局部常值，后一点由外部零梯度和 Lipschitz 边界小盒中的连通外侧、势的连续性得到。

X 时 \(\mathbb R^3\setminus Q_i=\overline D_i\cup\overline G\) 连通。确实公开交圈非空，两闭集均连通且在该圈上交会。也可直接论证后一交会。若 \(\overline D_i\cap\overline G=\varnothing\)，则 \(\partial G\) 整个位于另一件真壁，G 在另一件连通外域中既开又闭，只能是其整个外域，导致包含。对任一分室 W，其补集为上面连通闭集与其余分室闭包的并，每个闭包均碰到原闭集，故补集也连通。于是 \(\phi\) 在整个室壁为同一常数，室内也为常数。Z 为零，与真压力不可能在开片恒零矛盾。

N 时壳的补集有内、外两个连通分量。故 \(\phi\) 在壳内是常数加一份复常数乘取内壁值一、外壁值零的实调和函数。这样 g 在整壁均为同一常相位乘实向量。由 \(q=|g|(g\cdot n)\)，压力也有同样性质，与任一开片上的真压力相位不可能恒定于同一实直线矛盾。这就证完 (1) 的严格正性。

式 (2) 的几何项仍可能为负，式 (1) 本身没有给出能压倒所有负曲率贡献的统一下界。没有证明一般不同两件必然违反 (2) 或 (3)，也没有把抽象室模通过这些检验解释为物理匹配。
