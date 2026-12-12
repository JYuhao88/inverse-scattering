# 第十二轮　仅限一方尺寸的单波唯一性，\(kR\le 2\)

[原有半径界](../one-small-obstacle.md) · [球面测量与包围球](../measured-containing-balls.md) · [嵌套夹层匹配](../shell-matching.md)

固定任意 \(k>0\) 和任意实单位向量 \(d\)。两障碍物为三维非空有界连通光滑开域，外域各自连通。入射均为 \(e^{ikd\cdot x}\)，总场满足零 Dirichlet 条件，散射修正满足 Sommerfeld 出射条件。只比较这次实验的全观测方向复远场。

**本轮最强界为 \(kR\le2\)**，见第 6 节。第 1 至 4 节先给出一阶检验的定量下界，第 5 节用严格对照说明为何需要二阶壁面条件。

**一阶定理。** 若其中任意一体 \(D\) 落在半径 \(R\) 的闭球内，且
\[
                              kR\le 9/5,
\]
则不存在任何不同的同远场体 \(D'\)。对 \(D'\) 不限制位置、直径、对称性或相对几何。夹层谱重数任意，包括 \(m=2,r=1\) 的候选。

仓库[原有单体结果](../one-small-obstacle.md)给出 \(kR\le1/2\)，用外区散射振幅小于一控制竞争者的位置。这次用总场值和**同一点的一阶球切向导数**共同排除竞争者的最远点。还有两项关键输入。真实总场相对空球填充的能量差非负，且两实相分别可作差异区域的 Dirichlet 试验函数。这样可以使用包围球的第二个特征值。此界仍限制一方的无量纲尺寸，不能通过等比例缩放推广到所有障碍物。

## 1　物理场的球谐系数受同一个二次约束

将球心移到原点，坐标乘以 \(k\)，除去入射常相位，此后 \(k=1\)。令
\[
              a=9/5,\qquad b=112/25=4.48 .
\]
在 \(r>a\) 取球谐展开
\[
 U(r\omega)=\sum_{\ell\ge0}
       (A_\ell(\omega)j_\ell(r)+B_\ell(\omega)h_\ell(r)),\qquad
 A_\ell(\omega)=(2\ell+1)i^\ell P_\ell(d\cdot\omega).
\]
\(j_\ell,y_\ell\) 为球 Bessel 与球 Neumann 函数，\(h_\ell=j_\ell+i y_\ell\) 为出射支。\(P_\ell\) 是取 \(P_\ell(1)=1\) 的 Legendre 多项式。球谐采用概率面积测度下的实正交归一基，每阶整体记一列，\(\|A_\ell\|^2=2\ell+1\)。入射项的展开可对 Rodrigues 公式分部积分得到，出射项由分离变量给出。固定半径大于 \(a\) 时角向光滑，且下文证明 \(|r h_\ell(r)|\ge1\)，故 \(\|B_\ell\|\) 快于任意负幂衰减。

取略大于 \(a\) 的球半径 \(t<\pi\)，在球内用无障碍物的 Helmholtz 解填充实际总场迹。由于 \(\lambda_1(B_t)=\pi^2/t^2>1\)，固定迹时该填充使
\(\int_{B_t}(|\nabla v|^2-|v|^2)\)
最小，从任意竞争函数减去填充后交叉项为零。以穿过 \(D\) 补零的实际总场竞争。Green 公式给出两能量之差为球面上法向导数差与公共迹的共轭配对，内壁项因零迹消失。填充的法向乘子为 \(j_\ell'(t)/j_\ell(t)\)。由 Wronskian \(j_\ell y_\ell'-j_\ell' y_\ell=t^{-2}\)，能量差除以 \(4\pi\) 为
\[
 \sum_\ell\left[
 i\overline A_\ell\cdot B_\ell+
        \left(i+\frac{y_\ell(t)}{j_\ell(t)}\right)\|B_\ell\|^2
                  \right]\in[0,\infty).
\]
取实部减两倍虚部得
\[
 \sum_\ell \left(2-\frac{y_\ell(t)}{j_\ell(t)}\right)\|B_\ell\|^2
 \le \Re\sum_\ell(-2+i)\overline A_\ell\cdot B_\ell .
\]
下节验证左侧权重同时为正。左侧先取有限阶，再让 \(t\downarrow a\)，因此允许 \(D\) 贴到定位球。记
\[
 W_\ell=2-y_\ell(a)/j_\ell(a),\qquad
 c_\ell=\frac{2\ell+1}{W_\ell},\quad D_0=\sum_\ell c_\ell,\quad
 B_\ell^0=\frac{(-2-i)A_\ell}{2W_\ell},\quad Z_\ell=B_\ell-B_\ell^0 .
\]
配方得
\[
                  \sum_\ell W_\ell\|Z_\ell\|^2\le\frac54D_0.       \tag{1}
\]
这里的平移中心 \(B_\ell^0\) 保留了指定方向的入射相位。只控制出射系数的绝对值会损失后面所需的角向抵消。

## 2　可直接核算的常数

令
\[
 T_\ell(r)=i^{\ell+1}r e^{-ir}h_\ell(r),\quad
 V_\ell=|T_\ell(b)|^2,\quad m_\ell=\ell(\ell+1)/2 .
\]
有 \(T_0=1,\ T_1=1+i/r,\ T_{\ell+1}=T_{\ell-1}+i(2\ell+1)T_\ell/r\)，且
\[
 |T_\ell(r)|^2=\sum_{j=0}^\ell
         \binom{2j}{j}\frac{(\ell+j)!}{(\ell-j)!(2r)^{2j}}.
\]
由递推，模方是 \(1/r\) 的偶多项式且常数项为一。由 \(rh_\ell\) 的径向方程，其模方 \(B\) 满足
\(B'''+4(1-\ell(\ell+1)/r^2)B'+4\ell(\ell+1)B/r^3=0\)，
代入系数即得上式。于是 \(r\ge b\) 时 \(|T_\ell(r)|^2\le V_\ell\)，而 \(V_\ell\) 随阶数单调不减且至少为一。

下表均为上界，有限小数直接视为有理数。

| \(\ell\) | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|---:|
| \(c_\ell\) | .567 | .967 | .681 | .151 | .0122 | .00054 |
| \(V_\ell\) | 1 | 1.05 | 1.172 | 1.44 | 2.10 | 4.20 |

另有 \(c_0>.566,\ c_1>.966\)。核算只需用上面的模方多项式及下列初值。Taylor 取到 22 阶，余项至多 \(a^{23}/23!\)，给出
\[
 .97384763087<\sin a<.97384763089,\qquad
 -.22720209470<\cos a<-.22720209468.
\]
从 \(j_0=\sin a/a,\ j_1=(j_0-\cos a)/a,\ y_0=-\cos a/a,\ y_1=(y_0-\sin a)/a\)
开始，递推 \(u_{\ell+1}=(2\ell+1)u_\ell/a-u_{\ell-1}\)，最后取
\(c_\ell=(2\ell+1)j_\ell/(2j_\ell-y_\ell)\) 即得表中各界及 \(M_5=-y_5/j_5>1000\)。

当 \(t\) 充分接近 \(a\)，交错级数给出
\[
 \left(1-\frac{t^2}{2(2\ell+3)}\right)\frac{t^\ell}{(2\ell+1)!!}
 \le j_\ell(t)\le\frac{t^\ell}{(2\ell+1)!!}.
\]
相邻级数项绝对值比为 \(t^2/[2(j+1)(2\ell+2j+3)]\)，故所有 \(j_\ell(t)>0\)。又 \(y_1<0,y_0>0\)，故 \(y_2<0,\ y_1/y_2<t/3<1\)。递推得所有 \(\ell\ge1\) 时 \(y_\ell<0\)，且零阶权重由连续性保持正值。这就验证了 (1) 的权重正性。在 \(t=a\) 处直接代入还得到 \(y_1/y_2<1/a\)。归纳 \(0<y_{\ell-1}/y_\ell<1/a\) 对 \(\ell\ge2\) 都成立，因为 \(\ell\ge3\) 时 \((2\ell-2)/a>a\)。

因此 \(\ell\ge5\) 时，记 \(M_\ell=-y_\ell(a)/j_\ell(a)\)，有
\[
 \frac{M_{\ell+1}}{M_\ell}\ge
    \frac{(2\ell)(2\ell+3-a^2/2)}{a^2}>
    \frac{(2\ell)(2\ell+1)}{a^2},\qquad M_\ell\ge1000.
\]
同时 \(V_{\ell+1}/V_\ell\le(1+(2\ell+1)/b)^2\)，于是
\[
 \frac{c_{\ell+1}V_{\ell+1}}{c_\ell V_\ell}
 \le\frac{2\ell+3}{2\ell+1}\,
      \frac{1.002\,a^2(1+(2\ell+1)/b)^2}{(2\ell)(2\ell+1)}
 <\frac12 .
\]
将 \((2\ell+1+b)^2/[(2\ell)(2\ell+1)]\) 拆成两个递减比值即可看出右端递减，故只需代入 \(\ell=5\)。附加 \(m_\ell\) 后，比值最多再乘 \(7/5\)。从第五阶开始，\(c_\ell V_\ell\) 之和小于 \(.0046\)，\(m_\ell c_\ell V_\ell\) 之和小于 \(.114\)。用 \(1,\sqrt{V_\ell}\) 替换 \(V_\ell\) 保持这些尾界。与表中低阶相加得
\[
 \begin{split}
 D_0&<2.39,\qquad E=\sum_\ell c_\ell V_\ell<2.63,\\
 L&=\sum_\ell m_\ell c_\ell V_\ell<5.1,\qquad
 \frac{\sqrt5}{2}\sum_\ell m_\ell c_\ell\sqrt{V_\ell}<5.2.    \tag{2}
 \end{split}
\]
最后一式可用 \(\sqrt5/2<1.12\) 及前五项平方根的上界 \(1,1.025,1.083,1.2,1.45\)。

## 3　振幅与角向导数的联合下界

设 \(\mu=d\cdot\omega,\ u=\sqrt{1-\mu^2}\)。分解
\[
 \begin{split}
 r e^{-ir}U(r\omega)&=r e^{ir(\mu-1)}+C(r,\mu)+Z(r,\omega),\\
 C(r,\mu)&=\frac{-1+2i}{2}\sum_\ell c_\ell T_\ell(r)P_\ell(\mu),\\
 Z(r,\omega)&=\sum_\ell r e^{-ir}h_\ell(r) Z_\ell(\omega).
 \end{split}
\]
球谐加法公式给出第 \(\ell\) 阶点评价泛函的范数平方 \(2\ell+1\)。任意单位球切向导数 \(\partial\) 的评价泛函范数平方为 \((2\ell+1)m_\ell\)，且与点评价正交。正交性来自实基下点评价范数恒定。旋转不变性使两正交单位方向的导数范数相同，积分求和后由球面特征值算出各自的值。因此在 (1) 所用加权 Hilbert 空间中，给出 \(Z\) 和 \(\partial Z\) 的两个泛函正交，范数平方至多为 \(E,L\)。Bessel 不等式给出
\[
                  \frac{|Z|^2}{2.63}+\frac{|\partial Z|^2}{5.1}\le3. \tag{3}
\]
由 \(P'_{\ell+1}-P'_{\ell-1}=(2\ell+1)P_\ell,\ |P_\ell|\le1\) 可得 \(|P'_\ell|\le m_\ell\)。于是 \(|\partial_\mu C|\le5.2\)。

**声称** 对一切 \(r\ge b,\ \omega\in S^2\)，
\[
         \max\{r|U(r\omega)|,\ r|\nabla_{S^2}\big(U(r\,\cdot)\big)(\omega)|\}
                       >1/20.                                      \tag{4}
\]
这里梯度是单位球的角向梯度。假设两项均不超过 \(.05\)，取 \(\partial\mu=u\) 的单位切向导数，在极点任取方向。则
\[
 |\partial Z|\ge(r^2-5.2)u-.05,\qquad |Z|\le\sqrt{7.89}<2.81.
\]
由 (3) 得 \((r^2-5.2)u<4\)，所以 \(u<.27,\ |\mu|>.96\)。

当 \(\mu<-.96\) 时，先合并 \(C\) 中前两项。\(c_0+c_1\mu(1+i/r)\) 实部绝对值至多为 \(.401\)，虚部绝对值至多为 \(.967/b\)。于是
\[
 |C|\le1.12\left[
 \sqrt{.401^2+(.967/b)^2}+.681\cdot1.083+.151\cdot1.2+
   .0122\cdot1.45+.0046\right]<1.57.
\]
得到 \(r\le1.57+2.81+.05<4.48\)，矛盾。

当 \(\mu>.96\) 时，以 \(\Pi z=.8\Re z+.6\Im z\) 投影。由
\[
 T_2=1-3/r^2+3i/r,\qquad T_3=1-15/r^2+i(6/r-15/r^3)
\]
和前四阶 \(P_\ell(\mu)\) 均在 \([0,1]\) 内，有
\[
 \begin{split}
 \Pi C&=\sum c_\ell P_\ell(\mu)(.2\Re T_\ell-1.1\Im T_\ell)\\
 &\ge.566\cdot.2+.967(.2-1.1/b)+.681(.2(1-3/b^2)-3.3/b)\\
 &\quad+.151(.2(1-15/b^2)-6.6/b)-1.12(.0122\cdot1.45+.0046)>-.56 .
 \end{split}
\]
又 \(\delta=r(1-\mu)\le16r/[1.96(r^2-5.2)^2]<.17\)，从而
\[
 \Pi(r e^{-i\delta})\ge .8r-(.6+.4\delta)r\delta\ge .8r-.35r^2u^2.
\]
由 (3) 的平方根切线界和 \((s-.05)_+^2\ge s^2/2-.05^2\)，
\[
 |Z|\le 2.81-.09|\partial Z|^2
     \le 2.81+.09\cdot.05^2-.045(r^2-5.2)^2u^2.
\]
对 \(r\ge b\) 有 \(.045(r^2-5.2)^2\ge.35r^2\)，因此归一化总场的投影严格大于
\(.8\cdot4.48-.56-2.81-.09\cdot.05^2>.05\)。这又矛盾，证得 (4)。

## 4　任意第二壁都受到限制

若 \(D'\) 的最远点半径 \(r\ge b\)，该点的壁切平面就是半径 \(r\) 的球切平面，向外的开射线在无界公共外域 \(G\) 内。Rellich 引理及唯一延拓给出两总场在 \(G\) 上相等，故沿此射线一阶导数也相等。趋近最远点后，\(D'\) 的零迹强制 \(U\) 及角向梯度同时为零，与 (4) 矛盾。这一步允许第二壁最远点不唯一，允许两壁横交或相切。于是两闭体都在开球 \(B_b\) 中。

假定两体不同。光滑域为正则开集，对某一排序 \(j\)，
\(W=\mathbb R^3\setminus(\overline D_j\cup\overline G)\)
非空，且闭包紧含于 \(B_b\)。\(D_j\) 的物理总场在 \(W\) 边界为零。自身壁上由边界条件成立，在 \(\partial G\) 剩余部分由公共场趋近另一壁成立。其两个实相在 \(W\) 上独立，否则某实组合由唯一延拓在连通外域中为零，与无穷远不衰减的行波相位冲突。两个实相均属于 \(H^1_0(W)\)，因为对各相删去绝对值不超过 \(\epsilon\) 的部分，用带符号正部截断便得到紧支 \(H^1\) 函数，按 Sobolev 梯度局部性在 \(H^1\) 中收敛。两者满足弱 Helmholtz 方程。补零后在 \(H^1_0(B_b)\) 中得到 Rayleigh 商恒等于一的二维子空间。

但 \(\lambda_2(B_b)>1\)。零阶的第二径向零点为 \(2\pi>b\)。一阶首零点大于 \(b\)，因为 \(\sin x-x\cos x\) 先增至 \(\pi\)，再减至 \(b\) 时仍大于 \(.04\)，用 26 阶 Taylor 和 \(b^{27}/27!\) 的余项界即可核算。更高阶的离心势只会增大。故极小极大原理给出矛盾，不要求 \(W\) 的边界正则或公共外域没有封闭空腔。

**证据范围。** 第 1 至 4 节对应原生 Danus [事实 ce1b469bf5017144](../../experiments/danus/signed-runs/round12-double/ce1b469bf5017144.md)和[独立 AI 审稿 1e9197f1cf6fc8c3](../../experiments/danus/signed-runs/round12-double/receipt.json)。[独立有理数脚本](../../experiments/check_nine_fifths.py)已在 [DevCloud 运行通过](../../experiments/devcloud/20261212T091237Z-f24dc2d6/run.log)，核查所列数值不等式。[一阶检验的 Lean 文件](../../InverseScattering/NineFifths.lean)处理联合范数与角向偏差等标量步骤，[定向构建和四条引理的公理审计](../../experiments/devcloud/20261212T091733Z-5f76ac01/run.log)已通过。完整的 PDE 和几何推导未作 Lean 内核验证。

## 5　方法的上限，连完整两实相能量也不够

仍取 \(k=1\)，固定任意真实单位方向 \(d\)。本节改取
\[
                          a=19/10,\qquad R=9/2.
\]
下面的构造同时满足以下条件。

* \(U\) 在 \(r\ge a\) 的邻域解 Helmholtz 方程，入射严格等于一束 \(e^{id\cdot x}\)，散射修正出射，且可使每阶球谐都有非零系数。
* 在 \(\partial B_a\) 上相对空球填充的两实相能量差矩阵对称正定。这包括复配对的光学等式、任意实移位所得标量不等式及任何相位旋转。甚至对每个严格包住闭 \(B_a\) 并满足 \(\lambda_1(V)>1\) 的光滑有界域 \(V\)，整张矩阵依然对称正定。
* 在 \(Rd\) 处总场和全部球切向一阶导数为零。此半径已经超过 \(j_1\) 的首个正零点，因为 \(\sin R-R\cos R<-.02\)，用第 4 节的 Taylor 界即可核对。
* 没有一张 \(C^2\) 的真实零面能经过该点。这一点由二阶切向导数直接检测出。

因此即使允许在各方向选最优复投影、随半径调节权重，也不能单靠这些能量约束和最远点的一阶必要条件，把第 4 节的联合零点排除法推进到 \(19/10\)。本节不限制使用完整零壁、更多点的耦合条件或二阶以上微分关系。也没有断言 \(9/5\) 是该方法能到达的最佳常数。

### 5.1　完整能量矩阵的计算

记 \(n_\ell=2\ell+1,\ M_\ell=-y_\ell(a)/j_\ell(a)\)。先用四个球谐阶次，令
\[
 \begin{aligned}
 U&=e^{ir\mu}+\sum_{\ell=0}^3 i^\ell b_\ell P_\ell(\mu)h_\ell(r),\\
 H&=r e^{-ir}U=r e^{ir(\mu-1)}-i\sum_{\ell=0}^3 b_\ell T_\ell(r)P_\ell(\mu).
 \end{aligned}
\]
记 \(\Lambda_a\) 为空球内侧的 Dirichlet 到 Neumann 映射。令 \(f_1+i f_2=U|_{\partial B_a}\)，\(g_1+i g_2=(\partial_r-\Lambda_a)U|_{\partial B_a}\)，其中四列均实。定义
\[
              S_{ij}=\frac1{4\pi}\int_{\partial B_a} f_i g_j\,dS.
\]
由第 1 节的 Wronskian，\(g_1+i g_2\) 的第 \(\ell\) 阶系数为 \(i^{\ell+1}b_\ell P_\ell/(a^2 j_\ell(a))\)。分别计算有共轭和无共轭配对即得
\[
 \begin{aligned}
 \operatorname{tr}S+i(S_{12}-S_{21})&=-L+iJ,\\
 J&=\sum_\ell(\Re b_\ell+|b_\ell|^2/n_\ell),\\
 L&=\sum_\ell(\Im b_\ell+M_\ell |b_\ell|^2/n_\ell),\\
 S_{11}-S_{22}+i(S_{12}+S_{21})&=
 P=\sum_\ell(-1)^\ell[i b_\ell+(i+M_\ell)b_\ell^2/n_\ell].
 \end{aligned}
\]
故 \(J=0,\ -L>|P|\) 给出对称正定性。尤其对每个 \(\lambda\in\mathbb R\)，
\[
     \sum_\ell(M_\ell+\lambda)|b_\ell|^2/n_\ell
       \le\sum_\ell(-\Im b_\ell-\lambda\Re b_\ell).
\]
任何使权重为正的移位都可以完成第 1 节那样的配方。原场本身满足全部这些条件。

### 5.2　精确满足光学等式

取实数 \(s\in[-.386,-.384]\)，置
\[
 b_1=-.585-1.484i,\quad b_2=-.820-1.236i,\quad b_3=s-.301i,\quad
 b_0=-iR-\sum_{\ell=1}^3 b_\ell T_\ell(R).
\]
则 \(H(R,1)=0\)，在极点因 \(\mu\) 驻定而两角导也为零。第 3 节的 \(T_0,\ldots,T_3\) 显式多项式给出
\[
 -.123<\Re b_0<-.121,\quad -.760<\Im b_0<-.757,
\]
\[
 -.0023<J(-.386)<-.0021,\qquad .0026<J(-.384)<.0028 .
\]
用第 2 节同样的 22 阶三角 Taylor 界和径向递推，四个 \(M_\ell\) 分别落在
\[
 (-.342,-.341),\quad (.944,.946),\quad (4.417,4.420),\quad (32.60,32.63).
\]
代入 \(b_\ell=x+i y\)，计算 \(P\) 时对
\[
 (-1)^\ell\left(-y+\frac{M_\ell(x^2-y^2)-2xy}{n_\ell},\
                x+\frac{x^2-y^2+2M_\ell xy}{n_\ell}\right)
\]
求和即可。上述矩形区间直接给出
\(-.14<L<-.10,\ |\Re P|<.03,\ |\Im P|<.03\)。中间值定理给出一个精确的 \(J=0\) 点，同时 \(S\) 保持严格正定。

### 5.3　非局部响应及向其他包围面的传递

令 \(G:\mathbb R^2\to L^2(\partial B_a,dS/(4\pi);\mathbb R)\) 的两列为 \(g_1,g_2\)。对实算子 \(K=G S^{-1}G^*\)，由 \(G^* f_j=(S_{ji})_i\) 及对称性得 \(K f_j=g_j\)。\(S\) 可逆保证 \(g_1,g_2\) 独立。故 \(K\) 秩二、自伴、半正定且核光滑。在复线性扩张下
\[
                         \partial_r U=(\Lambda_a+K)U.
\]
这给出一种确实可以实现上述边界数据的非局部定律。它没有实现内侧存在一张声软零壁的要求。

对严格包住闭 \(B_a\) 且 \(\lambda_1(V)>1\) 的光滑有界域 \(V\)，把各实相在球外的场与球内的自由填充接合为 \(w_i\)。记 \(h_i\) 为其外层边值在 \(V\) 内的自由填充。置
\(q(w,z)=(4\pi)^{-1}\int_V(\nabla w\cdot\nabla z-wz)\)。
分片 Green 公式给
\[
 \frac1{4\pi}\int_{\partial V}w_i\partial_\nu w_j
                        =q(w_i,w_j)+S_{ij}.
\]
减去外层自由填充的配对，由 \(h_i\) 与 \(H^1_0(V)\) 关于 \(q\) 正交，得外层能量差为 \(S_{ij}+q(w_i-h_i,w_j-h_j)\)。附加矩阵半正定，所以即使同时考虑所有这类平移球和一般域，条件也全部通过。

### 5.4　遗漏的二阶条件和全阶尾项

若有 \(C^2\) 零面经过 \(Rd\)，在 \(H_r\ne0\) 时由一阶条件它与球相切，局部为实径向图 \(r=r(\omega)\)。沿任意从 \(d\) 出发的单位速大圆有 \(r'=0,\ \mu''=-1\)。二阶微分给 \(H_r r''-H_\mu=0\)。但由
\[
 H_r=1-i\sum b_\ell T'_\ell(R),\qquad
 H_\mu=iR^2-i\sum m_\ell b_\ell T_\ell(R)
\]
及上面的参数区间，得到
\[
 \begin{array}{ll}
 1.04<\Re H_r<1.05,&.49<\Im H_r<.50,\\
 -9.60<\Re H_\mu<-9.56,&18.6<\Im H_\mu<18.7 .
 \end{array}
\]
故 \(\Im(\overline{H_r}H_\mu)>23\)，与 \(r''\) 为实数矛盾。

为排除[有限球谐支撑本身的干扰](../finite-standing-multipoles.md)，可对每个 \(\ell\ge4\) 增加 \(b_\ell=\tau e^{-\ell^2}\)，其中 \(\tau>0\) 充分小，并在 \(b_0\) 中减去 \(\sum_{\ell\ge4} b_\ell T_\ell(R)\)。再由 \(J\) 两端异号选取一个实 \(s\)。具体地，\(T_\ell\) 的递推给出系数绝对值和至多为 \(\exp(O(\ell\log(\ell+2)))\)，在 \(r\ge a/2\) 的任意固定阶导数有同类界，\(T_\ell'\) 还可提取因子 \(r^{-2}\)。Legendre 递推给出的多项式系数绝对值和最多指数增长。因此场在球面邻域逐阶收敛，且提取 \(e^{ir}/r\) 后直接微分可验证出射条件。\(y_\ell(a)\) 的递推及 \(j_\ell(a)\) 的交错级数下界给出 \(|M_\ell|\le\exp(O(\ell\log(\ell+2)))\)。故能量矩阵各项、\(J,L,P\) 以及端点各导数均对 \(s\) 一致连续地回到原值。所有严格不等式保持。这样每阶出射项都非零，完整能量矩阵仍然通过，二阶角向条件依然失败。

第 5 节对应原生 Danus [事实 097e34c8b3779507](../../experiments/danus/signed-runs/round12-ceiling/097e34c8b3779507.md)和[独立 AI 审稿 7f20793628a371cf](../../experiments/danus/signed-runs/round12-ceiling/receipt.json)。它只反驳放松后的必要条件，不构成一对真实障碍物。

## 6　二阶曲率与出射径向导数的联合估计，\(kR\le2\)

**加强定理。** 在页首的单次实验中，只要一方被某个 \(kR\le2\) 的闭球包住，便唯一确定。另一方仍然没有任何先验尺寸、相对位置或对称要求。

本节沿用[最远壁点曲率公式](../farthest-wall-curvature.md)及第 1 节的空球能量差。这次把曲率给出的复方程作为一个整体，对出射项估计。两径向量的交叉项有利，入射项的交叉项方向恰好相反。因此也不需要预先知道最远点的法向导数是否非零。

### 6.1　重新选择球半径及能量移位

仍按第 1 节归一化，取
\[
 a=2,\qquad b=112/25 .
\]
保留 \(A_\ell,B_\ell,m_\ell,T_\ell\) 的定义。空球能量差现在取实部减**一倍**虚部。令
\[
 M_\ell=-y_\ell(a)/j_\ell(a),\qquad W_\ell=1+M_\ell,\quad
 c_\ell=(2\ell+1)/W_\ell,\quad D_0=\sum_\ell c_\ell.
\]
由第 1 节的推导和加权 Cauchy 不等式得
\[
 \begin{split}
 \sum W_\ell\|B_\ell\|^2&\le
     \Re\sum(-1+i)\overline A_\ell\cdot B_\ell,\\
 \sum W_\ell\|B_\ell\|^2&\le 2D_0.                                      \tag{5}
 \end{split}
\]
在 \(a=2\) 附近，球 Bessel 交错级数仍然给出 \(j_\ell(t)>0\)，\(y_0(t)>0,\ y_1(t)<0,\ y_2(t)<0\)，且 \(0<y_1(t)/y_2(t)<1\)。递推中从 \(\ell=2\) 开始由 \((2\ell+1)/t-1>1\) 保持该比值上界。于是所有正阶 \(y_\ell(t)\) 为负，再由 \(W_0>0\) 得全部权重为正。故第 1 节用有限左部分和处理 \(t\downarrow a\) 的步骤对相切的定位球仍然适用。

### 6.2　两个径向量的相关符号

定义
\[
 \begin{aligned}
 F&=r e^{-ir}(U-e^{ir\mu}),\qquad J=F_{rr}+2i F_r,\\
 V_\ell(r)&=|T_\ell(r)|^2=\sum_{j=0}^\ell p_{\ell j}r^{-2j},\qquad
 p_{\ell j}=\binom{2j}{j}\frac{(\ell+j)!}{4^j(\ell-j)!}.
 \end{aligned}
\]
\(F\) 的第 \(\ell\) 阶是 \((-i)^{\ell+1}T_\ell B_\ell\)，径向方程给
\(T_\ell''+2iT_\ell'=2m_\ell T_\ell/r^2\)。另有正系数公式
\[
 \boxed{
 |T_\ell'|^2
 =\frac12 V_\ell''+(2-2m_\ell/r^2)V_\ell-2
 =\sum_{j=1}^\ell 2m_\ell\frac{j}{j+1}p_{\ell j} r^{-2j-2}.}             \tag{6}
\]
事实上 \(f=rh_\ell(r)\) 满足 \(f''+(1-2m_\ell/r^2)f=0\)，
\(\Im(\bar f f')=1\)，故 \(|f'-if|^2=|f'|^2+V_\ell-2\) 给出第一式。代入
\[
       \frac{p_{\ell,j+1}}{p_{\ell j}}
          =(2m_\ell-j(j+1))\frac{2j+1}{2(j+1)}
\]
并令 \(p_{\ell,\ell+1}=0\)，即得第二式。

对任意实 \(\eta\ge0\)，
\[
 \left|\frac{2m_\ell}{r^2}T_\ell+\eta T_\ell'\right|^2
 \le\frac{4m_\ell^2}{r^4}V_\ell+\eta^2|T_\ell'|^2.
\]
这里删掉的是 \(2\eta m_\ell V_\ell'/r^2\le0\)。用这个符号，便不用将两个绝对值相加。定义
\[
 Q=\sum_\ell c_\ell m_\ell^2 V_\ell(\sqrt{20}),\qquad
 P=\sum_\ell c_\ell\,400|T_\ell'(\sqrt{20})|^2 .
\]
第 \(\ell\) 阶球谐点评价范数平方为 \(2\ell+1\)。对 \(J+\eta F_r\) 的单个评价泛函使用 (5)，且 \(V_\ell,\ r^4|T_\ell'|^2\) 都随 \(r\) 单调不增。由 \(r\ge b>\sqrt{20}\) 得
\[
             |J+\eta F_r|^2\le\frac{2D_0}{b^4}(4Q+\eta^2P).             \tag{7}
\]

### 6.3　显式有理界

下表为各项上界。\(V_\ell,T_\ell'\) 均在 \(\sqrt{20}\) 评价。最后两列的导数项用尾界控制。

| \(\ell\) | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| \(c_\ell\) | 1.845 | 1.663 | 1.065 | .276 | .0284 | .00157 | .000056 | .0000015 |
| \(V_\ell\) | 1 | 1.05 | 1.173 | 1.441 | 2.104 | 4.225 | 14 | 81 |
| \(400\lvert T_\ell'\rvert^2\) | 0 | 1 | 10.8 | 59.1 | 272 | 1333 | — | — |

首行用 \(\sin 2,\cos 2\) 的 27 阶 Taylor 及 \(2^{28}/28!\) 的余项界，依第 2 节的初值和递推，代入 \(c_\ell=(2\ell+1)j_\ell/(j_\ell-y_\ell)\) 算得。另两行用第 2 节的模方及 (6) 的有限和。初值同时给出 \(M_6>1000,\ 0<y_1/y_2<1/2,\ W_0>0\)。在 \(a=2\) 处，由 \((2\ell+1)/2-1/2=\ell\ge2\)，相邻比值 \(y_{\ell-1}/y_\ell\le1/2\) 对 \(\ell\ge2\) 均保持。结合球 Bessel 交错级数界，\(\ell\ge6\) 时有 \(M_{\ell+1}/M_\ell\ge(2\ell)(2\ell+1)/4\)。

递推 \(T_{\ell+1}=T_{\ell-1}+i(2\ell+1)T_\ell/r\) 并使用 \(V_{\ell-1}\le V_\ell\)，在 \(r=\sqrt{20}\) 得
\[
 \frac{c_{\ell+1}V_{\ell+1}}{c_\ell V_\ell}
 \le\frac{2\ell+3}{2\ell+1}
    \frac{1.001\cdot 4(1+(2\ell+1)/\sqrt{20})^2}{(2\ell)(2\ell+1)}
 <.46 .
\]
可将分母内 \(\sqrt{20}\) 换为 \(4.47\)，用第 2 节同样的递减比值分解，在 \(\ell=6\) 核算即可。乘 \(m_\ell\) 后比值小于 \(.62\)，乘 \(m_\ell^2\) 后小于 \(.82\)。由 (6) 得 \(400|T_\ell'|^2\le40m_\ell V_\ell\)。于是 \(D_0,Q\) 对前七阶直接求和，尾项分用 \(c_7V_7/(1-.46)\) 和 \(m_7^2c_7V_7/(1-.82)\)。\(P\) 对前六阶直接求和，余项用 \(40m_6 c_6 V_6+40m_7 c_7 V_7/(1-.62)\)。得到
\[
 D_0<4.89,\qquad Q<37,\qquad P<40.5,\qquad
 2D_0Q<b^4-b^2,\qquad 2D_0P<b^4.                                      \tag{8}
\]

### 6.4　曲率条件和入射方向

令 \(H=r e^{-ir}U=r e^{-ir(1-\mu)}+F\)，对 \(H_{rr}+(2i+\eta)H_r\)，入射贡献为
\[
 e^{-ir(1-\mu)}(B+\eta A),\qquad
 B=r(1-\mu^2)+2i\mu,\qquad A=1-ir(1-\mu).
\]
此时 \(\Re(B\overline A)=r(1-\mu)^2\ge0,\ |A|\ge1\)，且
\(|B|^2=r^2(1-\mu^2)^2+4\mu^2\ge4(1-1/r^2)\)。故对 \(r\ge b,\ \eta\ge0\) 有
\[
 |B+\eta A|^2\ge4(1-1/b^2)+\eta^2
          >\frac{2D_0}{b^4}(4Q+\eta^2 P)\ge |J+\eta F_r|^2 .
\]
这就给出全方向的微分排除
\[
       H_{rr}+(2i+\eta)H_r\ne0\qquad (r\ge b,\ \eta\ge0).             \tag{9}
\]

若同远场比较体的最远点半径 \(r\ge b\)，其向外法向为 \(\omega\)，沿外射线取极限可知两场及两阶径向导数相等。取比较体壁的外法向主曲率之和 \(h\)，球面取正。因该点是距离最大点，
\(\Delta_{\partial D'}|x|^2=4-2rh\le0\)，故 \(\eta=h-2/r\ge0\)。壁面零迹的切向 Laplacian 为零，Helmholtz 方程于是给 \(U_{rr}+h U_r=0\)。代入 \(U=e^{ir}H/r\) 和壁上 \(H=0\)，就得到与 (9) 冲突的等式，包括 \(U_r=0\) 的情形。因此比较体亦严格落在 \(B_b\) 内，结论由第 4 节的二相 Dirichlet 论证得到。

第 6 节对应原生 Danus [事实 1870ae462ccc03ce](../../experiments/danus/signed-runs/round12-two/1870ae462ccc03ce.md)和[独立 AI 审稿 02b564adf34d8d45](../../experiments/danus/signed-runs/round12-two/receipt.json)。[独立有理数脚本](../../experiments/check_radius_two.py)在 [DevCloud 运行通过](../../experiments/devcloud/20261212T092203Z-43abe2da/run.log)，覆盖表、尾界、(8) 和第二特征值的符号，并由出射原始多项式另算低阶径向导数模方。[仓库原有 Lean 径向引理](../../InverseScattering/FarthestWallRadialJet.lean)处理部分导数恒等式，[本轮 Lean 文件](../../InverseScattering/RadialResponse.lean)处理相关符号及标量比较，[定向构建和四条引理的公理审计](../../experiments/devcloud/20261212T092450Z-da4baac3/run.log)以及[全库构建](../../experiments/devcloud/20261212T093806Z-bc395973/run.log)已通过。这里的球谐级数、能量转移和完整物理结论没有通过 Lean 内核验证。

## 7　不用参考体尺寸的单次远场检验

恢复原物理变量，记散射远场为 \(A(\omega)\)，采用 \(e^{ikr}/r\) 归一化。任取球心 \(x_*\)，令
\[
 A_*(\omega)=k e^{ik(\omega-d)\cdot x_*}A(\omega),\qquad
 a_\ell=\|\Pi_\ell A_*\|_{L^\infty(S^2)} ,
\]
其中 \(\Pi_\ell\) 是第 \(\ell\) 阶球谐投影。给定无量纲 \(s\ge\sqrt 2\)，定义
\[
 \begin{aligned}
 X_\ell(s)&=\frac{m_\ell |T_\ell(s)|}{\sqrt{s^4-s^2}},&
 Y_\ell(s)&=|T_\ell'(s)|,\\
 \mathcal C(s)&=\sup_{0\le\theta\le1}
         \sum_{\ell\ge1}a_\ell
          \sqrt{(1-\theta)X_\ell(s)^2+\theta Y_\ell(s)^2}.
 \end{aligned}
\]
**若 \(\mathcal C(s)\) 有限，则任意实现该远场的声软体的闭包都包含在闭球 \(\overline B_{t/k}(x_*)\) 内，其中 \(t=s\max(1,\sqrt{\mathcal C(s)})\)。** 特别地，\(\mathcal C(s)\le1\) 时可直接使用半径 \(s/k\)，含等号。若 \(t\le4.48\)，则该实验至多有一个实现。这里没有给定障碍物的尺寸先验，换心后的零阶远场不参与检验。实际使用时也可用便于求和的上界 \(\sum_{\ell\ge1}a_\ell\max(X_\ell,Y_\ell)\)，任何数值判定都要控制未求出的尾项。

**换心和径向微分。** 固定任意一个实现，在坐标 \(y=k(x-x_*)\) 中将总场乘 \(e^{-ikd\cdot x_*}\)，则入射为 \(e^{id\cdot y}\)。当 \(y=r\omega\) 时，
\[
 k|x|=r+k\omega\cdot x_*+O(1/r),\qquad
 |x|^{-1}=k/r+O(1/r^2),\qquad x/|x|\to\omega.
\]
因此新远场恰为 \(A_*\)。记缩放后实现体的最远半径为 \(R\)，沿用第 6 节的 \(U,F,J\) 表示缩放后的场。只有在 \(r>R\) 时才使用完整外球面。分离变量及出射归一化给出
\[
 \Pi_\ell F=T_\ell(r)\Pi_\ell A_*,\qquad
 \Pi_\ell F_r=T_\ell'(r)\Pi_\ell A_*,\qquad
 \Pi_\ell J=2m_\ell T_\ell(r)\Pi_\ell A_*/r^2 .
\]
最后一式使用径向方程。由外域光滑性，可在每个紧含于 \((R,\infty)\) 的半径区间内作球面积分及径向微分。将球面 Laplacian 的任意固定次幂作用到任意固定次径向导数上即得球谐块的任意幂衰减，再乘点评价范数 \(\sqrt{2\ell+1}\) 即给出相应级数的一致收敛。

另有直接的端点控制。由 \(\theta=0,1\) 两项可知 \(\sum a_\ell X_\ell,\sum a_\ell Y_\ell\) 均有限。在 \(r\ge s\) 上 \(|T_\ell(r)|\le|T_\ell(s)|,\ |T_\ell'(r)|\le(s/r)^2Y_\ell\)。正阶有 \(m_\ell\ge1\)，故第一项级数控制 \(F,J\)，第二项控制 \(F_r\)，再用 \(F_{rr}=J-2iF_r\) 控制二阶径向导数。零阶给 \(F\) 一个常数，不进入 \(F_r,J\)。这些绝对一致控制不要求把实物理场等同于穿过障碍物的球谐延拓。

**在真实最远壁点取外侧极限。** 记 \(B_*=4(1-1/s^2)>0\)，对任意 \(\eta\ge0\) 取 \(\theta=\eta^2/(B_*+\eta^2)\)。由第 6 节的交叉项符号及两项单调性，对 \(r>\max(s,R)\) 有
\[
 \frac{|J+\eta F_r|}{\sqrt{B_*+\eta^2}}
 \le \left(\frac{s}{r}\right)^2
   \sum_{\ell\ge1}a_\ell\sqrt{(1-\theta)X_\ell^2+\theta Y_\ell^2}
 \le \left(\frac{s}{r}\right)^2 \mathcal C(s).
\]
若 \(R>t\)，取该实现的最远点 \(R\omega\)，将 \(\eta=h-2/R\ge0\) 固定为这一点的曲率参数。从 \(r>R\) 沿外射线 \(r\omega\) 趋近壁，利用该实现的外侧光滑性得
\[
            \frac{|J+\eta F_r|(R,\omega)}{\sqrt{B_*+\eta^2}}
              \le (s/R)^2\mathcal C(s)<1 .
\]
即使 \(\mathcal C(s)=1\)，也因 \(R>s\) 保持严格小于一。第 6 节的壁面等式和入射下界给出矛盾。若 \(t\le4.48\)，两体都在闭球中，由球的特征值随半径按平方反比缩放及 \(4.48\) 处的严格谱隙，取略大的开球仍有 \(\lambda_2>1\)。第 4 节于是给出唯一性。

**与已有单次远场检验比较。** 由 \(T_\ell\) 的递推得
\[
 T_\ell(s)=\sum_{j=0}^\ell i^j c_{\ell j}s^{-j},
 \qquad c_{\ell j}=\frac{(\ell+j)!}{2^j j!(\ell-j)!}.
\]
在[最远点曲率原判据](../farthest-wall-curvature.md)中，记
\(p=\sum_\ell a_\ell\sum_{j=1}^\ell j c_{\ell j}s^{-j-1}\)，
\(q=\sum_\ell a_\ell X_\ell\)。原充分界用 \(\sqrt{p^2+q^2}\)。对每个 \(\theta\) 有
\[
 \sum a_\ell\sqrt{(1-\theta)X_\ell^2+\theta Y_\ell^2}
 \le\sqrt{1-\theta}\,q+\sqrt{\theta}\,p
 \le\sqrt{p^2+q^2}.
\]
如果原上界有限且有某个非零正阶项，则由正系数公式 \(X_\ell,Y_\ell>0\) 对该项同时成立。内点 \(\theta\) 时第一项不等式严格，两端时第二项严格。由 \(p+q<\infty\) 可知整个 \(\theta\) 区间上的级数一致收敛，取得最大值后仍严格改善。

**半径参数无需搜索。** 固定中心。对 \(\sqrt{2}\le s<t\)，有
\[
                     t^2\mathcal C(t)\le s^2\mathcal C(s).
\]
事实上 \(s^2 X_\ell(s)=m_\ell |T_\ell(s)|/\sqrt{1-s^{-2}}\) 对 \(\ell\ge1\) 严格递减。\(s^2Y_\ell(s)\) 由 (6) 单调不增，且 \(\ell\ge2\) 时因 \(j=2\) 的正系数而严格递减。因此对每个 \(\theta\) 逐项成立非严格不等式。若 \(\mathcal C(s)<\infty\)，且有某项 \(\ell\ge2\) 的 \(a_\ell>0\)，那么对每个 \(\theta\) 至少有一项严格。由两端点级数控制，\(t\) 处关于 \(\theta\) 的和一致收敛并达到最大值。在这个最大值对应的 \(\theta\) 比较即得严格不等式。

任取目标无量纲半径 \(L\ge\sqrt2\)。若对某个允许的 \(s\) 有 \(s\max(1,\sqrt{\mathcal C(s)})\le L\)，则 \(s\le L\) 且 \(L^2\mathcal C(L)\le s^2\mathcal C(s)\le L^2\)。反向取 \(s=L\) 即可。因此本节的唯一性充分条件对固定中心只需检查
\[
                                \mathcal C(4.48)\le1 .
\]
中心的选取仍然会影响这个量。即使检验不通过，也不能据此推断存在两个实现。

[首稿独立审稿](../../experiments/danus/signed-runs/round12-free/gateway-error/verification.json)通过，但[首稿网关返回 HTTP 500](../../experiments/danus/signed-runs/round12-free/gateway-error/receipt.json)，没有为首稿生成事实 ID。含半径单调性的加强稿已由原生 Danus 接受，见[事实 d8e20ab2a9854a86](../../experiments/danus/signed-runs/round12-free/d8e20ab2a9854a86.md)和[独立 AI 审稿 0e0a54db1ffc936b](../../experiments/danus/signed-runs/round12-free/receipt.json)。本节未作 Lean 内核验证。

**单独的书面补充。** 若 \(a_1>0\) 而所有 \(\ell\ge2\) 的 \(a_\ell\) 均为零，仍有严格单调性。这时
\[
 s^2X_1(s)=\sqrt{\frac{1+s^{-2}}{1-s^{-2}}}>1=s^2Y_1(s),
 \qquad s^2\mathcal C(s)=a_1s^2X_1(s),
\]
亦严格递减。该算式只描述检验量，没有假定这类数据可由真实障碍物产生。
