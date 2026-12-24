# 第 1393 轮　调和替换给出全远幅缺陷。容许趋细的外伸部分及无界近场

[Poisson 检验](poisson-1393.md) · [有符号配对](trace-1393.md) · [极限几何](limit-1393.md) · [强平衡势与有限秩](sat-1385.md)

## 一　数据与结论

令合法件 \(D_j\Subset B_R\) 的 Newton 平衡势补 \(p_j=1-e_j\) 局部二范数收敛到某一固定合法光滑件闭包 K 的平衡势补 p。可先用[极限几何第二、三节](limit-1393.md)识别 K。令 \(S=\partial K,\ \Omega=\mathbb R^3\setminus K\)，法线指向流体，\(b=\partial_\nu p>0\)。固定原题 k,d，记 \(U_j,a_j\) 为真实总场及远幅。无须原声场在任何球上一致有界，也不要求 \(\bar D_j\) 趋于 K 的任何小邻域。此处的场界全部针对下文另解的辅助问题。

取一列 \(s\downarrow0,\ s<1/3\)，使 s 为每个 \(p_j\) 正集中的正则值，并为 p 的正则值。按 Sard 定理可取。设
\[
 L_{j,s}=\{p_j=s\},\qquad A_{j,s}=\{0<p_j<s\}.
\]
对 \(L_{j,s}\) 上连续实或复 h，令 \(v_{j,s}[h]\) 在 A 内调和、在真壁零值、在 L 上为 \(s h\)。定义支于 L 的复测度
\[
          \lambda_{j,s}(h)= k^2\int_{A_{j,s}} U_j v_{j,s}[h]\,dx.
\]

由最大值原理，
\[
       \|\lambda_{j,s}\|_{\mathrm{TV}}
                     \le k^2\int_{A_{j,s}} p_j|U_j| .
\]
先固定 s 令 j 趋无穷，允许抽取共同子列。假设
\[
 \limsup_{s\downarrow0}\limsup_j\|\lambda_{j,s}\|_{\mathrm{TV}}<\infty,
 \quad\lambda_{j,s}\stackrel{*}{\rightharpoonup}\lambda_s,\qquad
           \lambda_s\stackrel{*}{\rightharpoonup}\lambda .            \tag{1}
\]
全部测度在固定闭球 \(\bar B_{2R}\) 中，仅有首项界时先舍去有限个可能无界的较大 s，再用对角抽列得到后两项。允许 \(\lambda\) 在 \(\Omega\) 内部有质量。取 K 的真总场 \(U_K(x,-\omega)\) 定义
\[
   H^\omega(x)=
     \begin{cases}
       U_K(x,-\omega)/p(x)&x\in\Omega,\\
       \partial_\nu U_K(x,-\omega)/b(x)&x\in S .
     \end{cases}
\]
这是光滑至 S 的比值。则
\[
 \boxed{\quad \lim_j a_j(\omega,d)=a_K(\omega,d)
                  +\frac1{4\pi}\int_{\bar\Omega}H^\omega\,d\lambda .\quad}       \tag{2}
\]
收敛在观察方向逐阶成立。公式使用已知真件 K 的测试解，并不把原数据换成全部入射。

特别当外伸部分不会停留在 \(\Omega\) 中（每个内紧集最终不碰 \(\bar D_j\)），\(\lambda\) 支于 S。此时
\[
          \lim_j a_j=a_K\quad\Longleftrightarrow\quad \lambda=0.     \tag{3}
\]
更一般地，若 \(\operatorname{supp}\lambda\subset S\)，且每个固定球谐读数趋于某合法 \(I\Subset\operatorname{int}K\) 的对应远幅读数，则必有
\[
                     d\lambda= b\,U_I(\cdot,d)\,dS .               \tag{4}
\]
所以只要该极限测度与面测度互奇，就有 K 和 I 的精确同测。这里不需要先知道 \(U_j\) 在 S 外侧任意近处受控。

## 二　精确恒等式

在 \(D_j\) 的流体中解
\[
    (\Delta+k^2 1_{\{p_j>s\}})V_{j,s}=0,\qquad
                     V_{j,s}|_{\partial D_j}=0 ,
\]
取与真问题相同的入射约定和出射余项，另记入射方向为参数，远幅为 \(a_{j,s}\)。在 \(\Omega\) 用 p 同样定义 \(V_s,a_s\)。对每个固定问题，取大球上的出射 DtN 和入射右端，主部为 Laplace，零阶有界，给 Fredholm 问题。齐次时由实系数及出射通量得外部为零，跨正则界面两侧有相同零 Cauchy 数据，逐域唯一延拓即得零。亦可直接用有界势唯一延拓。

用 \(U_j(\cdot,d)-V_{j,s}(\cdot,d)\) 与 \(V_{j,s}(\cdot,-\omega)\) 的无共轭 Green 公式，

\[
 \begin{aligned}
 4\pi(a_j-a_{j,s})(\omega,d)
    &= k^2\int_{A_{j,s}}U_j(x,d)V_{j,s}(x,-\omega)\,dx\\
    &= \lambda_{j,s}\big(V_{j,s}(\cdot,-\omega)/s\big).             \tag{5}
 \end{aligned}
\]
第一行因差场出射且在辅助方程下源为 \(-k^2 1_A U_j\)，大球面上测试场的出射部分与出射差场反对称配对为零，平面波项为远幅乘 \(-4\pi\)。第二行用静态子域上的 Dirichlet 唯一性。

## 三　辅助解的固定 s 极限，包含移动水平面

在固定 \(B=B_{3R}\) 中补零，有两条紧性事实。

* 任一 \(H^1(B)\) 有界列 \(w_j\) 在 \(D_j\) 为零，取一阶弱极限 w。则 w 在 S 的迹为零。确实由[Poisson 稿第二节](poisson-1393.md)的局部一阶强收敛及
\(\|\nabla p_j\|_2^2=\int d\Delta p_j\to\int d\Delta p=\|\nabla p\|_2^2\)
（用固定球截断读总质量），有全空间梯度强收敛。对任意紧支于 B 的光滑 \(\phi\)，
\[
               \int\nabla p_j\cdot\nabla(\phi w_j)=0 .
\]
传极限得到 \(\int_S b\phi w=0\)，而 b 处处为正。

* 任一在 S 邻域和 K 中为零的光滑外域测试函数 \(\phi\)，可用 \(\phi p_j/p\) 作真壁零迹近似，在 B 一阶强收敛。允许 \(\phi\) 不在外球为零。由光滑边界零迹密度，这批极限测试足以写出外部弱方程。

固定 s，\(1_{\{p_j>s\}}\to1_{\{p>s\}}\) 于任意局部有限次方均值。证明 \(V_{j,s}\) 在 B 一阶有界。若不然，按一阶范数归一，取一阶弱、二范数强极限。用上面两条传递外部方程和球面条件得 \(\Omega\) 部分为零。K 中归一极限不必预先为零，但零阶系数极限在那里为零。由此归一解用自身测试时的体势项趋零。大球上出射 DtN 的实部非正，故梯度二范数趋零，原极限只能是零常数，矛盾。此处球 DtN 的实部符号亦可由各阶球 Hankel 函数的模随半径递减得到。

由此对未归一列作同样传递，外部极限为 \(V_s\)，\(a_{j,s}\to a_s\)。最后一项由固定无障碍球环内估计及表示式。上述估计同样适用于任意固定阶入射方向导数，因右端仅换成相应的光滑入射导数。在方向紧集用下一阶界得到一致收敛。

记 \(H_s^\omega=V_s(\cdot,-\omega)/p\)。固定 s，在任一 \(\Omega\) 内紧集有
\[
                   V_{j,s}-p_j H_s^\omega\to0
                           \quad\text{一致，入射取 }-\omega.        \tag{6}
\]

在稍大内球中两项相减，差在真壁取零，二范数趋零。差的 Laplace 项在流体部分的二范数也趋零。确实 \(H_s^\omega\) 局部有界一阶导、二阶导局部六次可积（由有界势方程及内估计），\(p_j\) 有界且梯度强收敛，展开乘积用 \(pH_s^\omega=V_s\) 即得。按[Poisson 稿 (5)](poisson-1393.md)同一补零 Kato 估计得到 (6)。通过同样的子列证明，也可取任意收敛的方向及固定阶方向导数。

\(L_{j,s}\) 在固定 s 下充分晚时均在
\(\bar B_{2R}\cap\{p\ge s/2\}\)，由 Poisson 稿 (3)。因此在 L 上除以 s 后仍可用 (6)。这一步也覆盖远离 S 的趋细部分。将 (5) 在固定 s 下传极限，得到
\[
       4\pi(\lim_j a_j-a_s)(\omega,d)
                             =\int H_s^\omega\,d\lambda_s.         \tag{7}
\]
可在 \(p<s/2\) 处连续截断后作弱星测试。每个 \(\lambda_s\) 支于 \(\bar B_{2R}\cap\Omega\)，故 \(\lambda\) 支于 \(\bar B_{2R}\cap\bar\Omega\)。若无上述外伸部分，\(p_j\to p\) 于 \(\Omega\) 内紧集一致，故 \(\lambda_s\) 支于 \(\{p=s\}\)，\(\lambda\) 支于 S。

## 四　s 趋零

在固定光滑 K 的外部，\(V_s\) 对充分小 s 的局部一阶界由上一节相同的归一化论证得到，因零阶系数极限恒为 \(k^2\)，极限问题唯一。先由紧性得 \(V_s\to U_K\) 于局部二范数，再由统一 \(L^6\) 界及有界系数方程的内估计和真壁零迹边界估计，得局部 \(W^{2,6}\) 一致界，故收敛至真壁达 \(C^1\)。于是
\[
                  H_s^\omega\longrightarrow H^\omega
       \quad\text{在 }\bar B_{2R}\cap\bar\Omega\text{ 一致}.
\]
这里 p 在 S 附近至少为距离的固定正倍数，两个分子都在 S 取零。方向导数同理。用 (1) 和 \(a_s\to a_K\) 传递 (7)，得到 (2)。

## 五　支在 S 时没有看不见的非零测度

证明若有限复测度 \(\sigma\) 支在 S，满足
\[
                    \int_S\partial_\nu U_K(y,-\omega)\,d\sigma(y)=0
                           \quad(\omega\in S^2),
\]
则 \(\sigma=0\)。用 K 外域的出射 Dirichlet Green 函数 \(G(x,y)\)，归一 \((-\Delta-k^2)G=\delta\)。对称性来自两个点源的 Green 公式。其关于 x 的远幅是 \(U_K(y,-\omega)/(4\pi)\)，由自由点源远幅并在 y 中解相应出射零壁问题得到。法导可取至壁，因外球表示和 y 变量至壁正则性。

因此
\(\int_S\partial_{\nu_y}G(x,y)\,d\sigma(y)\)
在外部出射且远幅零，故恒零。于是对任意内紧支光滑源，其出射零壁解的法导均消去 \(\sigma\)，由 Green 表示且源离壁有正距。取任意光滑至壁、在远处为零、在壁取零的函数 z。其源 \((-\Delta-k^2)z\) 可用同一大球中避壁的光滑紧支源在 \(L^4\) 中逼近。相应出射解由固定截球有界逆在局部一阶二范数趋于 z，继而由 \(H^1\subset L^6\) 和 \(W^{2,4}\) 至壁估计，在边界法导一致趋于 \(\partial_\nu z\)。故任一这样的法导都消去 \(\sigma\)。法管中以法距乘任意光滑壁函数再截断即可任意指定该导数，证毕。

当 \(\lambda\) 支在 S 时，将此单射用于 \(\sigma=b^{-1}\lambda\) 得 (3)。若极限为 I 的远幅，\(U_I-U_K\) 在 \(\Omega\) 出射，边值为 \(U_I\)，Green 表示给
\[
     4\pi(a_I-a_K)(\omega,d)
                   =\int_S U_I(y,d)\partial_\nu U_K(y,-\omega)\,dS_y .
\]
与 (2) 相减得 (4)。这一步完全允许 K 自身内 Dirichlet 共振。若 \(\lambda\) 在开流体中有额外支撑，只能沿用 (2)，不以整壁的单射代替任意紧源的单射。
