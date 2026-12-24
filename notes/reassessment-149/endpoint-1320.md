# 第 1320 轮　按零集体积局部化的对称截断

[分块负矩](packing-1320.md) · [四相估计](holder-1317.md) · [方向分解](density-1318.md) · [二阶配对](area-1318.md) · [正密度点](flat-1319.md)

纸笔稿，[复核记录](review-1320.md)。 沿用同轮分块稿中的无口袋临界列和符号。仍取 \(1/2<\beta<1,\ s=(1-\beta)/\beta\)。本稿不要求二阶核双重绝对可积。记
\[
   h(r)=\sum_i\int\min(r^{\beta-1},r^{2\beta-1}/D_i(x))\,d\mu_i(x).
\]
则沿所取极限有
\[
             \boxed{\quad\liminf_{r\downarrow0}h(r)>0.\quad}            \tag{1}
\]
特别地，不能对所有方向均有 \(\mu_i\{D_i\le t\}=o(t^s)\)。确实置 \(t=r^\beta\)，有
\(h(r)=t^{-s}\sum_i\int_1^\infty\mu_i\{D_i\le tv\}v^{-2}\,dv\)，由 \(s<1\) 和支配收敛即得。这里弱端点条件只要求小密度尾部消失，比要求 s 阶负矩有限更弱。

## 一　小零集使两相乘积额外衰减

固定 \(i\ne j\)，选单位实投影 a 使 \(a\cdot c_i>0>a\cdot c_j\)。取室侧 \(-u\) 的投影正负部 \(f_i,f_j\)，公共侧 V 的投影正负部 \(g_i,g_j\)。这四份非负函数两两互斥。室侧支在 \(\{V=0\}\) 内（按几乎处处理解）。在 \((x,t)\in\mathbb R^4\) 乘 \(e^{kt}\) 提升，仍沿用原符号。以 \((x,0)\) 为球心记
\[
 J_F(a_0,x)=a_0^{-2}\int_{B^4_{a_0}(x,0)}
       |\nabla F(z)|^2|z-(x,0)|^{-2}\,dz,\quad
 P_i=(J_{f_i}J_{g_i})^{1/4}
\]
及相应的 \(P_j\)。按 [1319 §二、四](flat-1319.md) 与 [1318 式 (9)–(10)](density-1318.md)，在固定有界窗内，所有充分小尺度均有
\[
 P_i(R,x),P_j(R,x)\le C,\quad P_i(R,x)P_j(R,x)\le C R^{2\beta},
 \quad D_i(x)\le C P_i(R,x),\quad \mu_i(B_{R/4}(x))\le C R^2P_i(R,x).    \tag{2}
\]
两 P 对半径均不减。每一份 F 的四维 Laplacian 为非负测度，i 组的两份分别控制常数乘 \(e^{kt}d\mu_i\,dt\)，j 组相同。因此球上截断也给出
\[
 \mu_i(B_b(x))\le C\min_{F=f_i,g_i}
               \|\nabla F\|_{L^2(B^4_{3b}(x,0))}.                    \tag{3}
\]

置 \(\theta(x,r)=|\{V=0\}\cap B_r(x)|/|B_r|\)。对每个 \(p>0,\ r\le R,\ |x-z|\le 16R\)，只要 \(64R\) 在上述尺度内，则
\[
 \begin{aligned}
 D_i(x)&\le C_p\theta(x,r)^p P_i(64R,x),\\
 \mu_i(B_{r/16}(x))&\le C_p\theta(x,r)^p R^2 P_i(64R,z).
 \end{aligned}                                                            \tag{4}
\]
第一式只需在 \(\mu_i\) 几乎处处使用。核实 θ 很小时的增益。缩写 \(B^4_r=B^4_r(x,0)\)。\(f_i\) 的正集只占 \(B^4_r\) 的至多 \(C\theta\) 比例。对任意整数 N，在半径 \(r/2\) 和 r 间取 N 个等距步骤。每步用次调和均值估计内球上界，再用正集体积，便有
\[
 \int_{B^4_{r/2}} f_i^2\le C_N\theta^N\int_{B^4_r}f_i^2
                    \le C_N\theta^N r^2\int_{B^4_r}|\nabla f_i|^2 .
\]
末步因至少一半体积为零，用 Poincaré。不够小时只需无增益估计。故 \(J_{f_i}(r/8,x)\le C_N\theta^N J_{f_i}(r,x)\)，用到了 \(J_F(b,x)\le C b^{-6}\int_{B^4_{2b}} F^2\)。另一份 \(J_{g_i}(r/8,x)\le64J_{g_i}(r,x)\) 直接由核积分。由两相单调性得第一式。Caccioppoli 还给
\(\int_{B^4_{r/4}}|\nabla f_i|^2\le C_N\theta^N\int_{B^4_r}|\nabla f_i|^2\)。
将右侧积分控制于 \(C R^4 J_{f_i}(64R,z)\)，对 \(g_i\) 用无增益版本，再对 (3) 两个界取几何平均即得第二式。取 \(N\ge4p\) 即可。由 (4) 可在 \(\mu_i\) 几乎处处用 \(\theta(x,r)>0\)。

## 二　带体积分数亏损的环带估计

对每个固定 \(q>0\)，有
\[
 R^{-3}\int \theta(x,r)^{-q}\mu_j(B_{4R}(x))\,d\mu_i(x)
            \le C_q(R/r)^3 h(R),\qquad
 \int\theta(x,r)^{-q}\,d\mu_i(x)\le C_q r^{-3}.                        \tag{5}
\]
只考虑 \(0<r\le R\le R_0\)，其中 \(64R_0\) 足够小。按边长 R 网格分 x，每格取同心边长 \(11R\) 的大块 Q。对 \(0<t\le1\) 为二进数，记小格中 \(t/2<\theta(x,r)\le t\) 的部分为 T，置 \(a=\mu_i(T), b=\mu_j(Q)\)。T 可用 \(C(R/r)^3\) 个中心在 T 的 \(r/16\) 小球覆盖。由 (4) 对所有 \(z\in Q\) 有
\[
 a\le C_p t^p (R/r)^3 R^2 P_i(64R,z).
\]
对 \(z\in T\) 还有 \(b\le C R^2 P_j(64R,z)\)，因从小格到大块最远不超过 \(6\sqrt3 R<16R\)。于是
\[
 \begin{aligned}
 ab &\le C_p t^p(R/r)^3 R^{4+2\beta},\\
 D_i(x)b&\le C_p t^pR^{2+2\beta}\quad(x\in T),\\
 D_j(y)a&\le C_p t^p(R/r)^3R^{2+2\beta}\quad(y\in Q).
 \end{aligned}
\]
用分块稿的 \(ab/(a+b)\) 分摊，分母为零则略去。先以 \(\sqrt{ab}\) 控制，再对 T、Q 各用 b、a 控制，得 (5) 第一式，因为亏损 \(t^{-q}\) 与增益 \(t^{p/2}\) 可在 \(p>2q\) 时求和，大块有界重叠。第二式固定 \(R=R_0\)，仅用 a 的上界即可。

## 三　同半径截断的对称消去

按 [1318 面积稿 §五、六](area-1318.md) 写 \(K=\Re\Phi,\ I=\Im\Phi,\ P=e^{ikd\cdot x}\)。
\[
 F_i=\Im(\bar c_i V)=H_i-\sum_{j\ne i}\Im(\bar c_i c_j)K*\mu_j,\qquad
 H_i=\Im\{\bar c_i(P-\mathrm i I*\nu)\}.
\]
固定实单位 e，在二阶系数中只保留 \(|x-y|>2r\) 的普通核导数，记误差
\[
 T_{i,r}(x)=\partial_{ee}H_i(x)-
      \sum_{j\ne i}\Im(\bar c_i c_j)\int_{|x-y|>2r}
                            \partial_{ee}K(x-y)\,d\mu_j(y).
\]
将 \(H_i\) 和同一截断后的每个势在 x 处展开到六阶，按上式组合成多项式 \(P_{i,r}(z)\)，变量 z 是增量。它在零点的二阶 e 导数为 \(T_{i,r}(x)\)。在 \(|z|<r\) 内，多项式与 \(F_i(x+z)\) 的平均绝对误差除以 \(r^2\) 后至多
\[
 C\left[r^5+
    \sum_{j\ne i}\sum_{R=2^m r\le R_0,\ m\ge0}
             (r/R)^5 R^{-3}\mu_j(B_{4R}(x))\right].                  \tag{6}
\]
近区 \(|x-y|\le2r\) 的核绝对值在小球内平均至多 \(C/r\)。其余用七阶导数界 \(C|x-y|^{-8}\)，远于固定尺度的余项计入 \(C r^5\)。

因为 \(F_i(x+z)\) 在球中至少 θ 比例的点为零，\(|T_{i,r}(x)|\) 至多为 (6) 乘 \(C\theta^{-7}\)。具体地，在单位球缩放后，至少 \(\theta/2\) 比例的点上多项式绝对值至多为平均误差的 \(2/\theta\) 倍。以多项式模最大点为极坐标中心，至少一条射线上该集合长度 \(\ge c\theta\)。取七个间距 \(\ge c'\theta\) 的点作六阶 Lagrange 插值，球上最大值至多再乘 \(C\theta^{-6}\)。单位球上二阶导数由有限维范数比较控制，缩回出现的 \(r^{-2}\) 已算在 (6) 中。

以 (5) 取 \(q=7\)，得到
\[
 \sum_i\int|T_{i,r}|\,d\mu_i
    \le C\left[r^2+\sum_{R=2^m r\le R_0,\ m\ge0}
                             (r/R)^2 h(R)\right]\le C'(r^2+h(r)).
\]
最后一步用 \(h(R)\le(R/r)^{2\beta-1}h(r)\)。对每个固定 r，截断是对称的且核有界。积分求和后，核项因两个方向的系数反号而恰好抵消，故
\[
       \sum_i\int T_{i,r}\,d\mu_i=\sum_i\int\partial_{ee}H_i\,d\mu_i
          = k^3\int_{S^2}\big((e\cdot\omega)^2-(e\cdot d)^2\big)
                                               |A_\infty(\omega)|^2\,d\omega .
\]
末式同 [1318 面积稿式 (8)](area-1318.md)，只用光学恒等式。取 \(e=d\) 后由 [1317 支点](support-1317.md) 知右侧严格负，得 (1)。全程未交换未截断二阶核的两重积分。仍未排除低密度质量在各小尺度都足以承受该下界的情形。
