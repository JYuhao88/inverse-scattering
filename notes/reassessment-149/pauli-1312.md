# 第 1312 轮　Pauli 矩阵给出的正测度和双壁 Robin 条件

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [严格嵌套拼接](../shell-matching.md) · [压力压缩](energy-1306.md) · [单件奇异测度](measures-1312.md)

## 一　结论和适用范围

设 \(I\Subset O\) 是原题两件，固定 \(k>0,\ d\in S^2\)。假设同测。令 \(W=O\setminus\bar I\)，\(U\) 为内件的真实总场。由 Rellich 和唯一延拓，\(U=0\) 于两壁，外壁法导也与外件的实际法导相同。下文取 \(n\) 为 **W 的外法向**，\(H=\operatorname{div}_{\partial W}n\) 为两主曲率之和，\(q=\partial_n U\)。故若两件的法向均按实体外向记，外壁取 \(H_O,q_O\)，内壁取 \(-H_I,-q_I\)。

置
\[
 \mu=k^2/3,\qquad b_*=\frac{|\Im(\bar q\,\nabla_{\partial W} q)|}{|q|^2}
              =|\nabla_{\partial W}\arg q|\quad(q\ne0).
\]
只在 \(q\ne0\) 处用 \(b_*\)，将 \(b_*|q|\) 在 \(q=0\) 处取零。相角只需局部选取。对任意实有界可测 \(b\)，只要 \(b\le b_*\) 于 \(q\ne0\) 处，必有
\[
 \boxed{\displaystyle
 \lambda_1^{\,\mathrm{Robin}\,(H+b)/2}(W)
 :=\inf_{0\ne h\in H^1(W;\mathbb R)}
 \frac{\int_W|\nabla h|^2+\frac12\int_{\partial W}(H+b)h^2}
      {\int_W h^2}<\frac{k^2}{3}.}                                                   \tag{1}
\]
可在内壁取 \(b=0\)，外壁取 \(\min(B,b_*)\)（零压处取零），只使用给定外件的一束真压力。还可两壁都给压力，检验
\[
 \boxed{\displaystyle
 \int_{\partial W}(H+b_*)|q|
  <\frac{4k^3}{3}|W|^{1/2}
       \left(\frac{\int_{\partial W} (x\cdot n)|q|^2}{2k^2}\right)^{1/2}.}         \tag{2}
\]
还有保留内部积分的等式及逐点检验，见第四至六节。上述必要条件不假设大场、星形、给定壁距下界或任何谱隙。若 \(\lambda_1^D(W)\le k^2/3\)，(1) 对有界 Robin 系数已由 Dirichlet 比较自动成立，不能据它排除此时的壳。即使无这一自动性，尚未证明任何不同双壁都违反这些条件。

## 二　一次微分产生的次解

以下局部计算适用于任意开集上的复 Helmholtz 解 \((\Delta+k^2)U=0\)。取
\[
 \sigma_1=\begin{pmatrix}0&1\\1&0\end{pmatrix},\quad
 \sigma_2=\begin{pmatrix}0&-i\\i&0\end{pmatrix},\quad
 \sigma_3=\begin{pmatrix}1&0\\0&-1\end{pmatrix}.
\]
记 \(\sigma_a=\sigma\cdot a=\sum_j a_j\sigma_j\)（向量下标），\(D=\sigma\cdot\nabla\)。矩阵直接相乘得
\[
 \sigma_a\sigma_b=(a\cdot b)I_2+i\sigma_{a\times b},\qquad D^2=\Delta I_2 .
\]
点、叉乘作双线性延拓，星号为共轭转置。定义
\[
 A=\sigma\cdot\nabla U-ikU I_2,\qquad R=\|A\|_{\rm op},\quad v=\sqrt R .
\]
则
\[
 \boxed{\quad v\in C^0\cap H^1_{\rm loc},\qquad
                  \nu=(\Delta+\mu)v\ \text{是非负 Radon 测度}.\quad}                \tag{3}
\]

先取一个常单位列 \(\xi\in\mathbb C^2\)，令 \(\psi=A\xi\)。因 \(A=(D-ik)(U I_2)\)，有 \(D\psi=-ik\psi\)。置 \(p_j=\partial_j\psi,\ t_j=p_j+(ik/3)\sigma_j\psi\)。从三列到一列的映射 \(C(p)=\sum_j\sigma_j p_j\) 满足 \(CC^*=3I_2\)，故 \(t\) 是 p 到 \(\ker C\) 的正交投影，且
\[
     \sum_j |p_j|^2=\frac{k^2}3|\psi|^2+\|t\|^2 .
\]
在 \(r=|\psi|>0\) 处，任意实单位向量 e 有
\[
 \partial_e r=\Re\sum_j e_j\psi^*t_j/r.
\]
因 \(\sigma_j\) Hermitian，p 所减去的分量对实部无贡献。测试列 \((e_j\psi/r)_j\) 的范数为一，C 的像范数也是一，故在 \(\ker C\) 上的投影范数为 \(\sqrt{2/3}\)。取最优 e 给
\[
           \sum_j|p_j|^2\ \ge\ \frac{k^2}3 r^2+\frac32|\nabla r|^2 .
\]
为不跨零点除法，令 \(a_\epsilon=(r^2+\epsilon^2)^{1/4}\)。由 \(\Delta r^2=2\sum_j|p_j|^2-2k^2 r^2\)，
\[
 \Delta a_\epsilon
 =\tfrac12 a_\epsilon^{-3}\left(\sum_j |p_j|^2-k^2r^2\right)
   -\tfrac3{16}a_\epsilon^{-7}|\nabla r^2|^2
 \ge -\frac{k^2}3 a_\epsilon .
\]
在 \(r=0\) 处 \(\nabla r^2=0\)，末个不等式仍成立。让 \(\epsilon\downarrow0\) 得 \((\Delta+\mu)|A\xi|^{1/2}\ge0\)。

以新实变量 s 乘上 \(e^{\sqrt\mu s}\)，每份函数成为四维次调和函数。它们逐点的最大值 \(e^{\sqrt\mu s}v\) 连续，仍满足球均值不等式，因在球心取一个极大列即可。所以 (3) 中的正分布结论成立。局部磨光 v 得非负光滑 \(v_\epsilon\)，在稍小开集仍有 \((\Delta+\mu)v_\epsilon\ge0\)。以 \(\chi^2 v_\epsilon\) 作非负紧支测试并吸收交叉项，得
\[
 \int\chi^2|\nabla v_\epsilon|^2
 \le 2\mu\int\chi^2v_\epsilon^2+4\int|\nabla\chi|^2 v_\epsilon^2.
\]
局部一致收敛及弱紧性给 \(v\in H^1_{\rm loc}\)。此后用普通局部磨光可同时取得局部一致和强 \(H^1_{\rm loc}\) 收敛。

## 三　压力相位项从哪一侧取

定义实流 \(j=\Im(\bar U\nabla U)\)，并写
\[
 A^*A=L I_2+\sigma_N,\qquad
 L=|\nabla U|^2+k^2|U|^2,\qquad N=-\operatorname{curl}j-2k j .
                                                                                     \tag{4}
\]
这是乘法公式的直接结果，因 \(i\nabla\bar U\times\nabla U=-\operatorname{curl} j\)。故 \(R^2=L+|N|\)。在零壁，\(A=q\sigma_n,\ L=|q|^2,\ N=0\)。零迹使 \(\partial_{nn}U=-Hq\)，并有
\[
 \partial_n A=\sigma_{\nabla_{\partial W}q}-Hq\sigma_n-ikq I_2,\qquad
 \partial_n L=-2H|q|^2,\quad
 \partial_n N=-2 n\times\Im(\bar q\nabla_{\partial W}q).
\]
其中 Hessian 的混合项用 \(\partial_\tau q=\nabla^2U(\tau,n)\)，因为 \(\partial_\tau n\) 切向。用 \(x=y-t n(y),\ t>0\) 从内部接近 \(y\in\partial W\)。在 \(q(y)\ne0\) 处
\[
 R(y-tn)=|q(y)|+t\,(H+b_*)|q(y)|+o(t).
\]
从而从 W 内向外取导数，
\[
 \partial_n R=-(H+b_*)|q|,\qquad
 \partial_n v=-\tfrac12(H+b_*)\sqrt{|q|}.                                           \tag{5}
\]
此处 \(|N(y-tn)|=t|\partial_n N(y)|+o(t)\)，决定了符号。若从同一零面的另一侧向同一方向 n 求导，则 \(b_*\) 项变号。在 \(q(y)=0\) 处，\(R(y-tn)=t\|\partial_n A(y)\|_{\rm op}+o(t)\)。零压集合上切导几乎处处为零，因为任一有非零切导的实分量的零集在当地为光滑曲线。因此该处的 \(\partial_n R\) 对积分几乎处处为零，无需假设压力零点孤立。

## 四　全壳积分及弱边界处理

在 W 内有分布恒等式
\[
       \tfrac12\Delta R=|\nabla v|^2-\mu R+v\,\nu .                                 \tag{6}
\]
确实，以 \(\chi v_\epsilon\) 测 (3) 并取极限，使用第三项关于测度的局部一致收敛和梯度项的局部强收敛即可。因 U 光滑至两壁，R 在闭壳上 Lipschitz。为把 (6) 积至边界，取到 \(\partial W\) 的内距 t 的截断，\(t\le\epsilon\) 时为零，\(t\ge2\epsilon\) 时为一，中间线性，记作 \(\chi_\epsilon\)。此紧支 Lipschitz 测试可由局部磨光逼近。法管雅可比为 \(1+O(t)\)，所以
\[
 -\int_W\nabla R\cdot\nabla\chi_\epsilon
   =-\int_{\partial W}\frac{R(y-2\epsilon n)-R(y-\epsilon n)}{\epsilon}\,dS_y
       +o(1)\ \longrightarrow\ -\int_{\partial W}(H+b_*)|q|.
\]
误差由 \(|\nabla R|\) 的一致界控制，商同样一致有界，故虽有零压也可支配收敛。对 (6) 右端两个非负项用单调收敛，得到 \(v\in H^1(W)\)，连续代表给出迹，并且
\[
 \boxed{\quad
  \int_{\partial W}(H+b_*)|q|
      +2\int_W|\nabla v|^2 +2\int_W v\,d\nu
       =2\mu\int_W R .\quad}                                                        \tag{7}
\]
此式只用实际壳的内侧。其他完整零壁若落在 W 内部，其贡献含在 \(v\,d\nu\) 中，见[单件稿](measures-1312.md)。

## 五　为何有严格余量

首先 \(W\) 连通。外件及其外域连通，光滑紧边界只有一张连通分量，因每张闭曲面分离空间，两连通侧分居其两边，不能再有第二张界面。故 O 的薄内领连通。W 任一点可在 I 的连通外域中取路通至无穷，第一次出 O 之前进入这个内领。

有 \(\int_W v\,d\nu>0\)。若为零，则 \(\nu\) 集中在 \(\{v=0\}\)。由 (4) 这是 \(U=\nabla U=0\) 的集合。它可被可数个光滑曲线片覆盖，而 (3) 中的正测度在此集合上为零，具体证明如下。

取一份非平凡实投影，在其消失阶 m 至少二的点，首项为 m 次齐次调和多项式。它的 \(m-1\) 阶导的梯度至少张成二维，否则由全对称性首项是一个实线性式的 m 次幂，与调和性矛盾。故该阶层局部包含在两个梯度独立的 \(m-1\) 阶导的共同零曲线中。按 m 和可数图覆盖即可。对紧含于 W 的任一小闭光滑曲线段，在半径 \(\epsilon\) 的管内取一，至 \(\sqrt\epsilon\) 按法距对数降至零。两端可加半球盖，所得截断的梯度平方积分 \(O(1/|\log\epsilon|)\)，二范数趋零。略作磨光即可作非负测试且在段上仍为一。由 (3) 和 \(v\in H^1_{\rm loc}\)，这些测试对 \(\nu\) 的积分趋零，故曲线段质量为零。

于是若上述积分为零，\((\Delta+\mu)v=0\) 于 W。由非负性及非平凡性 \(v>0\)。任取一点及该点达到最大值的单位列 \(\xi\)。连续非负函数 \(v-|A\xi|^{1/2}\) 在 W 上为弱超调和函数，因其 \((\Delta+\mu)\) 非正。它在内点为零，故在整个 W 为零。由此一根常列 \(\xi\) 在每处都最大化 \(A^*A\) 的二次型。

记实向量 \(\beta=(\xi^*\sigma_j\xi)_j\)，直接展开知 \(|\beta|=1\)。由 (4) 有 \(\beta\cdot N=|N|\) 于 W。用第三节的单侧展开，在外壁所有 \(q\ne0,\ b_*>0\) 的点，\(\beta\) 必平行于 \(n\times\Im(\bar q\nabla_{\partial W}q)\)，从而切于壁。这样的点在外壁稠密。否则先以零 Cauchy 唯一性排除开片上 \(q=0\)，再缩到 \(q\ne0\) 的小片，\(b_*=0\) 将使相位恒定。一份非零常实投影便有零 Cauchy 数据，可通过补零或解析唯一延拓传至连通外域，与远处平面波行相矛盾。故固定的 \(\beta\) 处处切于闭外壁，但在 \(\beta\cdot x\) 的极大点它必须垂直于壁。严格性得证。

用 v 测 (1) 并用 (7)，得到严格号。又 \(R^2\le2L\)，零迹的能量式给 \(\int_W L=2k^2\int_W|U|^2\)。故 \(2\mu\int_W R\le(4k^3/3)|W|^{1/2}\|U\|_2\)。最后用
\[
     \int_{\partial W}(x\cdot n)|q|^2=2k^2\int_W|U|^2 ,
\]
即对 \(2\Re((x\cdot\nabla\bar U)\nabla U)+x(k^2|U|^2-|\nabla U|^2)\) 分部，得 (2)。

## 六　逐点式和方向变化余量

若 \(\lambda_1^D(W)>\mu\)，记 \(\Lambda_\mu\) 为 W 上 \(\Delta+\mu\) 的内 Dirichlet 到 Neumann 映射，两壁同时给值。取 \(v\) 的迹 \(\sqrt{|q|}\) 作数据，得解 h。因 \((-\Delta-\mu)(h-v)=\nu\ge0\) 且迹为零，负部测试给 \(h\ge v\)。这里非负分布连续作用在 \(H^1_0\) 上，非负测试可由非负紧支光滑函数逼近。上一节给 \(\nu\ne0\)，故 \(h-v>0\) 于 W。它超调和，在 \(q\ne0\) 处 h 光滑至壁，v 有 (5) 的单侧法导。内切小球环带中用内球取小正常数、外球取零的径向调和函数从下比较，得到
\[
              -2\Lambda_\mu(\sqrt{|q|})>(H+b_*)\sqrt{|q|}
                         \qquad(q\ne0).                                             \tag{8}
\]
没有要求 \(\Lambda_\mu\) 在零压处也能按点求值。

另在 \(N\ne0\) 处置 \(s=N/|N|\)。冻结一点的最大列 \(\xi\)，此点 \(\beta=s\)。由 (4)
\[
        \Delta(R^2)-\Delta |A\xi|^2
             =\Delta |N|-s\cdot\Delta N=|N||\nabla s|^2 .
\]
两份被微分量及其一阶导在该点相同。取四次根并用第二节的次解估计，得
\[
          2\int_W v\,d\nu\ge
             \int_{\{N\ne0\}\cap W}\frac{|N|}{2R}|\nabla s|^2\,dx .                  \tag{9}
\]
这只是连续密度部分的代价，不能把右端等同于 (7) 中的完整测度项。

**一致性核查。** 若 U 是一份实模乘常相，则 \(N=0,\ b_*=0\)，(5) 给 \(-H/2\) 的普通法距系数，第五节关于真实行波的稠密性理由此时不能使用。若只取自由平面波，则 \(A=ikP(\sigma_d-I_2)\)，\(R=2k\)，(3) 给正的常密度 \(\mu\sqrt{2k}\)，没有零面。对同测假设，所用两实相独立来自真实外域，第二至四节的局部代数也适用于任意壳模。因此这些估计给必要检验，尚无一般矛盾或原题反例。本文为纸笔证明。
