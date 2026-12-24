# 第 1426 轮　固定异对的可达边界、任意口袋与时间反演

[物理传递](prop-1425.md) · [高阶矩恢复](profile-1425.md) · [入射族的维数检验](span-1423.md)

## 一　命题与适用范围

令 I、O 为原题中任意两个不同的固定合法光滑件，均视为开集，字母不表示包容关系。设
\[
 G=\mathbb R^3\setminus(\bar I\cup\bar O)
                           \ \text{的无界连通分支},\qquad
 W\ \text{为 }\mathbb R^3\setminus(\bar G\cup\bar I)
                           \ \text{的一个非空连通分支}.
\]
必要时互换 I、O 使 W 存在。确实不同的光滑件必有一方向的开差集 \(O\setminus\bar I\ne\varnothing\)，该开差集与 \(\bar G\) 不交。W 有界，允许包括不从 G 可达的夹缝或小室。设每个 \(p\in\partial G\cap\partial I\cap\partial O\) 都是两壁横交点，允许此交集为空。证明实际只需这些点的两外法线**不反向**。对其余两壁交接处不加条件。

固定 \(k>0\)，令 \(u=p_d+\mathcal H\nu\)，其中 \(p_d(X)=e^{ikd\cdot X}\)，
\(\mathcal H\nu=\int e^{ik\omega\cdot X}\,d\nu(\omega)\)，\(\nu\) 是全角复有限测度。写 \(U_D=u+S_D\) 为 D 的真实 Dirichlet 总场，出射远幅归一为 \(S_D\sim e^{ik|X|}Y_D(\hat X)/|X|\)。取
\[
 A=1+\|\nu\|_{\rm TV},\quad \eta=\|Y_I-Y_O\|_{L^2(S^2)}/A,\qquad
 L=\log(1/\eta),\qquad N=L/\log L .
\]
只在 \(0<\eta\) 充分小时使用 N。令
\[
 E=\ker(-\Delta_{W,D}-k^2)\subset H^1_0(W;\mathbb C)
\]
为以闭 Dirichlet 型定义的复核。它有有限维数，等于实核的实维数。记 \(\Pi_E\) 为 \(L^2(W)\) 正交投影。则
\[
 \boxed{\quad
 \|U_I-\Pi_E U_I\|_{L^2(W)}
       \le C_q A N^{-q}\qquad \text{对每个固定 } q>0 .
 \quad}                                                            \tag{1}
\]
若每张壁在其与 \(\partial G\) 相交的部分局部实解析，右侧可换成 \(C A e^{-cN}\)，这个解析版本连可达点的法线条件也可去掉。若 \(\eta=0\)，左侧为零，此项甚至不要求横交。所有常数均可依赖固定几何、k、W 和所用球。并不主张在可达交角退化或谱隙闭合时一致。入射也可换成任意有同样先验的正则解，只要在含两件的固定稍大球中二范数为 \(O(A)\)。

## 二　闭可达边界的全阶估计

写 \(D=S_I-S_O=U_I-U_O\)。固定截断球中每一件的外侧至壁各固定阶 \(C^j\) 范数都由 \(C_j A\) 控制。对入射可直接微分或用内估计，对真实总场由[传递稿第一节](prop-1425.md)的有界外域逆和零迹椭圆正则性逐阶取得。这里在每件自己的光滑外域估计，未对带角的 G 使用高阶边界正则性。

由[传递稿第二节 (5)](prop-1425.md)，在包住两件的固定远球带上
\[
                              |D|\le C A e^{-cN}.                   \tag{2}
\]
确实取截断阶 \(\lfloor c_0 N\rfloor\) 且 \(c_0\) 充分小，低阶放大至多 \(e^{L/2}\)，实际低阶远差不超过 \(A e^{-L}\)，高阶由截断球上的 \(C A\) 先验控制。沿 G 内任意预定有限球链，对四维调和提升 \(\widehat D(X,s)=e^{ks}D(X)\) 用三球式和内估计，(2) 同样成立于 G 的每个固定紧子集，常数可改变。

**可达点的一致内锥。** 有
\[
 \partial G\subset\partial I\cup\partial O,\qquad
 \partial G\cap(I\cup O)=\varnothing .
\]
第一式因开集的各连通分支在该开集中相对闭，第二式由 G 的定义。每个 \(p\in\partial G\) 附近，若只有一张壁，取向外方向，若有两壁，取与两外法线内积都为正的同一方向 e。方向选择在小邻域内持续有效。沿 e 作竖坐标，每张在场的实壁均为光滑图，共同外部在一小柱内是这些图的上方，即一个 Lipschitz 函数的严格上图。缩柱使各图都在上下底之间，则该共同外部连通且交 G，所以就在 G 中。由紧性取有限个稍缩子柱。于是可选一致 \(h>0\)、\(0<\gamma<1/8\)，使每个可达点 p 在相应子柱的方向 e 上有
\[
               B_{4\gamma t}(p+te)\subset G,\qquad 0<t\le h.        \tag{3}
\]
点集 \(p+he\) 及其半径 \(2\gamma h\) 的闭球构成 G 中相对紧的族。此处只用了 \(\partial G\) 的几何。

**趋壁球链。** 存在固定 \(C,c,\lambda>0\)，使
\[
                  |D(p+te)|\le CA\exp(-c N t^\lambda),
                              \qquad 0<t\le h.                     \tag{4}
\]
给出常数随步数变化的细节。用四维提升在中心 \((p+te,0)\)、半径 \(\gamma t\) 的球上取均方根 \(M(t)\)。大球半径 \(4\gamma t\) 上有统一上界 \(C_0 A\)。对 \(s\in[(1-\gamma/2)t,t]\)，半径 \(\gamma s\) 的下一小球包含于前一同心 \(2\gamma t\) 球，体积比有固定界。由调和均方根的对数凸性，
\[
        M(s)/(C_0 A)\le C_1\big(M(t)/(C_0 A)\big)^{1/2}.
\]
从 h 起每次乘 \(1-\gamma/2\)，最后一步按需要缩短。迭代 m 次常数至多 \(\max(1,C_1)^2\)，初始指数乘 \(2^{-m}\ge c(t/h)^\lambda\)，其中 \(\lambda=\log 2/|\log(1-\gamma/2)|\)。用均值定理取中心值得 (4)。

取 \(t=N^{-1/(2\lambda)}\)。对任意固定正整数 j，N 充分大时 \(jt<h\)。沿射线对一侧光滑的 D 作 j 阶有限差分，由积分余项有
\[
 \left|D(p)-\sum_{\ell=1}^{j}(-1)^{\ell-1}
                  {j\choose\ell}D(p+\ell t e)\right|\le C_j A t^j .
\]
(4) 使求和项至多 \(C_j A e^{-c\sqrt N}\)。给定 q 后取 \(j>2\lambda q\)，即得
\[
                  \sup_{\partial G}|D|\le C_q A N^{-q}.            \tag{5}
\]
不要求在交圈附近用一族半径下界固定的切球。

若可达壁解析，由[传递稿第二节](prop-1425.md)所用局部解析零迹估计，每个可达点处每个在场的总场都在一整实球上作有界解析延拓，未在场的一件本来在该处正则。于是 D 自共同外侧延至该球且有 \(C A\) 界。在其中取交 G 的小球，用 (2) 及固定有限球链传至球心及一份邻域。有限覆盖后 (5) 改为 \(C A e^{-cN}\)。对于 \(\eta=0\)，由 Rellich 和唯一延拓 D 在 G 为零，至壁连续给出零边值。

## 三　无须口袋的迹定理

有 \(\partial W\subset \partial G\cup\partial I\)。事实上 W 是开集的连通分支，其边界不能落在该开集内，也不能落在 G 或 I 内。令 \(v=U_I|_W\)，则 \(v\in H^1(W)\cap C(\bar W)\)，在 \(\partial I\) 为零。在 \(\partial W\setminus\partial I\) 点，必在 \(\partial G\cap\partial O\)，且位于 I 外，故 \(v=D\)。因此
\[
               \sup_{\partial W}|v|\le\delta,\qquad
                  \delta=\sup_{\partial G}|D| .                    \tag{6}
\]
这里使用了切开后的完整外边界，没有将不可达面上的两散射解强行延拓为同一解。

对任意有界开集 W，置 \(R=(-\Delta_{W,D}+1)^{-1}\)，令 \(z=(1+k^2)Rv\in H^1_0(W)\)。则 \(w=v-z\) 在 W 弱解 \((-\Delta+1)w=0\)，并有
\[
                              \|w\|_\infty\le\delta .               \tag{7}
\]
证明时固定任意单位复数 a，先取 \(\delta'>\delta\)。将 z 用 \(C_c^\infty(W)\) 中的 \(z_j\) 在 \(H^1\) 中逼近。因 v 在闭包连续且满足 (6)，各
\((\Re(a(v-z_j))-\delta')_+\)
紧支于 W，属 \(H^1_0(W)\)。它们在 \(H^1\) 中有界，在 \(L^2\) 中趋于 \((\Re(aw)-\delta')_+\)，故后者亦属 \(H^1_0(W)\)。以它测试 \(\Re(aw)\) 的弱方程，梯度项及零阶项均非负，得该正部为零。令 \(\delta'\downarrow\delta\) 并取可数稠密相位即得 (7)。

R 由补零嵌入大球及 Rellich 紧性知是 \(L^2(W)\) 上紧自伴算子。故 \(1-(1+k^2)R\) 在 E 的正交补上有有界逆。由 (7)，
\[
              \|(1-\Pi_E)v\|_2\le C_W\|w\|_2
                                 \le C_W |W|^{1/2}\delta .
\]
这就证明 (1)，且从边界上确界到室内二范数为线性估计，不发生幂次损失。即使 W 未给出分片光滑结构，论证仍成立。

## 四　由室内小量恢复入射，复共轭时的正确列

固定同一件 I 上有限多列 \(U_j=u_j+S_j\)，\(Y_j=S_j^\infty\)，先验 \(A_j\) 控制入射在一固定大球上的二范数和相应外部修正的局部界。设
\[
 V=\sum_j(a_j U_j+b_j\overline{U_j}),\qquad
 M=\sum_j(|a_j|+|b_j|) A_j,\qquad
 \|V\|_{L^2(W)}\le M\varepsilon .
\]
若 \(M>0\)，对任意固定较小同心球 \(B_r\) 和任意固定整数 \(s\ge0\)，有
\[
 \left\|\sum_j(a_j u_j+b_j u_j^\natural)\right\|_{C^s(\bar B_r)}
                \le C_s M\varepsilon^\beta,\qquad \beta>0,          \tag{8}
\]
其中 \(d\sigma\) 为归一球面积，
\[
        u_j^\natural(X)=\overline{u_j(X)}
              -2ik\int_{S^2}e^{ik\omega\cdot X}
                           \overline{Y_j(-\omega)}\,d\sigma(\omega).
                                                                     \tag{9}
\]
较小球可任意预先选定，外层大球须紧含 I、O、\(\bar W\) 和所用较小球。\(M=0\) 时平凡。也可用 \(M\) 的任一较大先验替代。指数依赖固定球链，不依赖线性组合的系数。若各列起于不同障碍物，以下只需 W 内的小球与包围所有障碍物的球面有共同外域通道，不能无条件混用不同件上的列。

取 \(K\Subset W\) 为一小球，由 I 外域连通和[物理传递第一节](prop-1425.md)的四维球链，V 在固定中间包围球面 \(\Gamma\) 的 Cauchy 对为 \(O(M\varepsilon^\beta)\)。令
\[
 P^\pm_\Gamma f(X)=\int_\Gamma
   [\Phi^\pm(X,y)\partial_\nu f(y)-f(y)\partial_{\nu_y}\Phi^\pm(X,y)]dS_y,
 \qquad
 \Phi^\pm=\frac{e^{\pm ik|X-y|}}{4\pi|X-y|},
\]
取球外法向，X 在 \(\Gamma\) 内。正则解两式均恢复原解，出射解有 \(P^+_\Gamma S_j=0\)，故
\(P^-_\Gamma\overline S_j=0\)。注意 \(\overline S_j\) 是入射辐射型。用
\[
 \Phi^+-\Phi^-=\frac{ik}{2\pi}\int_{S^2}
                  e^{ik\omega\cdot(X-y)}d\sigma(\omega)
\]
及外域 Green 远幅公式
\[
 4\pi Y_j(\theta)=\int_\Gamma
       [S_j\partial_\nu e^{-ik\theta\cdot y}
                      -e^{-ik\theta\cdot y}\partial_\nu S_j]dS_y
\]
可得
\[
 P^+_\Gamma\overline S_j
  =(P^+_\Gamma-P^-_\Gamma)\overline S_j
   =-2ik\int_{S^2}e^{ik\omega\cdot X}\overline{Y_j(-\omega)}d\sigma(\omega).
\]
因此 \(P^+_\Gamma V\) 正是 (8) 左侧的正则解。球面与读取球有正距，核微分给出 (8)。遗漏式 (9) 的远幅项会错误地把共轭散射当作出射解。若 \(u_j=\mathcal H\mu_j\)，则 \(u_j^\natural\) 的角谱为
\[
        \mu_j^\natural=(-{\rm id})_\#\overline{\mu_j}
                  -2ik\,\overline{Y_j(-\cdot)}\,d\sigma .
\]
第二项是实解析密度，TV 至多 \(C A_j\)，不会改变反足点质量。

## 五　有限维消元的一致量词

若同一对的各列都满足第一节的误差条件，取 N 为相应各 \(N_j\) 的最小值，精确同测列约定 \(N_j=\infty\)。因 E 在复共轭下封闭，只要
\[
       \sum_j(a_j\Pi_E U_j+b_j\overline{\Pi_E U_j})=0 ,
\]
就有 \(\|V\|_{L^2(W)}\le C_q M N^{-q}\)，解析时为 \(C M e^{-cN}\)。式 (8) 保持这两类速率，任意幂的情形先用 \(q/\beta\) 即可。若所选列数（含选用的共轭列）大于 \(\dim_\mathbb C E\)，总能找到这样一套系数，且可取系数绝对值之和为一。能否保证其中指定原子不被系数消去，仍须由各列自身的支撑或秩信息另证。

特别 \(E=0\) 时单列直接恢复原入射。若 \(\dim E=1\)，单列加其共轭可取 \(|a|=|b|=1/2\) 消去投影。此时指定纯束及其反演在 d 与 \(-d\) 各有一个模 \(1/2\) 的原子，解析远幅密度不能抵消。因此精确同测的纯束必有 \(\dim E\ge2\)。本稿只给可达边界到室内再到入射的定量传递，没有排除高重室的全物理匹配。
