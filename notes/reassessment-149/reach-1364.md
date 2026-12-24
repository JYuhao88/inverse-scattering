# 第 1364 轮　任意同测件只能沿前向细区伸远

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [642 单件形状常数](scale-642.md) · [1363 角窗](window-1363.md) · [本轮径向导数](rays-1364.md)

## 一　不假定对手的任何均匀几何参数

取任一合法参考件 I，将中心移至零，\(\bar I\subset B_a\)，入射常相位除尽。散射波 V 满足
\[
                      M_a=\int_{\partial B_a}|V|^2\le M a^2 .
\]
M 为任意给定常数。若 O 是任一合法同测件，令 G 为无界公共外域，\(H=\mathbb R^3\setminus G\)，包括全部隐藏口袋。则对 **每一个** \(x\in H,\ r=|x|>0,\ n=x/r\)，有
\[
 \boxed{\displaystyle
  r\le C_M a(1+ka),\qquad
  r^3(1-d\cdot n)\le C_M a^3(1+ka) .}                               \tag{1}
\]
常数只依赖 M。不要求 O 有给定的净空、拓扑型、内滚球半径、图范数或直径，也不要求与 I 嵌套。可将 H 换成所有同测候选及其各自填充体的并集。

例如在后半空间或与 d 夹角有正下界的区域，半径至多为
\(C a(1+ka)^{1/3}\)。沿前向伸出时，距轴的垂距 \(\rho\) 还满足
\[
            \rho^2 r\le 2C_M a^3(1+ka).
\]
故全部 H 都在半径 \(C'_M a(1+ka)^{1/3}\) 的轴管内。这是支撑范围的约束，薄到任意程度的突起也要满足。它与 [648 的加权体积](tail-648.md) 及 [785 的平面面积](sections-785.md) 可同时使用。

对固定光滑参考形状，按 [642 §二、三](scale-642.md) 的物理球面估计，可用只依赖该形状的常数乘直径作 a，取绝对常数 M，同时用于所有波数和方向。该推论沿用 642 的实轴截断预解式估计。以下 (1) 的证明只用一张真实球面的给定 M，与该外部结果无关。

## 二　球面上的三条点态界

缩放至 \(a=1\)，波数仍记 k，置 \(K=1+k,\ C(r,n)=r e^{-ikr}V(rn)\)。下文隐常数只依赖 M。在 \(r\ge4\) 有
\[
         |C|\lesssim K,\qquad
         |\nabla_S C|\lesssim K^2,\qquad
         |C_r|\lesssim K^2/r^2 .                                    \tag{2}
\]
第三项中的 \(r^{-2}\) 重要。仅估 \(\nabla V\) 会丢掉它。

记 \(\mathcal R^p\) 为 p 次绕固定轴的旋转微分的任一有序积，记号同[实射线稿](rays-1364.md)。对 \(0\le p\le3\)，有
\[
         \int_{\partial B_2}|\mathcal R^p V|^2\lesssim K^{2p}.
\]
确实 \(r^2\int_{S^2}|V(rn)|^2\,dn\) 随 r 非增，由[倒半径稿第三节](product-1364.md)的 G 正系数公式即可。在 \(1<r<2\) 上因而有体积二范数界。用三个依次缩进的环带，最后仍包含 \(3/2<r<7/4\)。从解 W 到 \(\mathcal R_i W\) 用
\(\int|\nabla(\chi W)|^2=\int(k^2\chi^2+|\nabla\chi|^2)|W|^2\)，取实截断 \(\chi\)，且 \(|\mathcal R_i W|\le2|\nabla W|\)。各 \(\mathcal R^p V\) 仍解方程且出射，故由环带界及各自的球面单调性得上述断言。

于是 \(\|\mathcal R^p C\|_{L^2(S^2)}\lesssim K^p\)。再对 \(\mathcal R^p V\) 用[实射线稿 (2)–(3)](rays-1364.md)，该处源半径参数取 2、角域为整球，得到
\[
     \|\mathcal R^p C_r\|_{L^2(S^2)}
                 \lesssim r^{-2}K^{p+1}\quad(0\le p\le2).
\]
这里用了 \(\int F_2[A_W]=\int_{\partial B_2}|W|^2\)。最后对球面函数 g 用
\[
  \|g\|_\infty\lesssim K\|g\|_2+K^{-1}\|\Delta_S g\|_2 .
\]
把球谐分在 \(\ell\le K\) 和 \(\ell>K\)，逐点基平方和为 \((2\ell+1)/(4\pi)\)，高段再插入 \((\ell(\ell+1))^{-1}\) 后用 Cauchy 即得。以 \(\Delta_S=\sum_i\mathcal R_i^2\)，分别取 \(g=C,\mathcal R_i C,C_r\) 得 (2)。

## 三　假如超出，径向投影便不能折返

只需考察 \(\partial G\) 上 \(r>4\) 的点。它必在 O 的光滑壁上，且在该壁的相对邻域内都属 \(\partial G\)。事实上可取不遇 I 的局部图盒，其中 O 外侧连通且遇到 G。由 Rellich 及唯一延拓，在整个公开片上
\[
       F(r,n)=C(r,n)+r e^{-ikr\delta(n)}=0,\qquad \delta=1-n\cdot d .
\]
特别是 \(r\le C_0 K\)，固定 \(C_0\ge4\)。对 H 中一点取同方向最远点即可把半径界转给整个 H。当 \(k\le1\) 时 (1) 已证。以下 \(k>1\)。

置 \(B=r^3\delta/K\)。在 \(B\ge B_0\) 处，取只依赖 M 的 \(B_0\) 足够大。由 (2)
\[
 |F_r|\ge kr\delta-|C_r|\ge\tfrac12 kr\delta>0,\qquad
 |\nabla_S F|\lesssim K^2+kr^2\sqrt\delta .
\]
第一式用 \(K/k\le2\)。若壁的切平面含径向向量，则对零迹求导将使 \(F_r=0\)，故壁可写成局部光滑径向图 \(r=b(n)\)。对图上等式求导可得
\[
 |\nabla_S(1/b)|\lesssim
     \frac{K}{b^3\delta}+\frac1{b\sqrt\delta}
   \le \frac1B+\frac{\sqrt{C_0}}{\sqrt B}.                            \tag{3}
\]
末步用 \(b^2\delta=BK/b\ge B/C_0\)。所以给定多小的 \(\epsilon>0\)，只要 \(B_0\) 足够大，所有这些公开图都有 \(|\nabla_S(1/b)|\le\epsilon\)。

## 四　强迫出现一整块公开图

若 (1) 第二式无统一常数，有一列参考件、频率、方向及候选，服从相同 M，且有 \(r_0 n_0\in\partial G\)，\(B(r_0,n_0)\to\infty\)。这是因为 H 中每条射线的末点属于 \(\partial G\)，向外只会增加 B。于是
\(r_0\to\infty,\ r_0\sqrt{\delta(n_0)}\to\infty\)。

固定任意大常数 L。在半径 \(L/r_0\) 的球面闭盘 E 上，\(\sqrt\delta=|n-d|/\sqrt2\) 是 Lipschitz 函数，因此 \(\delta/\delta(n_0)\to1\) 一致。只要在 E 上且 \(r_0/2\le r\le 2r_0\)，B 的最小值也趋无穷。沿盘心出发的每一条最短测地线，从初值 \(r_0\) 连续提升到零壁上，在该带中由 (3)
\[
              |1/b-1/r_0|\le o(1)\,L/r_0 .
\]
这使半径无法先离开该带。若提升在终点前停止，则上式的导数界给半径的唯一极限。极限点仍在闭集 \(\partial G\)，位于带的内部，且在其附近径向投影仍为局部微分同胚，可继续提升。提升唯一，随终点光滑变化。具体地，对每条已提升的紧弧用有限个相接的局部逆覆盖，邻近终点所对应的径向测地线可依次沿同样的图提升。盘心附近直接用起始图。这就从同一片真实壁取得了 E 上的一张图，不需要换到各方向的最外层。

此图满足[1363 角窗条件 (2)](window-1363.md)。事实上取该稿的 \(a=1\)，在图上
\[
          |\nabla_S\Theta(b)|=b v(b)|\nabla_S(1/b)|=o(1)
\]
因为 \(b v(b)\) 在 \(b\ge4\) 上有界。小球面盘测地凸，故两点不等式也成立。现在 \(|V|=1\)，由该稿 (3)
\[
              M\ge \tfrac12\int_E b^2\,dn
                \ge \frac{r_0^2}{8}\,2\pi(1-\cos(L/r_0)).
\]
令列趋于极限，得 \(M\ge\pi L^2/8\)，违反 L 任意大。还原 a 即证。

**限度。** 对固定 k 给出整个外包范围，对高频控制偏离前向的尺度。允许候选就在该范围之内，尤其仍允许全壁十分接近。即使在前向轴上，该证法的线性半径界也没有统一改成次线性。
