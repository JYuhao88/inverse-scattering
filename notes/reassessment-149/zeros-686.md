# 第 686 轮　平行无碰端迫使散射项的零点逼近零面

[684 有限投影](projection-684.md) · [685 周期](periods-685.md) · [680 代数情形](branches-680.md)

## 1　必需的零点

固定 684 的一般偏置小盘和其中一个原始循环 \(v=u^{2m}\)，也可用 680 的相同循环。用坐标
\[
 \rho=u^{-m},\qquad X=\rho^2 n+\tfrac12(s-w^2/2)\bar n+\rho wd,\qquad
 C(u,s)=u^{-m}T(u,s)=c(s)+O(u).
\]
原始指 \(2m\) 为该循环长度。取图上实际根对应的两项散射积分 \(F_\sigma\)，与 684 的关系是 \(H_\sigma=e^{\kappa_\sigma\rho w}-F_\sigma\)，\(\kappa_\sigma=\sigma ik\)。则
\[
             F_\sigma(\rho,s,C(u,s))=e^{\kappa_\sigma\rho C(u,s)}.       \tag{1}
\]
\(r_y/\rho\) 在图上趋于同一 \(b_y(s)\)，整个小盘可一致选择。缩到任意更小的非空偏置盘 \(E\)，取任意开圆盘 \(V\Subset\mathbb C^*\) 与一个 \(u=\rho^{-1/m}\) 的连续支。

**定理。** 存在 \(M<\infty,R_0\)，使每个 \(R>R_0\) 都有 \(\rho/R\in V,\ s\in E\)，至少一个符号的散射积分在
\[
                         |w-C(u,s)|\le M/\log R                         \tag{2}
\]
内有零点。若 \(m>1\)，每个符号分别有此性质，允许不同点。这里是复坐标中单独的散射积分为零。中心处由 (1) 必非零。没有断言零点本身给出另一张总场零面。

## 2　若存在无零窗口

反设有趋于无穷的 \(R\) 序列，在所选窗口内待检验的符号都于 \(|w-C|<\delta_R\) 无零，其中 \(\delta_R\le1,\ \delta_R\log R\to\infty\)。若 (2) 没有统一常数，逐次取增大的 \(M\) 与更大的 \(R\) 即可做到。以下可缩小 \(V,E\) 以保证内估计。

在 \(|w-C|\le\epsilon R\) 内，
\[
 r_y^2/\rho^2=2(s-n\cdot y)-2wy\cdot d/\rho+
             \big(|y|^2-(s-w^2/2)\bar n\cdot y\big)/\rho^2.
\]
取充分小固定 \(\epsilon>0\) 保证根在整个盘内单值且模 \(\asymp R\)。故一项 \(F=F_\sigma\) 的 \(\log |F|\le KR\)，而 (1) 给 \(\log|F(C)|\ge-KR\)。Jensen 公式给半径 \(2\sqrt R\) 内零数（计重）\(O(R/\log R)\)。取介于 \(\sqrt R,2\sqrt R\) 间的无边界零点半径，在此盘除去有限 Blaschke 乘积。余因子的对数实部由边界给上界 \(KR\)，中心实部至少 \(-KR\)。由半盘内正调和函数估计及 Cauchy 导数估计，其对数导数为 \(O(\sqrt R)\)。每个 Blaschke 因子在 \(|w-C|\le\delta_R/2\) 的对数导数为 \(O(1/\delta_R)\)。因此
\[
 \left|\partial_w\log F\right|
      \le O(\sqrt R)+O\left(\frac{R}{\delta_R\log R}\right)=o(R).        \tag{3}
\]

若 \(m>1\)，令 \(\zeta=e^{2\pi i/m}\)，\(\Delta C=C(\zeta u,s)-C(u,s)\)。这两点的 \(\rho\) 相同且在同一距离根图内，因为首项 \(b_y\) 相同。原始性保证 \(\Delta C\) 不恒为零，否则 \(T\) 不需长为 \(2m\) 的循环。选一个偏置使首项非零，记其幂为 \(j\)，则 \(m\nmid j\)，且 \(|\Delta C|\ll\delta_R\)。沿连接线段积分 (3)，取实部并用 (1)，得
\[
             |\Re(\kappa_\sigma\rho\Delta C)|\le o(R)|\Delta C|.
\]
因为 \(1-j/m\ne0\)，可在 \(V\) 内固定 \(\rho/R\) 使左端主项实部非零，矛盾。这一步只用单个符号。

## 3　二阶方程在图上强迫两个相反的修正

只剩 \(m=1\)。简记 \(C=C(\rho^{-1},s)=c+c_1/\rho+O(\rho^{-2})\)，\(\kappa=\kappa_\sigma,\ L=\log F\)。令
\[
 D=L_w|_{w=C},\qquad J=L_{ww}|_{w=C}.
\]
由 (3) 及缩盘 Cauchy 估计，\(D,D_s,\rho D_\rho=o(R)\) 且 \(J=o(R\log R)\)。这里 \(D_s,D_\rho\) 是沿图的导数。对数只需局部选择。

在 \(t=\rho^2,\ p=s-w^2/2,\ z=\rho w\) 坐标中 \(\Delta=2\partial_t\partial_p+\partial_z^2\)，故
\[
 \Delta=\rho^{-1}\partial_{\rho s}+
          \rho^{-2}(\partial_{ww}+w\partial_{ws}+\partial_s).
\]
每一项的核在这些无碰图内满足 Helmholtz 方程。由 (1) 沿图有
\[
 L_s=(\kappa\rho-D)C_s,\quad L_\rho=\kappa C+(\kappa\rho-D)C_\rho,\quad
 L_{ws}=D_s-JC_s,\quad
 L_{\rho s}=(\kappa-D_\rho)C_s+(\kappa\rho-D)C_{\rho s}-C_\rho L_{ws}.
\]
将方程乘 \(\rho^2/F\) 并代入得到精确式
\[
\begin{aligned}
0={}&(\kappa^2\rho^2-D^2)(CC_s-1)
 +(\kappa\rho-D)^2\rho C_\rho C_s\\
 &+(1-CC_s+\rho C_\rho C_s)J+\rho(\kappa\rho-D)C_{\rho s}\\
 &+(2\kappa\rho-D)C_s-\rho C_sD_\rho+(C-\rho C_\rho)D_s .
\end{aligned}                                                         \tag{4}
\]

先除以 \(\rho^2\) 取极限，得 \(cc'=1\)，其中撇号为对 \(s\) 求导。于是 \(J\) 的系数为 \(O(1/\rho)\)，含 \(J\) 项为 \(o(R)\)。再除以 \(\rho\) 取极限，前两项中的 \(\kappa^2 c_1c'\) 正好抵消，剩下
\[
                       \kappa c c_1'+2c'=0 .
\]
对 \(\kappa=\pm ik\) 同时成立将迫使 \(c'=0\)，与 \(cc'=1\) 相矛盾。这就证明了定理。

**反查。** 不可把 (4) 的 \(D^2\) 直接当作压制异常增长的二次项。代回 \(J=F_{ww}/F-D^2\) 后所有 \(D^2\) 恰好消失。单靠 Jensen 零数上界也无法排除一个极近零点。若能从真实压力推出任一上述双符号无零窗口，则可排除此端。目前没有该推论。
