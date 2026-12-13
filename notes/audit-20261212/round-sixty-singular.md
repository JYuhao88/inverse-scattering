# 第六十轮　实部秩一的 Hermitian 恒等式与整壁互易性

固定 \(k>0\) 和空间维数三。把内部点 \(x\) 处的列函数排成一行 \(F=R+iH\)，其中 \(R,H\) 是实函数行。写 \(X=S+iK\) 为常 Hermitian 矩阵，\(S\) 实对称，\(K\) 实反对称。问题是非空内开集上能否有

\[
                F X F^*=c,\qquad c\in\mathbb R .
\]

两条结论的假设不同。

* **非零常数**。若 \(S\) 秩一，且 \(K\) 在 \(\ker S\times\ker S\) 上为零，则任何非零常数都不可能。这里只需要 \(R\) 在内开集解 Helmholtz 方程，\(H\) 来自紧支实测度的正弦核。列可以线性相关。
* **零常数**。在同一真实壁上用实密度作出射单层，\(S\) 可为任意秩的非零半定矩阵。若 \(\{v^t K H^t:v\in\ker S\}\) 作为实函数空间维数至多一，则零恒等式强制 \(F\) 消去 \({\rm ran}\, S\)。实线性无关的列因而排除这种恒等式。

特别地，**两实列且 \(S\) 秩一时，两条附加的核条件自动成立**。若同一实体内部的两单层列实线性无关，则所有实常数都已排除。第一条允许 \(S\) 为负半定，归一化时常数也必须同时变号。第二条不能只用第一条的局部假设。

这适用于三维声软散射，在有界光滑实体、外域连通、同一实单位方向 \(d\) 的平面波 \(e^{ikd\cdot x}\)、总场 Dirichlet 零迹及散射场出射的设定中，只要所检验的内部列具备下文相应表示即可。若列在更大连通开集上解 Helmholtz 方程，恒等式和线性关系能在该集各内开集之间传播。这里不假设两个远场相等会自动产生上述奇异 \(X\)。真实平面波的秩一复证书 \(aa^*\) 在 \(\Re a,\Im a\) 独立时有秩二的实部，仍不被这里的秩一结论排除。

## 一　非零常数不可能

设各虚部为
\[
 H_j(x)=\int \frac{\sin(k|x-y|)}{4\pi |x-y|}\,d\mu_j(y)
\]
在内开集上的限制，\(\mu_j\) 为实有限紧支符号测度，核在原点取连续值。变换 \(F\mapsto FB,\ X\mapsto B^{-1}XB^{-t}\) 中 \(B\) 为常实可逆矩阵，保持恒等式与核条件。必要时同时将 \(X,c\) 变号，可令 \(S={\rm diag}(1,0,\ldots,0)\)。此时 \(K\) 仅首行首列可非零。展开时混合项符号是 \(+2RKH^t\)。记
\[
 h=H_1,\qquad g=\sum_{j>1}K_{1j}H_j,\qquad
 \ell=\sum_{j>1}K_{1j}R_j,\qquad U=R_1+g,\qquad V=2\ell-h .
\]
于是
\[
                   U^2-hV-g^2=c.                                      \tag{1}
\]

### 1. 只延拓一列，避免除以虚部

对两 Helmholtz 解的乘积作用 \(\mathcal L=(\Delta+2k^2)/2\)，得到梯度内积。迭代 \(a\) 次得到有序 \(a\) 阶导张量收缩。因此在内球上
\[
       |\nabla^a U|^2=c k^{2a}+|\nabla^a g|^2+
                                   \nabla^a h:\nabla^a V .
\]
正弦核是 \(k/(4\pi)\) 乘平面波在概率球面上的平均，故 \(g,h\) 的 \(a\) 阶导张量范数至多 \(C k^a\)。固定内点，实解析性给 \(V\) 的相应界 \(C^{a+1}a!\)，已吸收张量维数。于是 \(|\nabla^a U|\le C_1^{a+1}\sqrt{a!}\)。其 Taylor 级数全空间收敛，给出实整 Helmholtz 延拓。

若 \(h\equiv0\)，则 \(U^2=c+g^2\) 全局成立且 \(g=O(1/r)\)。\(c<0\) 不可能，\(c>0\) 时 \(U\) 恒号且趋向非零常数，把方程平移至无穷远并在固定球取分布极限即矛盾。

设 \(h\not\equiv0\)，令 \(J=h\nabla U-U\nabla h\)。这是整实无散向量场。由 (1) 的一阶导式替去 \(2U\nabla U\)，由 \(\mathcal L\) 的乘积式替去 \(|\nabla U|^2\)，再用 (1) 消去 \(hV\)，得到
\[
    |J|^2=|h\nabla g-g\nabla h|^2+
                        c(k^2h^2+|\nabla h|^2).                        \tag{2}
\]
两端均整，故全局相等。这里没有把 \(V\) 延拓到全空间。

### 2. 固定角片上的远区零面

相应出射层在 \(x=r\omega\) 的远区可写成 \(r^{-1}e^{ikr}A(1/r,\omega)\)。紧支性保证 \(|r\omega-y|-r\) 与 \(r/|r\omega-y|\) 都在 \(1/r=0\) 光滑展开并可对角变量求导。若 \(A(0,\cdot)\) 恒零，则测度在 \(k\mathbb S^2\) 上的 Fourier 变换恒零，正弦平均给 \(h\equiv0\)。故可固定一个闭包上振幅不为零的小连通角片，在其上选光滑辐角，使
\[
 h=r^{-1}\rho(1/r,\omega)\sin(kr+\theta(1/r,\omega)),\qquad
 \rho=\rho_0+\rho_1/r+O(r^{-2}),\qquad \inf\rho_0>0 .
\]
以下估计在该角片一致。由 \(g,\nabla g=O(1/r)\) 及 \(k^2 h^2+|\nabla h|^2=k^2\rho_0^2/r^2+O(r^{-3})\)，(2) 立即排除 \(c<0\)。若 \(c>0\)，则
\[
                     |rJ|=\sqrt c\, k\rho_0+O(1/r).                  \tag{3}
\]

取大正整数 \(n\)，用相位 \(kr+\theta(1/r,\omega)=n\pi+s\) 定义图 \(r_n(s,\omega)\)，\(0\le s\le\pi\)。相位径向导数 \(k+O(r^{-2})\)，所以远区图唯一，\(r=n\pi/k+O(1)\)，其角导数及 \(s\) 导数一致有界。写 \(J=J_r\omega+J_T\)，向增大半径方向的图面通量按单位立体角的密度为
\[
 B_n(s,\omega)=r^2J_r-rJ_T\cdot\nabla_{\mathbb S^2} r .
\]
两端 \(s=0,\pi\) 都有 \(h=0,\ \partial_r h\ne0\)。由 (2) 得 \(U^2=c+g^2\)，故 \(J=-U\nabla h\) 法于图且径向符号在每端各自恒定。因为 \(|U|=\sqrt c+O(r^{-2})\)、\(|\partial_r h|=\rho(k+O(r^{-2}))/r\)，而端点的图面因子为 \(1+|\nabla_{\mathbb S^2}r|^2/r^2\)，有
\[
 B_n(s,\omega)=\sigma_n(s)\sqrt c
                 \left(k\rho_0 r+k\rho_1+O(r^{-1})\right),
                 \qquad s=0,\pi .                                    \tag{4}
\]
两端的常数项 \(k\rho_1\) 相同，不能把这个精度降成未知的 \(O(1)\)。

### 3. 无散条件迫使角向通量太小

对任意片内紧支光滑角权 \(\phi\)，在两图间用散度定理，
\[
 \int\phi(B_n(s)-B_n(0))\,d\omega
   =\int\!\!\int_{r_n(0,\omega)}^{r_n(s,\omega)}
            rJ_T\cdot\nabla_{\mathbb S^2}\phi\,dr\,d\omega.               \tag{5}
\]
由 (3) 右侧一致为 \(O_\phi(1)\)。取固定非零非负权，(4) 表明两端符号对大 \(n\) 必须相同，记为 \(\sigma_n\)。在中间各图有 \(B_n(s)=(n\pi/k)\,rJ_r+O(1)\)。因此对任意非负角权 \(\psi\)，由 (3) 至 (5)，
\[
    \int \psi\big(|rJ|-\sigma_n rJ_r\big)\,d\omega = O_\psi(1/n)
\]
且对 \(s\) 一致。被积差非负，乘以一致有界的 \(|rJ|+\sigma_n rJ_r\) 得 \(\int\psi |rJ_T|^2=O_\psi(1/n)\)。令 \(\psi\) 在 \(\nabla\phi\) 支撑上为一，将 (5) 右端改用 \(s\) 积分并用 Cauchy 不等式，得到两端通量差为 \(O_\phi(n^{-1/2})\)。但由 \(r_n(\pi)-r_n(0)=\pi/k+O(n^{-2})\)，(4) 给出同一差为 \(\sigma_n\sqrt c\,\pi\int\phi\rho_0\,d\omega+O_\phi(n^{-1})\)，对非零非负权其绝对值有正下界，矛盾。

**审查记录**　[事实 d497a0396b707ba8](../../experiments/danus/signed-runs/round60-singular/d497a0396b707ba8.md)，[核验 abce83143452334d](../../experiments/danus/signed-runs/round60-singular/receipt.json)。这是原生 Danus 独立文本审查，未作 Lean 内核验证。

## 二　零常数需要真实整壁数据

现在设 \(D\subset\mathbb R^3\) 为有界连通光滑域，外域连通，\(q_j\in C^\infty(\partial D;\mathbb R)\) 作用在整个同一壁上。在整个 \(D\) 中要求
\[
 F_j(x)=\mathcal S^+q_j(x)=
        \int_{\partial D}\frac{e^{ik|x-y|}}{4\pi |x-y|}q_j(y)\,dS_y .
\]
假定 \(S\) 非零半定，且 \(\{v^tKH^t:v\in\ker S\}\) 的实维数至多一。这既包括 \(\dim\ker S\le1\)，也包括全部 \(H_j\) 只张成一维或更少的情形。按第一节的实合同与整体变号令 \(S={\rm diag}(I_p,0)\)。该变换中 \(H^t\mapsto B^t H^t\)，故核条件和结论等价变换。再对最后 \(m-p\) 个坐标正交旋转，使 \(G=KH^t\) 满足 \(G_j\equiv0\) 对所有 \(j>p+1\) 成立。沿用新坐标下的密度记号。恒等式在连通域 \(D\) 中处处成立，写成
\[
       \sum_{j\le p}(R_j^2+H_j^2)+2\sum_{j\le m}R_jG_j=0 .             \tag{6}
\]

### 1. 延拓前 \(p\) 个实部

将前 \(p\) 个平方配成 \((R_j+G_j)^2\) 移到左边，剩余各积至少有一个 \(H_i\) 或 \(G_i\) 因子。用第一节的 \(\mathcal L^a\) 取有序导数收缩，左边各项非负，右边每项中至少一个张量为 \(O(k^a)\)，另一个至多为 \(C^{a+1}a!\)。故每个 \(R_j\) 在 \(j\le p\) 时均有相同的平方根阶乘估计并整延拓。

### 2. 唯一剩余列在奇异零点处也可相除

若 \(h=G_{p+1}\) 存在且不恒零，(6) 给出 \(hR_{p+1}=P\)，其中 \(P\) 已是全空间实解析函数。在 \(D\) 中 \(h\ne0\) 处对 \(P/h\) 写 Helmholtz 方程，清分母，再由实解析性传到全空间，得
\[
 h^2(\Delta+k^2)P-2h\nabla h\cdot\nabla P+
                     (2|\nabla h|^2-h\Delta h)P=0 .
\]
因此 \(P\) 在 \(h\) 的所有实正则零点消失。

取 \(h\) 的任意实零点作原点，令 \(L\) 为首个非零齐次 Taylor 项，次数 \(\ell\ge1\)，方程给 \(\Delta L=0\)。若 \(L=AB\) 有非常数不变号实齐次因子 \(A\)，则球谐正交给 \(\int_{\mathbb S^2}LB=0\)，但 \(AB^2\) 不变号且不恒零，矛盾。因此 \(L\) 无重因子，且每个实不可约因子都变号。

每个这样的因子都有避开其余因子的开正则实零片。具体地，连接该因子异号的两点，略动两点保证方向避开所有因子的零锥。取此方向为末坐标轴，各因子视作以其余坐标的有理函数为系数的一元多项式，首项系数为非零常数。由 Gauss 引理，其判别式及两两结式都不恒零。一族平行线仍保持异号，可取一条使上述量全不为零。由其上单实根和隐函数定理得到所需开片。若一个多项式在该片上消失，则它与此因子的结式在横向开集恒零，因此被此因子整除。

在 \(L\) 的每一非原点正则实零点 \(y\)，对 \(t^{-\ell}h(tz)\) 在 \(t=0,z=y\) 用隐函数定理，可得趋向 \(y\) 的 \(z(t)\)，使 \(t z(t)\) 在小非零实 \(t\) 时为 \(h\) 的正则实零点。故 \(P\) 的最低非零齐次项在这些 \(y\) 上消失，被 \(L\) 的每个实不可约因子整除，遂被 \(L\) 整除。从 \(P\) 减去 \(h\) 乘该齐次商，仍保有正则实零点上的消失性。逐次提升消失阶，得到形式幂级数整除。在 \(L\) 非零的某方向作 Weierstrass 预备和解析除法，形式余式唯一性保证解析余式为零。故 \(P/h\) 在所有实点可解析延拓，局部商在交叠处相容，满足 Helmholtz 方程并在 \(D\) 上与 \(R_{p+1}\) 一致。

### 3. 与正弦核的球平均配对

对任意全实空间处处正则的实 Helmholtz 解 \(W\) 及同壁实密度 \(q\)，记 \(H_q=\Im\mathcal S^+q\)。有
\[
 \lim_{A\to\infty}\frac1A\int_{|x|<A} W(x) H_q(x)\,dx
                 =\frac1{2k}\int_{\partial D}q(y)W(y)\,dS_y .             \tag{7}
\]
这里允许 \(W\) 无穷远增长。用通常面积测度的实正交归一球谐 \(Y_{\ell b}\)，取球面投影并在原点选正则支，
\[
 W(r\omega)=\sum_{\ell,b} w_{\ell b}j_\ell(kr)Y_{\ell b}(\omega),
 \qquad
 H_q(r\omega)=k\sum_{\ell,b} b_{\ell b}j_\ell(kr)Y_{\ell b}(\omega),
\]
\[
 b_{\ell b}=\int_{\partial D}q(y) j_\ell(k|y|)Y_{\ell b}(\widehat y)\,dS_y .
\]
第二式来自正弦核的平面波平均，原点按连续值解释。设壁在半径 \(M\) 球内，固定 \(L>2M\)。对 \(0\le z\le kL\) 由球 Bessel 级数有 \(j_\ell(z)=z^\ell(1+O_{kL}(1/\ell))/(2\ell+1)!!\)。由 \(W(L\omega)\) 的球面平方可积性及 \(\sum_b Y_{\ell b}^2=(2\ell+1)/(4\pi)\)，得到大 \(\ell\) 时
\[
       \sum_b |w_{\ell b} b_{\ell b}|
                    \le C\sqrt{2\ell+1}(M/L)^\ell .
\]
同一估计也给出 \(W\) 在源上的球谐级数一致收敛。若个别低阶 \(j_\ell(kL)\) 为零，无需对这些项作除法。

对所有实 \(z\)，从平面波的 Legendre 积分式分部得 \(|z j_\ell(z)|\le 1+\ell\)，因为 \(|P_\ell|\le1\)，总变差至多 \(2\ell\)。这给 \(A^{-1}\int_0^A r^2j_\ell(kr)^2\,dr\) 关于 \(\ell\) 的一致多项式界。固定 \(\ell\) 后用正弦渐近，极限为 \(1/(2k^2)\)。球面正交、径向积分与支配收敛给出 (7)。

### 4. 混合项在整壁上相消

去掉 \(G_j\equiv0\) 的混合项后，(6) 的所有函数均已整延拓。对 \(B_A\) 积分除以 \(A\)。设 \(q'_j=\sum_i K_{ji}q_i\)，则 \(G_j=H_{q'_j}\)。由 (7)，
\[
 \lim_{A\to\infty}\frac1A\int_{B_A}\sum_j R_jG_j
     =\frac1{2k}\sum_{j:G_j\not\equiv0}\int_{\partial D}q'_j R_j .
\]
右边的整延拓迹与原单层迹因连续性一致。对于缺失的项，\(G_j\equiv0\) 由球面表示和有限测度 Fourier 变换单射性推出 \(q'_j\) 的出射单层远场为零。Rellich 引理、外域连通性和单层连续性给 \(\mathcal S^+q'_j|_{\partial D}=0\)。所以即使不延拓该 \(R_j\)，也有
\[
          \int_{\partial D}q'_j R_j
             = \int_{\partial D} q_j\Re\mathcal S^+q'_j=0 .
\]
这个等式来自余弦核的对称性，核在光滑壁上局部可积。把缺失项补回后，同一对称性及 \(K^t=-K\) 使总和为零。

因此 (6) 中平方和的球积分除以 \(A\) 必趋于零。若其中任何一个实整场不为零，取其非零球谐系数一项，径向渐近给严格正的下极限，矛盾。这说明 \(j\le p\) 时 \(R_j=H_j=0\)。回到原坐标便是 \(F\,{\rm ran}\,S=0\)。

**审查记录**　[原提案](../../experiments/danus/signed-runs/round60-singular-zero/proposal.json) 的[独立文本意见](../../experiments/danus/signed-runs/round60-singular-zero/gateway-error/verification.json) 为 correct。原生 Danus 在写入阶段返回 HTTP 500，[回执](../../experiments/danus/signed-runs/round60-singular-zero/gateway-error/receipt.json) 无事实 ID，故此处按未入图书面证明保留，未作 Lean 核验。

## 三　补充及边界

以下两个观察未单独送审。

1. 在第二节条件下，如果 \(S\) 归一化为正半定后 \(c<0\)，同一论证也能直接排除。配方后常数只增加有界指数型的导数收缩项 \(c k^{2a}\)，相除及球平均不变。最终左侧是非负平方和加趋零项，右侧是 \(4\pi c A^2/3\)，趋于负无穷。
2. 抽象局部假设不足以排除零常数。取两个实线性无关的正弦核场 \(H_1,H_2\) 及 \(a\ne0\)。令 \(F_1=iH_1,\ F_2=-H_1/(2a)+iH_2,\ S={\rm diag}(1,0),\ K_{12}=-a\)。直接展开给 \(F X F^*=0\)，两列实线性无关。第二节说明这样的实部不能同时来自同一壁相应实密度的出射单层。

对严格星形支撑壁，另见[角阶求和的独立推论](round-sixty-star.md)，其中不要求核方向的混合函数至多一维。
