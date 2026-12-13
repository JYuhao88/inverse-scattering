# 第六十轮　两列物理内场的值比、入射方向和旋转轴

[双壁完整组装](round-thirty-eight-assembly.md) · [二维对角判据](round-two-diagonal.md) · [本轮可见双模反模型](round-sixty-counter.md) · [独立英文提案](../../experiments/danus/signed-runs/round60-projective/proposal.json)

## 1　判据只用一阶导数

固定 \(k>0,\ d\in S^2\) 实。设 \(D\subset\mathbb R^3\) 为非空有界连通光滑实体，外域连通。令
\[
 p(x)=e^{ikd\cdot x},\qquad U=p+s,\qquad
 q=\partial_\nu U,\qquad s(r\omega)=\frac{e^{ikr}}r A(\omega)+O(r^{-2}).
\]
这里 \(U\) 解外域 Helmholtz 方程，壁上零迹，\(s\) 为 Sommerfeld 出射场，\(\nu\) 从实体指向外域。以 \(S^\pm\) 记核为 \(e^{\pm ik|x-y|}/(4\pi |x-y|)\) 的单层势。

在实体内部取两列
\[
 F_1=S^+\Re q,\qquad F_2=S^+\Im q,\qquad
 W=F_1\nabla F_2-F_2\nabla F_1,\qquad J=i W\times\bar W .
\]
叉积双线性。\(J\) 是实向量。令 \(L\) 为它在任一非空内开集上的实线性张成。两列作任意常系数可逆复变换，\(W\) 乘变换的行列式，\(J\) 乘行列式模平方，因而 \(L\) 不变。

**方向与分类。**
\[
                        d^\perp\subseteq L.                       \tag{1}
\]
且 \(L=d^\perp\) 当且仅当以下至少一项成立。

* 记 \(C(\omega)=\overline{A(-\omega)}\)，则 \(A,C\) 关于复数线性相关。等价地，两个实壁密度的出射远幅之复秩为一。这还要求 \(k^2\) 为该实体内的 Dirichlet 特征值。
* 实体在绕某条平行于 \(d\) 的直线的所有旋转下保持不变。

其余情况必有 \(L=\mathbb R^3\)。对单位向量 \(n\)，条件 \(n\in L^\perp\) 的准确含义是 \(J\cdot n\equiv0\)。等价地，在 \(F_1\ne0\) 的一小片上，把复数值比 \(F_2/F_1\) 视作两个实函数，它们沿平面 \(n^\perp\) 的二维 Jacobian 恒为零。此处说的是一片上的恒等式，不能从单个点的导数退化推出方向限制。

## 2　实密度与整延拓

将总场在 \(D\) 内补零，其分布源 \((\Delta+k^2)U\) 为 \(q\,dS\)。因此 \(s=-S^+q\) 于外域，\(S^+q=p\) 于内域。若 \(\Re q,\Im q\) 实线性相关，某一入射实相对应的总场实相将有零 Cauchy 数据，由唯一延拓与远区衰减矛盾。两实密度也复线性无关。若某单层组合在实体内部为零，则迹连续、外域唯一性与法导跳跃给对应密度为零。故两内场复独立。

由表示
\[
 A(\omega)=-\frac1{4\pi}\int_{\partial D} e^{-ik\omega\cdot y}q(y)\,dS_y
\]
可知 \(-S^+q,-S^+\bar q\) 的远幅分别为 \(A,C\)。\(A\ne0\)，否则 Rellich 与入射在壁上处处非零矛盾。若远幅秩一，取非零的无辐射密度组合，单层在外域为零而内部非零，由迹连续得到所述内共振。

令
\[
 h=(S^+-S^-)\bar q
     =-2ik\int_{S^2} e^{ik\omega\cdot x} C(\omega)\frac{dS_\omega}{4\pi}.
\]
它是整 Helmholtz 解，且在实空间无穷远连同任意固定阶导数均为 \(O(1/r)\)。如果 \(h=0\)，则 \(-S^+\bar q\) 在远区既出射又入射，其远幅 \(C=0\)，矛盾。两列在内部的组合有整延拓
\[
                    F_1+iF_2=p,\qquad F_1-iF_2=\bar p+h .           \tag{2}
\]
延拓的是内域限制，延拓后不把原来的出射场当作整场。令
\[
       \phi=\frac{F_1-iF_2}{F_1+iF_2}
         =e^{-2ikd\cdot x}(1+p h),\qquad
                       \nabla\phi=-2i W/p^2 .                       \tag{3}
\]
于是 \(i\nabla\phi\times\overline{\nabla\phi}\) 是 \(J\) 的正倍数。它沿给定法向的分量等于对应二维实 Jacobian 的两倍。在另一值比图 \(F_2/F_1\) 上直接用商法则即可。实解析性把固定分量在开片上的恒零传到全实空间，故 \(L\) 不依赖选片。

## 3　固定平面的退化迫使入射与它正交

反设在平面 \(E\) 的方向上值比 Jacobian 恒为零，而 \(d\) 在 \(E\) 的投影非零。以投影方向为实单位向量 \(e\)，取平面内与它正交的实单位向量 \(v\)，法向 \(n\)。写 \(x=u e+t v+w n\)。当 \(t\) 足够大时，对全部实 \(u,w\) 有
\[
 \Theta=-2kd\cdot x+\Im\log(1+p h),\qquad
 |\phi|>\tfrac12,\qquad \partial_u\Theta<-k\,d\cdot e<0.
\]
对数取一附近的分支。固定 \(w\) 和任意实相位 \(\Theta_0\)。随 \(u\) 变化，\(\Theta\) 严格递减且取遍实轴，故水平线 \(\Theta=\Theta_0\) 是对所有充分大 \(t\) 定义的单值光滑图 \(u=u(t)\)。极坐标 Jacobian 退化给 \(|\phi|\) 沿图导数为零。沿图到无穷远，\(|\phi|\to1\)，故图上恒为一。这些图填满一个半空间，实解析性给出 \(|\bar p+h|=1\) 处处成立。

常模 Helmholtz 解的局部实相位 \(\xi\) 满足 \(\Delta\xi=0,\ |\nabla\xi|^2=k^2\)。取 Laplacian 得 \(\nabla^2\xi=0\)，所以它是单一行波。又两个行波相差一个衰减项只能完全相同，沿射线比较即可。由此 \(h=0\)，与第 2 节矛盾。因此任何满足该退化条件的实平面必为 \(d^\perp\)，即得 (1)。

## 4　横向退化时的两阶出射展开

取 \(d\) 为竖轴，球面纬度 \(t=d\cdot x/r\)，方位角 \(\theta\)，记 \(v=\sqrt{1-t^2}\)，圆柱半径 \(\rho=rv\)，高度 \(z=rt\)。若 \(L=d^\perp\)，因为 \(p\) 在每一水平面恒定，式 (3) 给出
\[
       \partial_\rho h\,\partial_\theta\bar h-
                    \partial_\theta h\,\partial_\rho\bar h=0 .          \tag{4}
\]
在远区写 \(f=-S^+q,\ g=-S^+\bar q\)，于是 \(h=-g+\bar f,\ \bar h=-\bar g+f\)。这一步没有把共轭出射场错当作出射场。实远区有
\[
 f=\frac{e^{ikr}}r(A+A_1/r+O(r^{-2})),\qquad
 g=\frac{e^{ikr}}r(C+C_1/r+O(r^{-2})).
\]
紧支壁上显式核对 \(1/r\) 的展开允许逐项求导。代入径向 Helmholtz 方程，
\(A_1=\Delta_S A/(2ik),\ C_1=\Delta_S C/(2ik)\)，这里球面 Laplacian 取负谱。

把两式代入 (4)，在固定方向逐次取 \(r^{-2},r^{-3}\) 系数。每阶只有三种频率 \(2k,0,-2k\)，令 \(r\to\infty\) 时 \(e^{2ikr}\) 沿任意给定相位取值即可逐个分离。因此 \(\partial_\rho f\,\partial_\theta g-\partial_\theta f\,\partial_\rho g\) 的前两项系数均为零，因为只有这一乘积给出 \(2k\) 振荡项。

在两远幅均非零且避开轴的一个角矩形内，除以 \(f^2\) 得
\[
 \frac{\partial_\rho f}{f}\partial_\theta(g/f)
          -\frac{\partial_\theta f}{f}\partial_\rho(g/f)=O(r^{-2}).
\]
固定 \(z\) 的径向偏导满足 \(\partial_\rho r=v,\ \partial_\rho t=-tv/r\)。常数项给 \(\partial_\theta(C/A)=0\)，写 \(c(t)=C/A\)。若它在某开矩形为常数，由解析性得到秩一分支。否则缩到 \(c'\ne0\) 的矩形。球面 Laplacian 的乘积法则给
\[
 \frac gf=c+\frac{c_1}{r}+O(r^{-2}),\qquad
 c_1=\frac{\Delta_S c+2v^2c'\partial_t\log A}{2ik}.
\]
比较 \(1/r\) 系数得到
\[
 ikv\,\partial_\theta c_1=-tv\,c'\partial_\theta\log A,\qquad
 v^2\partial_t\partial_\theta\log A=-t\partial_\theta\log A .
\]
从而存在只依赖方位角的函数 \(b\)，使
\[
                        \partial_\theta A=v b(\theta) A .            \tag{5}
\]

## 5　极点零阶与同一旋转轴

在式 (5) 已经不再除以 \(A\)。对原角区间内每个 \(\theta\)，由 \(t\) 的解析性延到 \(-1<t<1\)。北极附近使用球面坐标图 \((v\cos\theta,v\sin\theta)\)，展开为
\[
                         A=\sum_{j\ge0} v^j L_j(\theta).
\]
每个 \(L_j\) 是频率绝对值不超过 \(j\) 的三角多项式。设 \(L_m\) 为首个非零项。(5) 给 \(L_m'=0\)，故 \(L_m\) 是非零常数。下一项给 \(b=L_{m+1}'/L_m\)，从而它延到全部角度且有三角多项式原函数 \(B=L_{m+1}/L_m\)。再次用解析性得到
\[
                      A=a(t)\exp(v B(\theta)).
\]
在任一固定角度读出 \(a(t)\)，可知它关于北极参数 \(v\) 解析，首项为 \(v^m L_m\)。若 \(B\) 的最高正频率 \(j>1\)，则 \(v^{m+N}\) 系数中必有频率 \(jN\)，系数为 \(L_m B_j^N/N!\)，因为 \(B\) 的更低次幂无法贡献该频率。大 \(N\) 时这与频率不超过 \(m+N\) 矛盾。负频同理。将常数吸收入 \(a\)，得到
\[
 B=\gamma_1\cos\theta+\gamma_2\sin\theta .
\]
由 \(C(\omega)=\overline{A(-\omega)}\) 和 \(C/A\) 在原矩形与方位角无关，可知
\(\exp[-v(\gamma+\bar\gamma)\cdot(\cos\theta,\sin\theta)]\)
与 \(\theta\) 无关，故 \(\gamma\) 纯虚。

令 \(c_0=(\gamma_1,\gamma_2,0)/(ik)\) 为实横向平移。将实体平移 \(c_0\) 后远幅乘
\(e^{ik(d-\omega)\cdot c_0}\)，恰好消去上述角因子。其远幅现在绕竖轴不变，入射本身也绕竖轴不变。每次旋转后的总场由 Rellich 在大球外与原场相同，故无穷小旋转生成元 \((d\times x)\cdot\nabla\) 在大球外消去总场。该导数仍解 Helmholtz 方程，由唯一延拓在整个连通外域恒零。取至壁上，
\[
                           q(d\times x)\cdot\nu=0 .
\]
零迹及边界 Cauchy 唯一性保证 \(q\) 在稠密集非零，故旋转向量场处处切于物理壁。流保持整张紧壁及实体。移回原位置即得通过 \(-c_0\) 且平行 \(d\) 的旋转轴。这里的平移完全由共同远幅读出。

反方向，若实体具备上述旋转轴，由唯一性与单层势变换律，\(h\) 也关于该轴旋转不变，故横向 Jacobian 为零。若 \(A,C\) 线性相关，由 (2) 前的正弦核公式及其共轭，\(h,\bar h\) 线性相关，仍得同一结论。结合 (1) 完成分类。

## 6　双壁判别及两个可核对的边界

设 \(D_1,D_2\) 满足第 1 节的实体假设，不限定相对位置。设连通开集 \(K\) 含两实体内部，\(F_1,F_2\) 为其上的两个 Helmholtz 解，且在每个 \(D_j\) 分别由两份实壁密度的出射层势给出。在[完整拼接定理](../../experiments/danus/signed-runs/round38-joint/d2bdc43b5f38550b.md)的应用中，要求两体不同、没有公共暴露开片且其填充开域 \(K=\mathbb R^3\setminus\bar G\) 连通，\(G\) 为公共外域无界分支。每一实元组都有两份相等的表示 \(F=W_i+S_i^+q_i\)。这里 \(W_i\) 是从 \(K\cap X_i\) 补零的差室场，故 \(W_i|_{D_i}=0\)，在各自实体中确实只用该壁的实密度 \(q_i\)。单独把两壁当作一件联合障碍物照射所得的层势一般没有这种性质。例如两闭球不相交时，拼接定义中的 \(K\) 就不连通。

若某非空开片上 \(Fc=p\)，该式在 \(K\) 上成立。在每个实体用 \(c\) 线性组合对应密度得到 \(q_j\)，组合单层在内部等于 \(p\)。故外部的入射减去该单层即为真实总场，由法导跳跃，\(q_j\) 就是真实外法导。两实相独立保证 \(\Re c,\Im c\) 组成可逆实换基。于是第 1 节的物理两列可在这同一基中计算。

此处甚至无须再假设两份单层的远场已经相等。\(F\Re c-iF\Im c\) 是 \(K\) 上的一个 Helmholtz 解，按 (2) 它从两实体内部延拓到 \(\bar p+h_1\)、\(\bar p+h_2\)。连通性和唯一延拓迫两整场相同。由有限测度 Fourier 唯一性，两份正弦核的角密度相同，故两份出射远场相同。第 5 节的同一平移适用于两份实体。

因此对两实列的方向检验分以下情形。

* 若 \(\dim L<2\)，排除一切单位实方向的指数列。
* 若 \(\dim L=2\)，方向最多为该平面的两个单位法向。若两列辐射秩为二，还要求两壁都有同一条平行于方向的旋转轴。若有任一实体内不共振，可先排除辐射秩一分支。
* \(\dim L=3\) 时，本判据没有给出方向。这不证明平面波匹配存在。

**未另送审的应用。** [本轮多壁反模型](round-sixty-counter.md)的两列可以写成同一复标量函数乘 \(\cos(\ell\phi)\) 和 \(\sin(\ell\phi)\)。故在任一值比图上值比实，\(J=0\)，旧模型的两列都可见却不能含单波。这也展示了 \(\dim L<2\) 的可触发性。反过来，任意非轴对称且在 \(k^2\) 无内部共振的单体物理二列必有 \(\dim L=3\)，所以不应把低秩当作一般几何的默认前提。对更高维组装，若假设发生匹配，结论仅施加于由系数实部、虚部生成的那一个实二平面；不能从某个固定的坏二平面直接排除其余方向列。

若待检验空间本身就是一个实二平面，则其值比图的像必须含有复平面中一个非空开集，因为 (1) 至少给一处非零实 Jacobian，局部可用逆函数定理。因此把整个值比压在一条曲线上的任一非零实代数关系也能排除。对固定平面的 Jacobian 恒等关系，需要证明其在整个非空开片上成立。只验有限个随意选取的退化点，不是这样的证明。

**未另送审的两点定轴推论。** 若已证 \(\dim L=2\)，两实列辐射秩为二，发生匹配时第 5 节给出同一根旋转轴。以它与平面 \(L\) 的交点为 \(o\)。由于入射沿轴，每份真实法导及物理两列在其实体内均绕该轴不变，原先选定的两列由同一可逆实换基得到，故同样不变。在 \(D_i\) 内离轴处，\(W\) 位于复化子午平面，\(J\) 于是沿实方位切向。由解析性，
\[
                           J(x)\cdot(x-o)=0\qquad (x\in K).
\]
在任意非空内开集上选两点 \(x_1,x_2\) 使 \(J_1,J_2\) 独立，解实线性方程
\[
           o\in L,\qquad J_1\cdot o=J_1\cdot x_1,\qquad
                         J_2\cdot o=J_2\cdot x_2 .
\]
系数在 \(L\) 上满秩，因此这两点已确定唯一候选轴 \(o+L^\perp\)。若有别的点违反上述等式，或任一实体没有这条旋转轴，可排除该二平面中的所有实方向。这个推论预先使用 \(\dim L=2\) 的恒等关系，不能只凭任取两点独立就声称它成立。

**未另送审的球面判据。** 固定实点 \(o\)。对单体物理两列有更直接的等价式，且无须预选辐射秩，
\[
  J(x)\cdot(x-o)=0 \text{ 在某非空三维开片上恒成立}
  \quad\Longleftrightarrow\quad
  D\ \text{绕 }o+\mathbb R d\text{ 旋转不变}.                      \tag{6}
\]
平移原点到 \(o\) 并消去入射常相位，只把两列作常实旋转。左侧由解析性传到全空间。采用第 4 节记号，式 (6) 左侧等价于 \(\phi\) 在球面上相对于 \(t,\theta\) 的 Jacobian 恒为零。沿固定的 \(0<|t|<1\) 和 \(\theta\)，有
\[
 \begin{split}
 \partial_t\phi&=-2ikr e^{-2ikrt}+O(1),\\
 \partial_\theta\phi
   &=r^{-1}e^{-ikrt}(-C_\theta e^{ikr}+\overline{A_\theta}e^{-ikr})
                         +O(r^{-2}).
 \end{split}
\]
将两式代入 \(\Im(\overline{\partial_t\phi}\,\partial_\theta\phi)=0\)，得
\[
             \Re\big(-C_\theta e^{ikr(t+1)}
                    +\overline{A_\theta} e^{ikr(t-1)}\big)=O(1/r).
\]
两频均非零，且不相等也不相反。各乘负频指数取长区间平均即知 \(C_\theta=A_\theta=0\)。由连续性得整个远幅绕轴不变，使用第 5 节的生成元论证得壁本身绕轴不变。反向如前。这里只假设一张球面上的一小片退化还不够，因为证明先用了三维开集的解析延拓。

因此若 \(\dim L=2\)，上面的两点公式仍然给出唯一候选轴；即使在秩一辐射分支，也可借 (6) 检查该轴是否真为旋转轴。若等式失败，未必排除秩一匹配，只能排除它的轴对称情形。与[一元角滤波的解析性](../../experiments/danus/signed-runs/round60-dual-axis/1ba7db92a0a4a82a.md)联用时，只要任一壁有非解析点，\(A,C\) 线性相关就会使某个非零组合给出零分子，故秩一分支不可能。这是同一物理二列上的条件，未要求整个高维组装的所有列同时满足。

## 7　审查记录

* [初稿及退回意见](../../experiments/danus/signed-runs/round60-projective/original/verification.json) · [回执 ce0641685fee4ca3](../../experiments/danus/signed-runs/round60-projective/original/receipt.json)。初稿没有给出所称完整拼接的精确定义。审查员指出，两件实体联合散射所得的实层势未必能在每个实体中由本壁上的实密度单独表示。单体分类和假定两套独立表示的双壁论证通过了该次文字复核。修订稿明确引用拼接前驱，逐项验证相应的零延拓及连通性前提。
* [修订稿的本地判定](../../experiments/danus/signed-runs/round60-projective/gateway-error/verification.json)为 correct，明确核对了两份独立表示。验证服务在写入文字判定后报 Invalid prompt，返回 [HTTP 500](../../experiments/danus/signed-runs/round60-projective/gateway-error/receipt.json)，该次未入图。
* [正式事实 0d0b18be690d0c67](../../experiments/danus/signed-runs/round60-projective/0d0b18be690d0c67.md) · [独立核验 6decc4084e5955a5](../../experiments/danus/signed-runs/round60-projective/verification.json) · [回执](../../experiments/danus/signed-runs/round60-projective/receipt.json)。同一修订稿原文重送，已入图。主结论和完整拼接接口由 Danus 独立 AI 文字审查覆盖，第 6 节标明的应用、两点定轴、球面判据及联用推论未单独送审。没有 Lean 内核验证。

本判据在导数秩不足三时给出几何与辐射限制。它不保证一般双壁中出现这种秩降，也不排除所有同轴的真实匹配。
