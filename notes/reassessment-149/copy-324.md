# 第 324 轮　三项指数矩的局部转移与非凸填充体

[局部容量截断](sparse-322.md) · [上轮凸填充体](length-323.md) · [第 52 轮的固定横宽](../audit-20261212/round-fifty-two-tube.md)

## 1　固定对的判据

沿用[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)。以 \(1/k\) 为长度单位，令 \(G\) 为无界公共外域，\(H=\mathbb R^3\setminus G\)。选参考件 \(D\)，取任意单位轴 \(e\)，写 \(y=x+te,\ x\perp e,\ p=e^{id\cdot y}\)，将 \(e\) 定向使 \(d\cdot e\ge0\)。设 \(\bar D\subset\{|x|\le B\},\ B\ge2\)。相对这组坐标，
\[
  \operatorname{cap}(\partial D\cap\{|t-j|\le2\})\le\eta
                                   \qquad (j\in\mathbb Z) .                   \tag{1}
\]
不限制直管的轴长，另一件可离开直管。以下假设只涉及有源的格 \(j\)，即 \(\partial D\cap\{|t-j|\le1\}\ne\varnothing\)。固定 \(M\ge2\)，选实际外壁片
\[
               E_j\subset\partial H\cap\{|t-j|\le M,\ |x|\le M B\}.
\]
三项函数空间取
\[
                 \mathcal V=\operatorname{span}_{\mathbb C}
                           \{e^{it},e^{-it},p(y)\}.
\]
若 \(d=e\) 只需前两项。要求在每个格有 \(\mathcal V\) 的一组基 \(f_{jr}\) 和支在相应壁片上的正概率测度 \(\sigma_j\)，满足下列条件，常数 \(A\ge1\) 可随几何变动。

* \(\sigma_j\) 的 Yukawa 能量 \(\iint Y(y-y')\,d\sigma_j(y)d\sigma_j(y')\le A\)，其中 \(Y=e^{-r}/(4\pi r)\)。基在其支撑上模至多 \(M\)，且 Gram 矩阵 \((\int\overline{f_{jr}} f_{js}\,d\sigma_j)_{rs}\ge M^{-1}I\)。
* 在 \(\partial D\cap\{|t-j|\le1\}\) 上，每个基函数的限制都有全空间有界 Lipschitz 延拓，模至多 \(M\)，梯度至多 \(M/\eta\)。不要求延拓仍解方程。使用原基来匹配，延拓仅用于估算其在源上的矩。

则存在只依赖 \(M\) 的 \(c(M)>0\)，使得
\[
                 \boxed{\qquad \eta(A+\log B)\le c(M)
                          \quad\Longrightarrow\quad
       \text{两件不可能同测}.\qquad}                                         \tag{2}
\]
实际假设也可直接用于任何满足 \(\Phi*q=p\) 的测度支撑，\(\Phi=e^{ir}/(4\pi r),\ q=\partial_\nu U_D\,dS\)。若比较件和参考件相同，整组假设不可能成立。没有用人为凸包上的场值，也没有在隐蔽公共口袋中认定等场。

## 2　构造满足全部三矩的测度

设同测。由真实补零单层表示和无界公共外域上的等场，
\[
                         \Phi*q=p\quad\text{于 }\partial D\cup\partial H .
\]
取[第 322 轮局部容量稿 §2](sparse-322.md)的 \(q_j=\theta_j(t)q\)、\(N=\|q\|_{H^{-1}}>0\)、片能量 \(n_j\)。这里 \(N^2=\langle q,Y*q\rangle\)，第一槽共轭，\(\sum n_j^2\le C N^2\)。由该文 (5)、(6)，
\[
 q_j=A_{0j}-\operatorname{div} A_{1j},\qquad
 \|A_{0j}\|_1\le C\sqrt\eta\, n_j,\quad
 \|A_{1j}\|_1\le C\eta^{3/2}n_j,\qquad
 \sum_j\|A_{1j}\|_2^2\le C N^2.                                             \tag{3}
\]
第二项的一范数用到 \(\|\xi_j\|_2\le C\eta^{3/2}\)。分解支撑仅扩大到 \(|t-j|\le3,\ |x|\le B+1\)。因此各 \(m_{jr}=\int\overline{f_{jr}}\,dq_j\) 的模至多 \(C_M\sqrt\eta\,n_j\)。这里用延拓和 (3)，Lipschitz 测试可先光滑化。

取 \(dg_j=\sum_r c_{jr}f_{jr}\,d\sigma_j\)，系数由该格 Gram 矩阵求逆作用于 \(m_j\)。所以
\[
  \int\bar f\,d(q_j-g_j)=0\quad(f\in\mathcal V),\qquad
  |g_j|\le C_M\sqrt\eta\, n_j\sigma_j .                                      \tag{4}
\]
记 \(g=\sum g_j\)。每个 \(g_j\) 的负一范数至多 \(C_M\sqrt{\eta A}\,n_j\)。有限重叠给
\[
                        \|g\|_{H^{-1}}\le C_M\sqrt{\eta A}\,N .                \tag{5}
\]
例如把任意 \(H^1\) 测试乘等于一于 \(|t-j|\le M\)、在 \(M+1\) 以外为零的截断，各片测试范数平方和至多 \(C_M\) 倍全范数平方。无需负一阶内积在不交支撑上正交。

## 3　先消掉两侧的长程波

由 \(p\in\mathcal V\) 和两壁真实复迹，
\[
            0=\langle q-g,p\rangle=\langle q-g,\Phi*q\rangle .
\]
各配对可在紧支撑附近截断。单层真迹连续，和 \(H^1\) 配对相符，可由局部光滑化同时在 \(H^1\) 和一致范数下收敛核实。Yukawa 部分实部由 (5) 至少为 \((1-C_M\sqrt{\eta A})N^2\)。余下取 \(W=\Phi-Y\)，证明
\[
 |\langle q-g,W*q\rangle|
       \le C_M\big(\eta\log B+\eta/\delta+\delta^2\big)N^2
                                              \quad(0<\delta<1).             \tag{6}
\]
这里对完整出射核估计，不要求它在全空间正定。

对格 \(j,h\) 记 \(m=|j-h|\)。在 \(m\le C_M' B^2\) 内，用 \(C_M/(1+m)\) 控制 \(W\) 和一阶导，二阶弱导还要加 \(C{\bf1}_{r<1}/r\)。界来自径向展开和实际轴距，近零无点质量。对 \(q_j,q_h\) 使用两侧 (3)，对 \(g_j,q_h\) 使用 (4) 和单侧 (3)。非奇性项按离散 Young 至多 \(C_M\eta\log B\,N^2\)。奇项只用于两侧 \(A_1\)。在 \(r\ge\delta\) 使用一范数，只有有界个相邻格，代价 \(C_M\eta N^2/\delta\)。在 \(r<\delta\) 用三维 Young，核的一范数为 \(2\pi\delta^2\)，代价 \(C_M\delta^2 N^2\)。跨测度的单侧配对可以先磨光 \(W\)，弱一阶导有界，光滑化后对 \(q_h,g_j\) 的配对由核连续性取极限。

取 \(C_M'\) 足够大。对 \(m>C_M'B^2\)，令 \(\epsilon=\operatorname{sign}(j-h)\)，在两格扩大支撑上以
\[
                  \frac{e^{i\epsilon(t_y-t_{y'})}}{4\pi m}
\]
近似 \(W(y-y')\)。函数值、两边各至一阶的导数及其混合导数的误差均为 \(O_M(B^2/m^2)\)。事实上 \(r-|t_y-t_{y'}|=|x-x'|^2/(r+|t_y-t_{y'}|)\) 连同至二阶导为 \(O_M(B^2/m)\)，\(1/r-1/m\) 连同这些导为 \(O_M(1/m^2+B^2/m^3)\)，指数衰减项直接吸收。主项与 \(q_j-g_j\) 的配对按 (4) 逐格严格为零，负向和正向各用一个指数。误差由 (3)、(4) 求和，至多
\[
                C_M\eta\sum_{m>C_M'B^2}(B^2/m^2)N^2\le C_M\eta N^2 .
\]
没有在 \(t_y=t_{y'}\) 处求 \(\exp(i|t_y-t_{y'}|)\) 的二阶导。合并即得 (6)。先取 \(\delta\) 小，再取 \(c(M)\) 小，则实部仍严格正，矛盾。

## 4　与稀疏性分开的固定对版本

本证明给任意固定对一个可独立检验的条件。设已能在真实填充壁上造出复测度 \(g\) 且 \(\langle q-g,p\rangle=0\)。同测必有
\[
  N^2\le N\|g\|_{H^{-1}}+
                      |\langle q-g,(\Phi-Y)*q\rangle| .                       \tag{7}
\]
这里 \(q\) 只用参考件一次正问题。对一般几何，(7) 缺的是右边两项共同的小量。§§1–3 的作用在于纯几何地同时压低两项，避免估计任意大管长的绝对调和和。它仍需足够低的局部容量及允许匹配的实壁片。本文为项目内纸笔推导。
