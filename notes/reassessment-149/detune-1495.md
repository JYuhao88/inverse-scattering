# 第 1495 轮　大外伸口袋允许任意低谱计数，控制口径和失谐

[切换截面](protrude-1495.md) · [多中心](manyfold-1494.md) · [130 整体小容量](../audit-20261212/round-130-cross.md)

**纸笔定理，末步依赖既有接触证书。** 以下坐标已乘 k。切换截面的容量和被删支从哪些口子取得边值是两个问题。只给切换截面付费，可以让选出的场解方程，却未必控制两份原场的能量。这里不再要求每一整个删除区首根很大。以局部二范数计算对入口的响应，可容纳许多有低模的大腔，直径和低谱计数均无预设上界。常数未计算。对任意接近共振的腔，仍须入口按相应比例缩小。

## 一　任意开集的入口估计

A 是任一有界开集，T 紧，u 是包含 A 的一个真外域中方程 \((-\Delta-1)u=0\) 的解，在实体上补零，连续、局部一阶可积（梯度局部平方可积），\(|u|\le1\) 且在 \(\partial A\setminus T\) 为零。不假设 A 的边界有面元。记
\[
 L=-\Delta_A^D,\qquad \delta=\min(1,\operatorname{dist}(1,\sigma(L)))>0,
 \qquad p_m=\operatorname{cap}(T\cap Q_m),\quad Q_m=m+[-1,1]^3 .
\]
有绝对 \(C,c>0\)，对每个 y，
\[
 \boxed{\displaystyle
 \|u\|_{L^2(A\cap B_1(y))}\le
  C\,\delta^{-1}\left(\sum_m p_m^2 e^{-c\delta |y-m|}\right)^{1/2}.} \tag{1}
\]
不同入口用平方和，而非总容量。允许 A 有任意多分支。

### 1. 截断

对与 T 相遇的有限多个格，在 [截面稿第二节](protrude-1495.md) 的 \(\xi_m\) 上再乘紧支于 \(m+(-2,2)^3\)、略大于 \(Q_m\) 上为一的光滑截断。置 \(\xi=1-\prod_m(1-\xi_m)\)，在 T 邻域为一。取 \(P_j=\sum_{|m-j|_\infty\le6}(p_m+\epsilon_m)\)，只对有交的格加误差。由有界重叠、各容量有界，
\[
 \int_{2Q_j}|\nabla\xi|^2\le CP_j,\qquad
 |\operatorname{supp}\xi\cap 2Q_j|\le C P_j^3 .
\]
这里和下文 \(bQ_j\) 为绕 j 放大。取 \(v=(1-\xi^2)u|_A\) 即得 \(v\in H^1_0(A)\)，由连续零迹作小高度截断。所有误差最后下降到零。

### 2. 对偶测试的局部上界

取 \(g\in L^2(A)\) 支在 \(B_1(y)\)，范数一，\(z=(L-1)^{-1}g\)。记
\(N_j=\|z\|_{L^2(A\cap 5Q_j)}+\|g\|_{L^2(A\cap 5Q_j)}\)。有
\[
 \|z\|_{L^\infty(A\cap 2Q_j)}\le C N_j .
\]
说明任意边界的处理。将 \(|z|\) 延零，则分布意义 \(-\Delta|z|\le\mathbf1_A(|z|+|g|)\)。以 \(\phi z/\sqrt{|z|^2+s^2}\) 测试，\(\phi\ge0\) 光滑紧支，取实部，舍掉凸正项再令 s 下降即得，乘积试验在 \(H^1_0(A)\)。从 \(|z|\) 减去右侧限在 \(5Q_j\) 内的 Newton 势，在该格内次调和。势由核局部二范数给 \(O(N_j)\)，余项用单位球次平均和 \(\|z\|_2\) 控制。

取 \(\chi_j\) 在 \(Q_j\) 为一、支于 \(2Q_j\) 的统一光滑截断。分别用 \((\chi_j\xi)^2 z\)、\((\chi_j\xi)^2 u\) 测试，其中后者在整个原外域测试，给
\[
 \|\xi\nabla z\|_{L^2(A\cap Q_j)}\le C\sqrt{P_j}N_j,\qquad
 \|\xi\nabla u\|_{L^2(A\cap Q_j)}\le C\sqrt{P_j}.
\]
对 z 的源项只付 \(C P_j^{3/2}N_j^2\)，可吸收于同阶上界。u 使用真壁零迹或原外域内部截断测试。

### 3. 入口的两次平方根

写 \(q(f,h)=\int_A(\nabla f\cdot\nabla\bar h-f\bar h)\)。由 \(q(u,(1-\xi^2)z)=0\) 有
\[
 \begin{aligned}
 \int_A u\bar g
 &=\int_A\xi^2 u\bar g+q(v,z)-q(u,(1-\xi^2)z)\\
 &=\int_A \xi^2u\bar g
     +2\int_A\xi\nabla\xi\cdot(\bar z\nabla u-u\nabla\bar z).
 \end{aligned}
\]
每格取绝对值，用上一节得到 \(C P_j N_j\)，无须对 \(\nabla z\) 作点态估计。这一步保留**容量一次方**，即使 A 在入口处有尖点。

令 \(\varphi(x)=\beta\delta\langle x-y\rangle\)，\(\beta>0\) 为绝对小常数。谱定理给
\[
 \|(L-1)^{-1}\|_{H^{-1}\to H^1_0}
 \le\sup_{\lambda\in\sigma(L)}\frac{1+\lambda}{|\lambda-1|}
 \le3/\delta .
\]
共轭型 \(q(e^{-\varphi}f,e^\varphi h)-q(f,h)\) 的范数至多 \(2\beta\delta+\beta^2\delta^2\)。由扰动级数和 g 的支集，
\(\|e^\varphi z\|_{H^1_0}\le C/\delta\)。每一 A 有界，乘权的恒等式合法，不需直径一致有界。故
\(\sum_j e^{2\beta\delta|j-y|} N_j^2\le C/\delta^2\)。
Cauchy、有限邻格平移和 \(\epsilon_m\downarrow0\) 得 (1)，可用 \(c=2\beta\)，例如 \(\beta=1/32\)。

## 二　用于分散的有界公共分支

沿用[截面稿第一节](protrude-1495.md) 的条件 1、2、开分解和 \(\partial A_i\) 条件，将 \(\lambda_1(A_i)>\eta^{-1}\) **替换**为以下检验。可选开集 \(B_i\subset A_i\)、紧集 \(T_i\)，满足
\[
 \begin{split}
 &\partial B_i\subset\bar D_i\cup T_i,\qquad
 \delta_i=\min(1,\operatorname{dist}(1,\sigma(-\Delta_{B_i}^D)))>0,\\
 &\delta_i^{-1}\sup_y
 \left(\sum_m\operatorname{cap}(T_i\cap Q_m)^2 e^{-c\delta_i |m-y|}\right)^{1/2}
 <\eta,\qquad
 \sup_y |(A_i\setminus B_i)\cap B_1(y)|<\eta .                     \tag{2}
 \end{split}
\]
也允许原高首根检验与 (2) 按 i 分别选用。则存在统一 \(\eta>0\) 排除异对。这包括 \(B_i=A_i\)，亦可从各大腔挪动截口，丢下的短领只计单位球体积。入口 T 不必是切换截面 C 的子集，但不能漏掉大腔在球面等处未取零迹的入口。

证明。反设取 \(\eta_n\downarrow0\) 序列。对以最大真场上界归一的 \(U_i\) 应用 (1)，在各移动单位球内，删掉的 \(B_i\) 上的场二范数至多 \(C\eta_n\)，其余 \(A_i\) 上至多 \(\sqrt{\eta_n}\)。所以原稿 (4) 成立。此前的切换荷估计只用 C。此后仍在 L、W 上取能量下限和接触极限，未使用 \(A_i\) 的谱号。故证毕。若用有限个固定组代替每一 \(B_i\)，每组有独立的 \(\delta\) 和 T，可把 (2) 的各组响应上界平方相加后开方，要求和小，同一证明对组数也一致（用不交开组）。

检验可粗化。令 \(p_*=\sup p_m\)，则 (1) 右侧去掉 C 后的上界可取以下三者的小者（略去常数）：
\[
 \delta^{-1}\|p\|_{\ell^2},\qquad
 p_*\,\delta^{-5/2},\qquad
 \sqrt{p_*\mathcal W(T)}\,\delta^{-3/2}.
\]
末式由 \(\sup_{r\ge0}(1+r)e^{-c\delta r}\le C/\delta\)。例如所有腔共一个小圆口时，失谐只需大于口半径的充分大固定倍数。固定失谐下可允许无界总口容量，几何切换的 \(\mathcal W(E)\) 仍须另查。大腔可取任意大有限球避开离散共振半径、再相应缩小口子。这只是说明 (1)–(2) 的局部检验不蕴涵低谱个数有限制，没有由此造出同测场。

**无失谐时。** 在 r 为 \(\pi\) 的开球以正则第一模作 u，T 空，方程和齐次零迹均成立而质量不消失。这是局部方程反查，未满足真外域输入。去掉 (2) 需另用物理场连接、独立实列或远端通量，不能直接使用入口估计。
