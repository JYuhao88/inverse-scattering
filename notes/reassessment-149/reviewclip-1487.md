# 第 1487 轮　截断与投影的反查，有限次壁压量不能代替逐点控制

[截断](clip-1486.md) · [临界网](projection-1486.md) · [主帽压力](flux-1485.md) · [混合应力](boundary-1484.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**内部反查与局部反模型，待复核。** 没有发现两稿主要结论的致命缺口。下文还给出另一种网。即使主压的负一阶误差指数小，第二列的绝对 Newton 势、总变差和每个固定有限 p 的壁压 \(L^p\) 都指数小，也不能仅凭这些条件和正容量得到宏观场衰减。该例的第二列壁压上确界保持在常量级，真实混合应力也不小。

## 一　两稿反查

1. [截断稿](clip-1486.md) 第一节中，独占公开点的一侧梯度连续性由各次真实场给出。公开共同点的全零梯度用 [1007 §一](common-1007.md) 的局部同向重合片开闭论证，而非仅用共同荷总变差零。固定每次几何后，在紧内球中取严格大于逐点界的阈值，截断支集确实与壁分开。这点对直接测试 \(\partial_j v\) 必不可少。由 \(fD=D^2+\delta|D|\) 及 \(\nabla f\cdot\nabla D=|\nabla D|^2\) 得其 (3)。以 h 的导数作交叉分部不用声明原补零 v 有全空间二阶弱导数。容量与绝对值对偶均可先留裕量再光滑逼近。
2. 复核 [Shen–Zhuge 预印本原文](https://arxiv.org/pdf/2611.29500) 的 (1.1)、引理 3.1、推论 4.5 及 (5.1)。其倍增量是整球和半球半径的梯度上确界比的对数。非空临界点、非平凡函数和归一化条件在减去指定仿射函数后全部满足。对数正则化的 Laplace 负部在四分之三球内确由同一个 \(L^1\) 函数支配。截断能量法用非负测试把负部上界转为内缩球上的总变差上界。将三维取样集乘区间后，对任一四维容量试验逐切片作三维试验即给所需下界。没有反用临界集面积控制。
3. [临界网稿](projection-1486.md) 第二节选择的径向零面与经纬零线保证线上至少两个分离因子同时为零。纬线变换后振荡项与 \(N^2\) 一致可比。角胞上的对数由极坐标径向积分得到，随后相对厚度 \(\delta\) 的径向平均才产生 \(R/(N^2\delta)\)。在固定大 A、\(N\asymp A\sqrt R\) 的版本须先选 A 使 \(\delta\) 足够小，原稿已注明。取 \(a=e^{-R}\) 的微管后，位势差的正屏障给 \(O(a^2)\)，局部缩放到 a 再求导恰好有 \(O(a)\)，管数不进入点态界。末节 Newton 势宜按微管块逐项相加，每块面积测度势 \(O(a)\)，再乘 \(O(a)\) 的斜率和 \(O(N^2/a)\) 的块数。这里没有利用交叉壁的另一侧数值。

## 二　另一种局部真零迹网

用临界网稿的球、中心 \(p=(1,1,0)/\sqrt2\)、小球 \(O'\Subset O\) 和记号
\[
  L=\Delta+\rho^2,\quad Y=j_2(\rho r)X_1 X_2/r^2,\quad
  U=1_B Y,\qquad LU=\sigma\,dS_{\partial B},\quad
                   \sigma=-\partial_rY\ge c>0\quad\text{于 }O.
\]
要求 O 足够小使零边界型强制，且 \(Y>0\) 在 \(B\cap O\)。取
\[
            a=e^{-R},\qquad N=\lfloor e^{R/2}\rfloor,\qquad
                       d=1/N,\qquad R\to\infty .
\]
可取光滑连通闭材料 \(K\Subset B\)，补集连通。存在两份实场 u,v，向 K 补零，均在 \(O\setminus K\) 内解真实齐次 Helmholtz 方程，在同一实际材料表面精确零迹，满足
\[
 \begin{split}
 &\mu=Lu\ge0,\qquad
   \|u-U\|_{H^1(O)}+\|\mu-\sigma dS_{\partial B}\|_{H^{-1}(O)}
                                                  \le C\sqrt{Rd},\\
 &\operatorname{cap}_3(K\cap\overline{O'})\ge c,\qquad
    \sup_{\dim P=2}|\operatorname{proj}_P K|+|\partial K|
                                                   \le C Na,\\
 &\|v-Y\|_{L^\infty(O)}\le C a,\qquad
                      \|v-Y\|_{H^1(O)}\le C\sqrt N\,a,\\
 &\|\partial_\nu v\|_{L^p(\partial K\cap O')}
                    \le C(Na)^{1/p}\quad(1\le p<\infty),\\
 &\sup_X\int_{\partial K\cap O'}\frac{|\partial_\nu v(Z)|}{|X-Z|}\,dS_Z
                                      \le C(aR+Na).
 \end{split}                                                        \tag{1}
\]
\(\nu\) 指向流体。特别 v 不趋零，即便固定内球内的正容量和主压负阶逼近都成立。这里的第二列解析背景 Y 有**简单**球面零；与临界网稿使用相交临界线的目的不同。

在 \(r=1-20a\) 的固定球坐标小矩形内作网距 d 的经纬网，覆盖 O 的角投影并有固定余量。没有径向支路。用临界网稿的直管和顶点球模板统一磨圆，所得 K 包含中心图半径 \(c a\) 的管，并在图的 \(10a\) 邻域内。管和球外皮连通，闭面分离给材料及外域连通。线长 \(O(N)\)，顶点 \(O(N^2)\)，故覆盖所需半径 \(Ca\) 的球不超过 \(C N/a\)，且真壁在尺度 \(c a\) 有统一缩放图。这给面积及投影上界。

## 三　主压和容量

对任意零延拓的 \(\zeta\in H^1_0(O\setminus K)\)，有
\[
                  \int_{S\cap O}|\zeta|^2
                          \le C R d \int_O |\nabla\zeta|^2 .          \tag{2}
\]
先取紧支光滑测试。固定经度，只用纬线。在坐标 \((\theta,r)\) 中，以各纬线和 \(r=1-20a\) 的交点为心作边长可比 d 的小矩形，覆盖 \(r=1\) 处所需纬度范围，重数一致有界。中心半径 \(ca\) 盘全在 K。沿平面射线由该盘积分并用 Cauchy–Schwarz，给每矩形 P
\[
        \int_P|\zeta|^2\le C d^2\log(Cd/a)\int_P|\nabla_{\theta,r}\zeta|^2 .
\]
再沿 r 用一维迹界，代价为体二范数平方乘 \(C/d\) 加径导二范数平方乘 \(Cd\)。因 \(20a\ll d\)，小矩形内所需截线始终离上下边正比例距离。对经度积分及逐胞相加即得 (2)。O 外取零不产生额外边项。

把 U 在 \(1-r<40a\) 一带截至零，在 \(1-r>60a\) 恢复，所得 \(U_a\) 非负且与 U 的一阶差 \(O(\sqrt a)\)。令 \(u-U_a\in H^1_0(O\setminus K)\) 解齐次方程。由 (2)，
\[
     |\langle LU_a,\zeta\rangle|
           \le C(\sqrt a+\sqrt{Rd})\|\zeta\|_{H^1}.
\]
强制性给 (1) 第一行，负部测试给 \(u\ge0\)。故 \(\mu\) 为非负壁压测度。取固定 \(\chi\in C_c^\infty(O')\) 在 p 附近恒一且非负。由第一行
\(\int\chi\,d\mu\ge c,\ \|\chi\mu\|_{\dot H^{-1}(\mathbb R^3)}\le C\)，后者用固定截断和三维 Sobolev。配容量试验给 (1) 第二行的下界。以稍大截断还得 \(\mu(O')\le C\)。

## 四　第二列与保留下来的混合应力

取光滑 \(\chi_a\) 在 K 附近为一，支在图的 \(Ca\) 邻域且梯度至多 \(C/a\)。其支撑体积 \(O(Na^2)\)，其上 \(|Y|\le Ca,\ |\nabla Y|\le C\)。以 \((1-\chi_a)Y\) 为提升，解同一零迹问题得 v。由 \(LY=0\) 及强制性得一阶误差 \(O(\sqrt N a)\)。对 \(v-Y\) 及其相反数用 \(C'a\cos(\rho(X-p)_1)\) 正屏障，给上确界误差 \(Ca\)。严格说，超过此屏障的正部属于 \(H^1_0(O\setminus K)\)，可将零迹差项以紧支光滑函数逼近后取正部，因为屏障在 O 中逐点压过提升误差的绝对值。故即使 O 的边缘切到管也可用比较。

因而 v 在各壁点的半径 \(ca\) 球中至多 \(Ca\)，缩放真壁的零迹梯度界给 \(|\partial_\nu v|\le C\) 于 \(O'\)。乘以面积即得全部有限 p 界。对任意空间中心 X，半径 \(s<a\) 球的壁面积至多 \(Cs^2\)，尺度 a 内由固定局部图及有限模板给出；\(a\le s\le1\) 时至多 \(Ca s(1+Ns)\)，因为每向至多 \(C(1+Ns)\) 条线经过加大球，每条长度 \(O(s)\)，顶点可分摊到相邻线段。逐层积分给 (1) 的 Newton 势界。

在此例中第二列梯度未在 K 上实现小量。更精确地，用 [混合应力稿 §二](boundary-1484.md) 的张量，在 \(O'\) 的分布意义有
\[
   (\partial_\nu u)(\partial_\nu v)\nu\,dS_{\partial K}
              =\operatorname{div}T_\rho(u,v)
                 \ \longrightarrow\
        \operatorname{div}T_\rho(U,Y)
                 =\sigma\,\nabla Y\, dS_{\partial B}.
\]
前式是真实光滑壁双零迹，极限由 (1) 强一阶收敛和 Y 光滑得出。极限向量在球面为 \(-\sigma^2\omega\)，配 p 附近适当固定向量测试给出
\[
            \int_{\partial K\cap O'}|\partial_\nu v|\,d\mu\ge c .
\]
因 \(\mu(O')\le C\)，故 \(\|\partial_\nu v\|_\infty\ge c'>0\)，按主压加权的积分也没有消失。两列在 O 的局部解空间中线性独立，亦可由 U 与 Y 的极限独立性看出。

**边界。** 本例仅用固定局部边值，未让 K 承载另一侧实际室模，也未兼顾平面波入射和辐射条件。故不能由 (1) 否定同测对上的夹层穿隧估计。它显示，用未加权的面积压强统计替代 [截断稿](clip-1486.md) 的点态假设会遗漏集中在小面积而有大主压的点。

## 五　可替代逐点小压的两份弱读数

有一个正向版本，两实相不要求同号，压力只测带符号分布。按 [截断稿](clip-1486.md) 第一节球尺度，取共同实零迹场 u,v，均在 G 内齐次，在 K 补零，在 \(B_{10}\) 二范数均至多一。记
\[
 \mu=Lu,\qquad \lambda=Lv,\qquad
                       Z=\operatorname{div}T_k(u,v).
\]
在光滑壁上，\(\lambda=q_v\,dS,\ Z=q_u q_v\nu\,dS\)，真实异对也可按 [混合应力稿 §二](boundary-1484.md) 用各公开片合并。下文只用真实零迹能量测试、Kato 与张量分布。设在 \(B_8\) 有
\[
   \|\lambda\|_{(C_c^1)^*}+\|Z\|_{(C_c^1)^*}\le\epsilon,\qquad
   |\langle\mu,\chi_0\rangle|\ge\alpha>0                            \tag{2a}
\]
其中 \(\chi_0\) 支于 \(B_{1/8}\)，一阶范数至多一，最后一项不假设 \(\mu\) 非负。两个对偶范数均只用紧支光滑测试的一阶上确界，允许符号及方向抵消。例如 \(\int(|q_v|+|q_u q_v|)\le\epsilon\) 就够。则对固定 \(\alpha\) 及 \(T=\log(1/\epsilon)\) 充分大，
\[
 \|v\|_{H^1(B_{1/2})}+\|v\|_{L^\infty(B_{1/2})}
                    \le C_\alpha e^{-c_\alpha\sqrt T/\log(2+T)}.     \tag{3}
\]
不要求差室场的局部大小、壁面积、法导上确界或预给的正容量。

先构造 \(Lh=0\) 于 \(B_6\) 且
\[
                          \|v-h\|_{H^1(B_5)}\le C\sqrt\epsilon .     \tag{4}
\]
取 \(\gamma\) 为 \(\lambda\) 乘固定截断，在 \(B_7\) 恒等一且支于 \(B_8\)。由 (2a) 和三维 Sobolev，\(\|\gamma\|_{H^{-3}(\mathbb R^3)}\le C\epsilon\)。由 v 的局部零迹能量界，\(\|\gamma\|_{H^{-1}}\le C\)。Fourier 权插值得 \(\|\gamma\|_{H^{-2}}\le C\sqrt\epsilon\)。以半径二十内不变、外面截断的余弦基本解卷积 \(\gamma\)，记所得 w。此核作用 L 后为负点质量加光滑紧支项，故其 Fourier 乘子为 \(O((1+|\xi|^2)^{-1})\)，低频由一范数给出。因此 \(w\in H^1,\ \|w\|_2\le C\sqrt\epsilon\)，且 \(h=v+w\) 在 \(B_7\) 齐次，各内域固定阶解析界一致。

升级一阶误差的关键是 v 在壁上恰为零。取 \(\zeta\) 支在 \(B_6\)，在 \(B_5\) 为一。以 \(\zeta^2 w\) 测 \(Lw=-\lambda\)，由 \(\langle\lambda,\zeta^2v\rangle=0\)，有
\[
    \int\zeta^2|\nabla w|^2
       =\int(k^2\zeta^2+\tfrac12\Delta\zeta^2)w^2
                                    +\langle\lambda,\zeta^2 h\rangle
       \le C\epsilon.
\]
上述消去也可直接用 G 中 \(\zeta^2v\) 的零迹测试，故不需给测度指定 Sobolev 代表。得 (4)。

现 \(h\mu\) 的一阶对偶范数为 \(O(\sqrt\epsilon)\)，因为对任意紧支测试 \(\chi\) 有 \(\langle\mu,\chi h\rangle=\langle\mu,\chi w\rangle\)，后者用 (4) 和 \(\|\mu\|_{H^{-1}}\le C\)。又
\(\mu\nabla h=\operatorname{div}T_k(u,h)\)，以 (4) 和 (2a) 得每个分量的一阶对偶范数也是 \(O(\sqrt\epsilon)\)。在 \(B_{1/8}\) 写 \(A=(kh,\nabla h)\)。取 \(\tau=\epsilon^{1/8}\) 和光滑 \(\eta(t)\) 在 \(t\le1\) 为零、\(t\ge4\) 为一且介于零一。将各 \(A_i\mu\) 与
\[
                  \chi_0 A_i\,\eta(|A|^2/\tau^2)/|A|^2
\]
配对后相加，零点处测试定义为零，测试的一阶范数至多 \(C\tau^{-2}\)。故 \(\langle\mu,\chi_0\eta(|A|^2/\tau^2)\rangle=O(\epsilon^{1/4})\)，从而
\[
      |\mu|\{K\cap\bar B_{1/8}: |A|\le 2\tau\}\ge\alpha/2.
\]
由 \(|\mu|\le L|u|\) 和固定局部一阶界，\(|\mu|\) 在该内球的限制有一致 \(\dot H^{-1}\) 界，证明时对测试取绝对值再配固定正截断。因此上式集合容量至少 \(c\alpha^2\)。直接用[截断稿 §二、三](clip-1486.md) 的四维提升及梯度小值集估计，得 (3) 中 h 的上界。由 (4) 得 v 的局部二范数估计，再用稍大固定内球中的零迹次调和提升和 Caccioppoli 得 (3)。也可先估 h 在半径 \(1/2\) 球内的值与梯度，再以固定三球插值扩大至 \(3/4\) 球，指数常数稍减即可。

因此第二列压力的绝对小量可以换成很弱的带符号测试，但需保留与主列的混合信息。本稿第二至四节的网在 (2a) 中第一份压力读数趋零，混合读数却不趋零。
