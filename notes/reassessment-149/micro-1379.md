# 第 1379 轮　正则双壁处通量密度的二次形导与单频起伏

[1378 通量密度](residue-1378.md) · [1378 法管](phasegate-1378.md) · [1179 二阶符号](generic-1179.md) · [1327 法图系数](body-1327.md)

以下固定假设有一对原题真件 \(I\Subset O\) 在同一束下同测。取 \(S=\partial O,\ \Gamma=\partial I\)，两法向 \(n,\nu\) 均从实体指向外部，曲率 \(H_S,H_\Gamma\) 均为法向的面散度。记 I 的真实总场 U，\(q=\partial_\nu U\) 于 \(\Gamma\)，\(Q=\partial_n U\) 于 S。于是 \(U|_S=0\)，Q 也为 O 的真实压力。假设 Q 无零。只在 \(\Gamma\) 的一个坐标小盘 \(B\) 中作紧支光滑实法图，盘上 \(q=a e^{i\theta},\ a>0\)，\(\theta\) 光滑实值。符号公式不要求 \(d\theta\ne0\)，最后生成两种符号时再用这一条件。

## 一　F 的完整二阶导数

令 \(\mathcal P f\) 为 I 外壁迹 f 的出射解，\(\Lambda f=\partial_\nu\mathcal P f\)，
\[
     (\mathcal P f)(x)=\int_\Gamma p(x,y)f(y)\,dS_y
                     \quad (x\text{ 在 S 的固定小闭领}).
\]
核 p 在两变量联合光滑，可由出射 Dirichlet Green 函数对源点取 \(\nu\) 导数得到。为核查正号，外域在内壁的区域外法向为 \(-\nu\)，对满足 \((\Delta+k^2)G=-\delta\) 的零边 Green 核作第二公式即得。令 \(\rho=|Q|\)，\(c=\bar Q/\rho\)，沿 S 法线将 c 延为常数。在小图 \(g\) 的内件 \(y+g(y)\nu(y)\) 下记真总场为 \(U_g\)，其外试探图 \(X_g(x)=x+\sigma_g(x)n(x)\) 由 \(A_g=\Re(cU_g)=0\) 确定，起始图为零且 \(\partial_n A_0=\rho>0\)。取 \(B_g=\Im(cU_g)\)，\(\eta=\Im(\bar c\nabla c)\)，外图法向 \(n_g=\nabla A_g/|\nabla A_g|\)，面积比 \(\mathcal J_g\)，
\[
    F(g)=(B_g(|\nabla A_g|+B_g\eta\cdot n_g))\circ X_g\,\mathcal J_g .
\]
这正是 [1378](residue-1378.md) 的带符号通量密度，即
\(-\Im(\overline{U_g}\nabla U_g)\cdot n_g\) 的面积拉回。小变形下 \(\int_S F(g)=0\)。

在 \(g=t h\) 上取固定空间点的导数
\(V=\partial_tU_{t h}|_0,\ W=\partial_t^2U_{t h}|_0\)，W 不除以二。由法图零迹和 \(\partial_\nu^2 U=-H_\Gamma q\) 得
\[
       V=\mathcal P(-hq),\qquad
       W=\mathcal P\big(2h\Lambda(qh)+H_\Gamma h^2q\big).           \tag{1}
\]
法图沿原法向直线移动，没有法向的二次加速度。可在固定领拉回后对零迹求导，再扣掉坐标移动。真实场无需向原内壁背面解析延拓。固定光滑 h 时拉回方程逐阶至壁正则，两份固定点导数在原外域均齐次出射。

记 \(\gamma=\partial_t\sigma_{th}|_0=-\Re(cV)/\rho\)，下列 V、W 及 \(V_n\) 均在 S 读出。原图上 \(B_0=\partial_n B_0=\partial_n^2 B_0=0\)，末式用 \(\partial_n^2 U=-H_SQ\)。故 \(B_{t h}\circ X_{t h}\) 的前两导数为
\(\Im(cV),\ \Im(cW)+2\gamma\Im(cV_n)\)。另一因子 \((|\nabla A_{th}|+B_{th}\eta\cdot n_{th})\circ X_{th}\,\mathcal J_{th}\) 在零为 \(\rho\)，一阶导数为
\[
 \Re(cV_n)-\gamma H_S\rho+\rho H_S\gamma=\Re(cV_n).
\]
确实 \(\eta\cdot n=0\)，面积导数为 \(H_S\gamma\)，原梯度为正法向。合并可得
\[
 \boxed{\quad Lh=DF(0)h=\Im(\bar Q V),\qquad
   D^2F(0)[h,h]=\Im(\bar Q W)+2\Im(\overline{V_n} V).\quad}          \tag{2}
\]
最后一项保留了根图移动和面积权重的净贡献。若只取未加权的虚部残差，公式会不同。

**Taylor 估计。** 对每个固定 m，在 \(C^1(\Gamma)\) 范数足够小的法图中，\(F:C^1\to C^m(S)\) 有三阶有界导数，因而二阶余项为 \(O_m(\|g\|_{C^1}^3)\)。说明如下。把 \(g\nu\) 沿固定内领用截断延拓，延拓的 \(C^1\) 范数至多 \(C\|g\|_{C^1}\)，在 S 的固定小闭领为零。在固定大球取精确出射 DtN 截断，拉回总场的变分方程。主系数为雅可比行列式乘逆 Jacobian 与其转置的积，质量系数为行列式，都是 \(C^1\) 参数到 \(L^\infty\) 的局部解析函数。大球边界数据不动。固定域的型算子由标准外 Dirichlet 唯一性、截断 Gårding 不等式与紧嵌入可逆，故小参数由 Neumann 级数得有界一阶能量值的解析依赖。在 S 领内方程不变，由内估计在稍小闭领得到任意固定阶的场及参数导数控制。实隐函数定理给根图与上式 F 的三阶控制，取场的空间阶数比 m 多若干阶即可。只在固定参数方向光滑时使用 (1) 的含壁形导，余项大小不需法图高阶范数。

## 二　有限秩假设下的实对称核

假设 \(E=L(C_c^\infty(B;\mathbb R))\) 实有限维。选有限个点 \(x_i\in S\)，使评价在 E 上给线性同构到 \(\mathbb R^{\dim E}\)，由逐次选点消去非零核即可。令 \(\Pi\) 用这些值插回 E，\(P=1-\Pi\)，复函数时按同一实系数复线性延拓。若 E 为零，取 \(\Pi=0\)。因为 \(P L=0\)，所有紧支实 h 可测，故
\[
    b(x,y)=P_x(\bar Q(x)p(x,y))=r(x,y)\bar q(y),\qquad
   r(x,y)=\frac{\Re(b(x,y)q(y))}{|q(y)|^2}\in\mathbb R
                    \quad (y\in B).                               \tag{3}
\]
这是逐点等式，r 联合光滑。每个固定 y 另有 \(\int_S r(x,y)dS_x=1\)。因为 \(\Pi\) 的像零均值，对壳内 \(\bar U,\mathcal P f\) 作 Green 公式得 \(\int_S\bar Q\mathcal P f=\int_\Gamma \bar q f\)，代入 (3) 即得。

用 \(\Lambda_R,\Lambda_I\) 表示 DtN **核**的实部及虚部。它们按面积元都是对称分布核，由两个出射解的双线性 Green 公式得出。代入 (1)(2)，曲率项 \(b H_\Gamma h^2q\) 为实，严格消失。交换两积分变量作对称化得到
\[
  P D^2F(0)[h,h]\,(x)=\int_\Gamma h(y)(K_x h)(y)dS_y+
                          2 P_x\Im(\overline{V_n}V),                \tag{4}
\]
其中在小盘内按面积元的核为
\[
 \begin{split}
 K_x(y,z)= a(y)a(z)\big[&
 (r(x,y)-r(x,z))\sin(\theta(z)-\theta(y))\,\Lambda_R(y,z)\\
   &+(r(x,y)+r(x,z))\cos(\theta(z)-\theta(y))\,\Lambda_I(y,z)\big].
                                                                    \tag{5}
 \end{split}
\]
这里并未把奇异核在对角按函数积分。为研究固定紧支的速度，可在两变量乘同一实光滑截断，在支撑近旁取一。

## 三　负一阶主符号及 \(C^m(S)\) 余项

[1179 第三节](generic-1179.md) 给 \(\Lambda_R\) 经典一阶，主符号 \(-|\xi|_y\)，\(\Lambda_I\) 光滑。简述其不涉及内共振的核查。用出射单层和双层的壁算子 \(S_k,K_k\) 有 \(S_k\Lambda=K_k-\tfrac12\)。两核虚部光滑，实部为经典负一阶，分别由局部 \(1/(4\pi |y-z|)\) 奇性和 \(\nu_z\cdot(y-z)=O(|y-z|^2)\) 得到。单层实部主符号为 \(1/(2|\xi|_y)\)。取实的左参数子即得结论。光滑核右乘 \(\Lambda\) 仍光滑，由转置对称及光滑边值估计即可。因而无需假定 \(S_k\) 可逆。

在一局部坐标中令 \(w=y-z\)，(5) 第一项的光滑乘子为
\[
        -a(y)^2\,(d_y r(x,y)\,w)(d\theta(y)\,w)+O(|w|^3).
\]
故对角上任何至多一次微分的局部项一并消掉。采用 \(e^{i(y-z)\cdot\xi}\) 量子化，乘一次 w 对应 \(i\partial_\xi\)。两次微分作用于 \(-|\xi|_y\)，所得负一阶主符号为
\[
 \boxed{\displaystyle
       k_{-1}(x;y,\xi)
       =-\frac{|q(y)|^2}{|\xi|_y}\,
                  d_y r(x,y)[\tau(y)]\,d\theta(y)[\tau(y)] }           \tag{6}
\]
其中 \(\tau(y)\) 是壁度量单位切向量，\(\xi(\tau)=0\)。用到二维切空间上频率范数 Hessian 是垂直方向投影除以频率范数。改变 \(\tau\) 的号不变。面积因子若吸入坐标核，已计在 DtN 主符号中，外层配对仍用 \(dS_y\)。

余项阶至多负二。具体可先把实核乘子在第二变量按 w 展至二阶，剩余项写成三个 w 的乘积乘光滑两点函数。分部给三次频率导数作用于一阶符号，再按通常振幅化符号法仍为负二阶。所有 \(x\in S\) 参数只出现在光滑乘子里，故任给 m，对 x 求至 m 阶导数仍有统一的这些符号半范数界。对角以外的截断误差为光滑核。

取实 \(\chi\in C_c^\infty(B)\)，局部坐标中固定非零常余向量 \(\xi\)，
\[
                       h_N(y)=\chi(y)\cos(N\xi\cdot y).
\]
对 x 求至 m 阶导数后仍一致有
\[
  K_x(\chi e^{\pm iN\xi\cdot y})
       =e^{\pm iN\xi\cdot y}
          \big[N^{-1} k_{-1}(x;y,\pm\xi)\chi(y)+O_{L^2_y,m}(N^{-2})\big].
\]
确实将符号的自变量平移为 \(\pm N\xi+\zeta\)，在 \(|\zeta|<N|\xi|/2\) 内以频导界和一次 Taylor 得 \(O_m(N^{-2}(1+|\zeta|))\) 的差，在其余部分用 \(\widehat\chi\) 快降。主符号为偶。与 \(h_N\) 配对后 \(\cos^2\) 给 \(1/2\)，二倍频由分部快降。另由 p 的混合光滑性，V 和 \(V_n\) 在 S 的任意固定光滑范数都是 \(O_{m,M}(N^{-M})\)，M 任意。故
\[
 \boxed{\displaystyle
 P D^2F(0)[h_N,h_N]\,(x)
     =-\frac1{2N}
       \int_B\frac{\chi^2 |q|^2}{|\xi|_y}\,
                d_y r(x,y)[\tau]\,d\theta(y)[\tau]\,dS_y
          +O_{C^m(S)}(N^{-2}).}                                    \tag{7}
\]
这给的是二阶导，二次 Taylor 系数另除以二。前负号对应使用 \(-J\cdot n_g\) 和从 I 指向流体的法导。对多个不同常频率且两两不互为反数的起伏，其和在 (7) 的主项相加。混合项用同一展开后无零频，余项仍为 \(O_m(N^{-2})\)。

## 四　真形变中精确去掉一次像

选线性右逆 \(R:E\to C_c^\infty(B;\mathbb R)\)，使 \(LR=1_E\)。取 \(u_N=h_N-RL h_N\)，则 \(L u_N=0\)，且在任意固定 \(C^s\) 范数 \(u_N-h_N=O_{s,M}(N^{-M})\)，因为 p 是离壁光滑核。由第一节 (2) 或二阶导数的 \(C^1\times C^1\) 界，(7) 也适用于 \(u_N\)。

更可在实际 F 上去掉 \(\Pi\) 部分。由隐函数定理，对小 \(C^1\) 参数 u、\(Lu=0\)，存在光滑依赖的 \(e(u)\in E\) 使
\[
         \Pi F(u+R e(u))=0,\qquad e(0)=0,\quad De(0)=0
                           \quad\text{于 }\ker L .
\]
这里参数空间可取支在一个固定盘内闭紧集的 \(C^1\) 函数，含 \(\chi\) 和右逆像的全部支撑，线性化及其核由连续延拓定义。对 \(tN\) 足够小，实际法图 \(g_{N,t}=t u_N+R e(tu_N)\) 光滑、支撑不变，\(\|e(tu_N)\|=O(t^2N^2)\)。因 \(P L R=0\)，
\[
 \boxed{\displaystyle
 F(g_{N,t})=-\frac{t^2}{4N}
       \int_B\frac{\chi^2 |q|^2}{|\xi|_y}\,
                   d_y r(\cdot,y)[\tau]\,d\theta(y)[\tau]\,dS_y
         +O_{C^m(S)}(t^2N^{-2}+|t|^3N^3).}                       \tag{8}
\]
例如 \(t=N^{-6}\) 即可使二次主项在每个固定 \(C^m(S)\) 范数读出。若还要法图在全部光滑半范数中趋零，可取 \(t=e^{-N}\)。以上并不控制 \(\|F\|_1\) 归一后的误差，除非先证主项非零。

## 五　双号方向与独立性

在 \(d\theta(y_0)\ne0\) 的点任取非零 \(v\in\ker d\theta(y_0)\)。由 (8) 得到的正倍缩放极限再取闭包，含
\[
                         \pm d_y r(\cdot,y_0)[v].
\]
确实先选常余向量使其垂直单位方向在该点等于
\(\tau_\epsilon=(v+\epsilon\nabla\theta)/|v+\epsilon\nabla\theta|\)，先固定 \(\epsilon\ne0\)，再将 \(\chi^2dS\) 归一并收缩到 \(y_0\)，得到正倍的 \(-d_y r[\tau_\epsilon]\,d\theta[\tau_\epsilon]\)。除以相应正标量并取 \(\epsilon\to0^\pm\) 即给两号。对于有限多个互异点可用不交支撑，同时作此构造，交叉核在不同支撑间光滑，主项相加。每次先固定振幅和频率再令 N 大，按光滑半范数对角取列，不要求高频余项关于不断收缩的盘一致。

只要在开片 \(d\theta\ne0\)，这些方向的实跨度必无限维。更精确地，任取 l 个不同点和各自如上的 v，其像的实秩至少 \(l-\dim E\)。未施 P 前，函数
\[
               x\longmapsto
         \bar Q(x)\,d_y\!\left(p(x,y)/\bar q(y)\right)_{y=y_i}[v_i]
\]
复线性独立。若组合为零，除去非零 Q 的共轭，得到一个在 S 有零迹的出射解。它由外部唯一性先在 O 外为零，再于 I 的连通外域为零。记该组合系数为 \(c_i\)，定义壁分布
\[
          \ell(b)=\sum_i c_i\, d_y(b/\bar q)(y_i)[v_i].
\]
由 Green 核对称性，此出射解对任一支在开外域内的紧支光滑测试 f 的双线性配对，正是 \(\ell\) 作用于 f 的 Dirichlet 出射逆解的法导。因而后者恒零。

为验证可取任意光滑法导 b，在外法坐标取
\[
       w(y,t)=t b(y)-t^2 H_\Gamma(y)b(y)/2+t^3 b_3(y)
\]
乘一个在壁旁为一的领截断。于是 \(w|_\Gamma=0,\ \partial_\nu w=b\)，
\(f=-(\Delta+k^2)w\) 在壁上为零。再定 \(b_3\) 使 \(\partial_\nu f|_\Gamma=0\)，只需根据 \(-\partial_t^2 w\) 的三次项贡献解一个系数为 \(-6\) 的标量方程。故 f 属于固定大球截断外域的 \(H^2_0\)，可用开外域内的紧支光滑源按 \(H^2\) 逼近。固定出射逆和含壁椭圆估计使逆解在壁领按 \(H^4\hookrightarrow C^2\) 收敛到 w，足够点读法导及其切导。故 \(\ell\) 消去所有 b，互异点上的一阶系数迫各 \(c_i=0\)。此证不需预设点导势本身在壁旁绝对可积。P 的复核维数为 \(\dim_{\mathbb R}E\)，投影后各列由 (3) 已实值，得到所述秩下界。

## 六　有限个旋度测试的直接后果

在第一节假设下，S 为内件真场的正则解析零面。上节的各方向在 S 上实解析，因为 Poisson 核固定源点的场及其源点导数在 S 邻域自由解析，Q 解析，E 的基可取为有限多份 \(Lh\)，也解析。因此可对任一有限列表 \(\alpha_1,\ldots,\alpha_m\) 说明 [1378 旋度公式 (1)](residue-1378.md) 的读数能同时任意小。取 m+1 个独立实方向 \(f_i\)，置 \(f_\lambda=\sum_i\lambda_i f_i\)，\(\lambda\in S^m\)。每份 \(f_\lambda\not\equiv0\) 的零集面积为零，故
\[
     \lambda\longmapsto
       \left(\int_S \operatorname{sgn}(f_\lambda)
                         \,d(X_0^*\alpha_l)\right)_{1\le l\le m}
\]
由支配收敛连续，且为奇映射，Borsuk–Ulam 给一零点。按第五节用正倍缩放的真残差在光滑拓扑逼近该 \(f_\lambda\)，同时使实际内壁法图光滑趋零，外试探图 \(X_g\to X_0\)。这些残差最终非恒零，符号几乎处处收敛，上述有限个实际旋度读数因而同时趋零。对紧试验管中 \(C^1\) 拓扑可数稠密的测试逐个对角化，利用 1378 公式 (1) 由图的统一一阶界给读数关于测试的一致连续性，还可得到整列旋度分布趋零。这并未证明实际对存在，结论以第一节的正则同测对及二阶论证所需的内壁开片为前提。未闭合仅指当前管中的根图。
