# 第 1401 轮　横交楔谱的复核与有限球谐多重近似模

按 [横交楔稿](edge-1401.md) 的记号，已读至角向式 (3) 并独立验算其后的估计。原方案成立。另可将存在性推进到下述带计数的结论。这里没有使用数值计算。

## 一　有限阶的结论

仍设有公开横交点。记 \(E_N=\mathcal H\Pi_N L^2(S^2)\subset\mathcal V\)，在 \(\mathcal V\) 取 a 内积，\(P_N\) 为到 \(E_N\) 的 a 正交投影，\(M_N=P_N M|_{E_N}\)。存在 \(\beta>0,C,N_0\)，使对每个 \(N\ge N_0\)、每个 \(\lambda\in[-1,1]\)，有子空间 \(L_{N,\lambda}\subset E_N\)，维数至少 \(N^\beta\)，且
\[
  \|(M-\lambda)h\|_a+\|(M^*-\lambda)h\|_a
                 \le \frac C{\log N}\|h\|_a \qquad (h\in L_{N,\lambda}).        \tag{A}
\]
各常数均可独立于 \(\lambda\)。故 \(M_N-\lambda I\) 至少有这么多个小于等于 \(C/\log N\) 的奇异值，\(\Re M_N\) 在 \([\lambda-C/\log N,\lambda+C/\log N]\) 中至少有这么多个本征值。也可先消去任意少于子空间维数的有限多个线性约束，维数只损失其个数。这里是以两实体内能量作定标，不能据此直接对未定标远幅或点入射计数。近零计数与前稿的主阶结论并无冲突。

## 二　接口复核

横交点处由两有号距离及轴坐标确可同时拉平，微分在基点取正交，径向和角向的欧氏能量模型在 \(|z|\le L^{-1},\,r\le e^{-L}\) 内只产生 \(O(1/L)\) 的型误差。公开单面与横交领均满足 \(\Omega\) 的整条内领落在 \(D_1\cup D_2\)。这以及 Rellich 紧性、开集唯一延拓、内点估计给 a 与 \(\mathcal V\) 上的一阶范数等价。双面齐次解的 Herglotz 稠密性可照原稿：湮灭泛函的 \(H^{-1}\) 源之出射解在 G 消失，故在 \(\Omega\) 中为零迹测试。原稿的 \(M=J_0+\) 紧及核的逐室单射成立。特别应使用所有室同时为零才拼合，无须从 \(H^1(\Omega)\) 自动得到跨壁解芽。光滑交圈对数截断的零容量论证正确。

下面用到稍强的余项。置
\[
 d(h)=\sum_i\big(\|h\|_{L^2(D_i)}+\|\gamma_i h\|_{L^2(\Gamma_i)}\big).
\]
则
\[
 \|(M-J_0)h\|_a+\|(M^*-J_0)h\|_a\le C d(h).                         \tag{B}
\]
由 [原始差稿](weyl-1401.md) 的法导表示，记 \(\Lambda_i^0,\Lambda_i^+\) 为内调和与外出射 DtN，\(v=h-\) 同迹调和提升。相应每侧项
\[
 \tfrac12\langle\gamma_i f,q_i(h)\rangle-a_i(f,h)
  =-\tfrac12\langle\gamma_i f,(\Lambda_i^0+\Lambda_i^+)\gamma_i h
                                    +\partial_\nu v\rangle
    -(1+k^2)\langle f,h\rangle_{D_i}.
\]
前一算子为零阶，\(\|\partial_\nu v\|_{H^{1/2}}\le C\|h\|_{L^2}\)，故得第一项。另一项可用 \(M^*=\mathcal C M\mathcal C,\ \mathcal C h=\bar h\)，由原稿互易性，\(J_0\) 实。法导公式对所有 \(\mathcal V\) 元由稠密性延拓。

## 三　同一楔中许多不交的角模

取 \(s=\log r,\ \ell=e^{-L/2}\)，\(L\to\infty\)。在 \(|z|<L^{-1}\) 放置 \(m_L\ge c e^{L/2}/L\) 个不交长 \(\ell\) 的开区间，各取实光滑紧支包 \(\zeta_j(z)\)，以固定包缩放归一于二范数。任取其单位线性组合 \(\zeta\)，则 \(\|\zeta\|_2=1,\ \|\zeta^{(p)}\|_2\le C_p\ell^{-p}\)。取固定非零实 \(\chi\in C_c^\infty(-2,-1)\)，写 \(\chi_L(s)=\chi(s/L)\)。

对 \(0<|\lambda|\le1-L^{-1}\) 取
\[
 t=\operatorname{arctanh}(|\lambda|)/(\Theta-\pi),\qquad
 \sigma=-\operatorname{sign}\lambda,\qquad
 f(\theta)=\frac{e^{\sigma t\theta}}{\|e^{\sigma t\cdot}\|_{L^2(0,\Theta)}} .
\]
\(t\le C\log L\)。对 \(\lambda=0\)，取 \(t=0,\ f=\Theta^{-1/2}\)。其余 \(\lambda\) 先夹到上述闭区间，最后只多 \(1/L\) 的误差。按原稿取
\[
 b=1_{D_1}-1_{D_2}-\lambda(1_{D_1}+1_{D_2}),\qquad
          B_0=bf-g,\quad B_1=bf'-g',
\]
这里指角区间的示性函数。对 \(t>0\)，原稿角向式 (3) 的证明正确。由以 g 自测的 Riesz 估计和 \(f'=\sigma t f\)，
\[
  \|g'\|_2+t\|g\|_2\le C t,\quad
  \|B_0\|_2\le C,\quad \int B_0=0,\quad
  \int(t^2 B_0\bar p+B_1\bar p')=0\quad(p\in H^1(0,\Theta)).
\]
\(t=0\) 时直接取 \(g=0\)，最后两个等式成立，因为两区间长同为 \(\pi\)。故零值无需先取闭包。

取
\[
 A_L=\frac1{\sqrt L(t+L^{-1})},\quad
 u=A_L\,\zeta(z)\chi_L(s)e^{its}f(\theta),\qquad
 u_0=A_L\,\zeta(z)\chi_L(s)e^{its}g(\theta).
\]
在图外补零。\(u_0\in H^1_0(\Omega)\)。平面部分的欧氏能量为 \(\int(|u_s|^2+|u_\theta|^2)\,ds\,dz\,d\theta\)，等于
\(A_L^2(L^{-1}\|\chi'\|_2^2+2Lt^2\|\chi\|_2^2)\)，上下有界。轴导与体二范数之和至多 \(C L e^{-L/2}\)，两张真壁的二范数至多 \(C L(1+t)^{1/2}e^{-L/2}\)。同理 \(u_0\) 的一阶范数有统一上界。于是 \(c\le\|u\|_a\le C,\ d(u)=o(1/L)\)，此处自然地对非解 u 使用积分式 a。

对任意 \(v\in\mathcal V\)，在 \(\sum_i(\pm1-\lambda)a_i(v,u)\) 中减去零量
\(\int_\Omega(\nabla\bar v\cdot\nabla u_0-k^2\bar v u_0)\)。拉平几何的误差为 \(O(L^{-1})\|v\|_{H^1}\)，体项及轴向项更小。剩下的平面能量项先在 s 分部，再用角等式，恰为
\[
 -A_L\int \zeta e^{its}(2it\chi_L'+\chi_L'')B_0\,\bar v\,
                                            ds\,dz\,d\theta.       \tag{C}
\]
此系数按 \(ds\,dz\,d\theta\) 的二范数至多
\(C(t/L+L^{-2})/(t+L^{-1})=C/L\)。由于 \(\int B_0=0\)，可去掉 v 的角均值，用角向 Poincaré 控制到 \(\|\partial_\theta v\|_{L^2(ds\,dz\,d\theta)}\)。这证明
\[
       \left|\sum_i(\pm1-\lambda)a_i(v,u)\right|
                                      \le C L^{-1}\|v\|_a.          \tag{D}
\]
这里 \(\pm1\) 随 i 取 \(+1,-1\)，减零量时不用 v 本身有零迹。

## 四　定量投影到真 Herglotz 波

以下直接以 \(H^1(\Omega)\) 对 \(E_N\) 作投影，兼作真解修正。先证明存在 \(b_*>0\)，对任意单位线性泛函 \(\psi\in(H^1(\Omega))'\) 消去 \(E_N\)，令 w 为其全空间限制源满足 \((-\Delta-k^2)w=\psi\) 的出射解，则在固定包围球内
\[
 \|w\|_{H^1}\le C,\qquad
        \|\gamma w\|_{L^2(\partial\Omega)}
                    +\|w\|_{L^2(G\cap B_R)}\le C N^{-b_*}.          \tag{E}
\]
第一界可将自由基本解分为 Yukawa 核和局部二阶弱导数可积的差核，后者以 \(H^{-1}\) 源写成二范数函数及一阶导的和即可。对外球球谐展开，远幅的所有次数 \(\le N\) 为零，因为方向翻转保持次数，且源湮灭所有这些 Herglotz 波。故从固定内包围球到两倍半径的球带，全部剩余 Hankel 比值 \(O(e^{-cN})\)，由正定固定半径带上的大阶式
\(|h_j^{(1)}(x)|\asymp(2j-1)!!/x^{j+1}\)。给内球迹的二范数用第一界。这给一个 G 内固定球的指数小量。

再由三球传播到 G 内小球。明确地，有限个 Lipschitz 边图中，点距边界至少 \(\delta\) 时，可先在指向 G 的图竖线上逐级增加高度，球半径与高度成固定小比例，相邻球可以由固定的三球半径比逐步覆盖，只需 \(O(1+|\log\delta|)\) 步。剩余固定紧集用 G 连通和有限覆盖连到原小球。对 \(e^{k x_4}w(x)\) 用四维调和球均值二范数的对数凸性，每步小量指数只乘固定 \(0<q<1\)；大球均值由第一界至多 \(C\delta^{-C}\)。故所有距壁至少 \(\delta\) 的点一致至多 \(C\delta^{-C}\exp(-cN\delta^{a})\)，某固定 \(a>0\)。取 \(\delta=N^{-\epsilon}\)，\(a\epsilon<1\)。在各图从高度 \(\delta\) 以一维基本定理和梯度二范数返回底面，迹误差至多 \(C\sqrt\delta\)。同法控制其下薄领的体二范数。这就证明 (E)，常数仅用固定几何、k 及包围球。

将 u 以同一公式平滑延至全空间的 \(\tilde u\)，角变量在 \([0,\Theta]\) 稍大而长度小于 \(2\pi\) 的开区间上延续指数并截断。轴包及径向包不变。因 \(t\le C\log L,\ r\ge e^{-2L}\)，按链式法则有
\[
                         \|\tilde u\|_{H^2}\le C e^{C_4 L}.          \tag{F}
\]
不同轴支撑不交，故该界对上述任意单位线性组合统一。

在双线性配对中
\(\psi(u)=\int(\nabla w\cdot\nabla\tilde u-k^2w\tilde u)\)。
G 部分将导数移到 \(\tilde u\)，由 (E)、(F) 其绝对值至多 \(C e^{C_4L}N^{-b_*}\)，包括边界项。在 \(\Omega\) 内拉平做同第三节的分部，此时无需 g，角部用 \(f''=t^2 f\)。两端出现的角边界项可按下式处理。具体平面项为
\[
 \begin{split}
 &-A_L\int\zeta e^{its}(2it\chi_L'+\chi_L'') f w\,ds\,dz\,d\theta\\
 &\qquad +A_L\int\zeta e^{its}\chi_L
                       [ f'(\theta)w ]_{\theta=0}^{\Theta}\,ds\,dz .
 \end{split}
\]
在支撑上两端的 \(L^2(ds\,dz)\) 迹至多 \(C e^L N^{-b_*}\)，因为 \(ds=dr/r\) 而面元与 \(dr\,dz\) 可比。故第二行受 \(C e^{C_5 L}N^{-b_*}\) 控制。第一行系数仍为 \(O(1/L)\) 于二范数，尽管没有角均值抵消，仍由
\(\|w\|_{L^2_\theta}\le C(\|w_\theta\|_2+|w(0)|)\)
得到 \(C/L+C e^{C_5 L}N^{-b_*}\) 的总界。度量、轴及体项与第三节一致。综上
\[
       \operatorname{dist}_{H^1(\Omega)}(u,E_N)
        \le \sup_{\|\psi\|\le1,\ \psi(E_N)=0}|\psi(u)|
        \le C/L+C e^{C_6 L}N^{-b_*}.                               \tag{G}
\]
此处未假定 \(k^2\) 脱离 \(\Omega\) 的 Dirichlet 谱。

## 五　多重度和端点

取 \(L=c_0\log N\)，固定 \(0<c_0<b_* /(2C_6)\)。令 h 为 u 在 \(H^1(\Omega)\) 中到 \(E_N\) 的正交投影。由 (G)，\(\|h-u\|_{H^1(\Omega)}\le C/L\)，故所有组合均保持统一的 a 范数下界。投影后维数仍为 \(m_L\ge N^\beta\)，例如取 \(\beta=c_0/4\)。由 (D) 及 (B) 得 (A)。特别在零点无需用极限 t 代替实构造。与 \(\lambda\) 接近两端点时的 \(t=O(\log L)\) 增长在 (F) 中已吸收。

取任意固定 \(\lambda\) 的任意上述单位列，因 u 的支撑缩向基点而一阶范数有界，且修正强趋零，故在 \(\mathcal V\) 弱趋零。这亦直接给原稿的全部 Fredholm 本质谱下界及有限真核外无界逆。反向由原稿的紧扰动上界。角密度在球面的范数未作有界控制，这些序列不足以产生方向点质量。
