# 第 1438 轮　球壳起点的全部有限斜束，含上下同投影及反足

[基壳与球谐约定](sphere-1417.md) · [非线性稿](rigid-1417.md) · [旧高方位估计](rrigid-1417.md) · [本轮区间程序](../../experiments/certify_shell_pairing.py) · [后续非线性结论](branch-1438.md)

## 一　要排除的整个方向表

沿用第 1417 轮的实际球壳 \(0<a<b=a+2\pi,\ \tau=a/b\)。记 \(h_n=j_n+i y_n,\ D_n=h_n(b)/h_n(a),\ P(z)=(5z^3-3z)/2,\ c=\tau/D_3\)。\(D_3\) 实负，基准真实同测入射 \(p_0\) 的两壁径导是
\[
              q_a=1+iP,\qquad q_b=\tau(1+icP).
\]
下标零指该稿的光滑底谱。方向高度记为 t，横向半径 \(\rho=\sqrt{1-t^2}\)，方位为 \(\phi\)。方向 \(\rho>0\) 称斜向，含赤道。给定任意有限个不同斜向 \(d_j\)，令 \(V_j\) 是对应单位平面波入射时内球真实总场在 b 球的限制。

**定理。** 若对实形变 f、g（平方可积即可）有
\[
                q_b g-D(q_a f)+\sum_j Z_j V_j
                 +\text{任意轴对称项}=0,                           \tag{1}
\]
D 按球谐阶数乘 \(D_n\)，则每个复振幅 \(Z_j=0\)。证明只用充分大的方位阶。允许同水平投影、横向相反、反足和任意联合配对。旧稿只用首行的首项，尚未处理这些抵消。轴对称项本身无排除结论。下节至第六节为证明。

## 二　单个高方位块的解析函数

反设有非零振幅，取其中最大横向半径 \(\rho>0\)。以下 m 趋于正无穷，分别在实 \(\chi_m=\cos(m\phi),\sin(m\phi)\) 块计算。令 \(x\) 表示 b 球方向的第三坐标，稍后将其复化为 z，切勿与方向高度 t 混同。实正交归一球谐的首层为
\[
 Y_m^m=C_m(1-x^2)^{m/2}\chi_m,\quad
 w_m=1,\quad w_n=2\alpha_n w_{n-1},\quad
 \alpha_n^2=(n^2-m^2)/(4n^2-1).
\]
归一取球面概率测度。对 \(l\ge0\) 定义首一多项式
\[
 p_l(x)=\frac{w_{m+l}Y_{m+l}^m}{2^lY_m^m},\quad
 p_0(x)=1,\qquad
 x p_l=p_{l+1}+\alpha_{m+l}^2p_{l-1},\qquad p_{-1}=0.              \tag{2}
\]
这里只在有自变量时用 \(p_l(x)\) 表示多项式。比例按多项式理解。正交性给零点全在 \([-1,1]\)。

写 \(A_m=C_m\rho^m b^m/(2m+1)!!\)。按[旧稿第二节 (B)](rrigid-1417.md)，(1) 逐块给
\[
         |f_{m+l,m}|/w_{m+l}\le C A_m\tau^{-m-1} .                 \tag{3}
\]
该估计先用 n 从 \(m+3\) 起的行，不需要方向表的无配对条件。具体而言，乘 \(1-icP\) 取虚部后，重标矩阵 X 的次对角为 \(1/2\)，超对角为 \(2\alpha_{n+1}^2\)，\(J=P(X)\)。以[区间稿第三、四节](interval-1417.md)的主项除行，形变部分距恒等的行和小于 \(1/2\)。入射每一阶重标后不超过 \(C A_m(3b/2)^l/l!\)，再除 \(\tau^l\) 仍有统一界。每个固定 m 的 \(w_n\) 有正下界，故二范数未知量也可用此有界序列估计。下文所有常数可依赖给定表。

对块内的场除去 \(A_mY_m^m\)，用 (2) 转为 z 的函数。令 Y 为 \(D_R f\) 如此所得的实系数函数，\(D_R=\Re D\)。其 \(p_l\) 系数绝对值不超过 \(C(2\tau)^l\)，所以在 \(|z|\le2\) 全部一致收敛且在稍小盘保有所有固定阶导数界。因 \(|p_l(z)|\le(1+|z|)^l,\ 6\tau<1\)。对 \(\Im D\) 作用于 f 或 \(P f\) 得到的相同归一函数，任意 m 负幂都可作为上界。这由球 Bessel 级数给 \(\Im D_n/\tau^{n+1}=O_L(n^{-L})\) 及 J 的有限带宽成立。故定义
\[
             X_m=D_R x D_R^{-1}
\]
为在 (2) 中只将升、降系数分别乘 \(\Re D_{n+1}/\Re D_n,\Re D_{n-1}/\Re D_n\) 的操作。仅在这些高阶列上用，不调用无界逆作用于一般函数。若入射列之和归一后为 \(A+iB\)，实虚分别按实轴取后解析延拓，(1) 给
\[
        \big(P(X_m)-cP(z)\big)Y=B-cP(z)A+O_L(m^{-L}).              \tag{4}
\]
实轴上先由球谐系数相等得到，再用解析性延拓。

## 三　射向配对后的入射

最大横向半径上的高度是 \(\pm t\)，取 \(t=\sqrt{1-\rho^2}\ge0,\ h=bt\)。赤道全归正组。置
\[
 C_\pm(m)=i^m\!\!\sum_{\rho_j=\rho,\ t_j=\pm t} Z_j\chi_m(\phi_j),
       \qquad S=C_++C_-,\quad T=C_+-C_- .
\]
赤道时定义 \(C_-=0\)。有
\[
 \begin{split}
  A+iB&=W_m(z)\big(C_+e^{ihz}+C_-e^{-ihz}\big)+O_L(m^{-L}),\\
  W_m(z)&=\sum_{j\ge0}\frac{v(z)^j}{j!(m+1)\cdots(m+j)},\qquad
                  v(z)=b^2(1-t^2)(z^2-1)/4 .                       \tag{5}
 \end{split}
\]
事实上未散射的方位系数为 \(2i^m\chi_m(\phi_j)e^{ib t_j x}J_m(b\rho_j\sqrt{1-x^2})\)，且 \(C_m^2=2(2m+1)!!/(2^m m!)\)。故由幂级数直接给 (5)。较小水平半径项含固定小于一的比的 m 次方。内球的散射修正在球谐 n 阶以 \(-D_nj_n(a)\) 代替 \(j_n(b)\)，相对后者为 \(O(\tau^{2n+1})\)，由上述阶乘估计及 (2) 一致可忽略。余项在固定复盘上估计，允许在稍小盘取导。

## 四　物理变量上保留第二修正

令 \(\varepsilon=1/m,\ \partial=d/dz,\ \sigma=(\tau^{-1}-\tau)/2,\ \delta=(b^2-a^2)/4\)。对 Y 及有限次 \(X_m\) 作用后的列，一致有
\[
 X_m=\tau z+\varepsilon\sigma\partial+
       \varepsilon^2\left[-\tfrac32\sigma(z\partial^2+\partial)
                                    -\tau\delta z\right]+O(\varepsilon^3).
                                                                    \tag{6}
\]
这是在 \(|z|\le 3/2\) 及其内任意固定阶导数意义的估计。以下给出误差细节。

归一 \(R_n(x)=ih_n(x)x^{n+1}/(2n-1)!!\)，[第 1417 轮 (6)](sphere-1417.md)的递推和非零极限给
\[
 R_{n+1}(x)/R_n(x)=1-x^2/(4n^2)+O(n^{-3}).
\]
所以 \(n=m+l\) 上 \(\Re D_{n+1}/\Re D_n=\tau(1-\delta\varepsilon^2)+O((1+l)\varepsilon^3)\)，用到了归一虚部的超代数小量。反向相邻比为 \(\tau^{-1}+O(m^{-2})\)。式 (2) 的降阶系数为
\[
       \alpha_{m+l}^2=\frac{l}{2m}-\frac{3l^2}{4m^2}
                                      +O((1+l)^3m^{-3}).
\]
对 \(p_l\) 有 \(\partial p_l=l p_{l-1}+O(\varepsilon^2 (1+l)^C 3^l)\)，以及
\((z\partial^2+\partial)p_l=l^2p_{l-1}+O(\varepsilon(1+l)^C3^l)\)。
第一式中一次误差消去，因为
\[
 p_l=z^l-\varepsilon\,l(l-1)z^{l-2}/4+
                       O(\varepsilon^2(1+l)^C3^l) .
\]
此展开由 (2) 递推或三对角行列式得出，低次时系数为零的项删去。为详证一致误差，可先限 \(l\le m^{1/4}\)。p 的行列式展开中取 j 条不相邻边的项等于符号乘降阶系数积再乘 \(z^{l-2j}\)，系数绝对值和受 \((C l^2/m)^j/j!\) 控制。一次项直接对降阶系数求和。较大 l 用零点界 \(|p_l|\le 3^l\) 于 \(|z|\le2\) 再增大多项式幂次。固定阶导数用内盘估计。于是降阶操作为 \(\varepsilon\partial/2-3\varepsilon^2(z\partial^2+\partial)/4+O(\varepsilon^3)\)。代前述相邻比，升阶项用 z 减降阶项，得到 (6)。因 \(6\tau<1\)，所有误差可按第二节系数界求和。每次 \(X_m\) 仍保持系数界（常数可扩大），故多项式复合时逐次用 (6) 对实际中间列展开即可，不需对任意解析余项施用带逆的算子。

记 \(y=Y/W_m\)。在固定盘上 \(W_m=1+\varepsilon v+O(\varepsilon^2)\)，故对 (6) 的微分算子共轭后，只需在第二修正里再加 \(\sigma v'\)。写
\[
 \begin{split}
 X&=\tau z+\varepsilon\sigma\partial+
  \varepsilon^2\left[-\tfrac32\sigma(z\partial^2+\partial)+\ell z\right],\\
 \ell&=-\tau\delta+\sigma b^2(1-t^2)/2,\qquad
 P(X)=P(\tau z)+\varepsilon P_1+\varepsilon^2P_2+O(\varepsilon^3),\\
 P_1&=\sigma P'(\tau z)\partial+\tfrac12\sigma\tau P''(\tau z),\\
 L(z)&=P(\tau z)-cP(z),\qquad
 A_0+iB_0=C_+e^{ihz}+C_-e^{-ihz},\qquad G=B_0-cP(z)A_0 .
 \end{split}                                                       \tag{7}
\]
\(P_2\) 按带顺序的三次复合取系数，至多二阶微分。实虚部按实轴取。于是
\[
                 Ly+\varepsilon P_1 y+\varepsilon^2P_2 y
                               =G+O(\varepsilon^3) .               \tag{8}
\]
误差在包含闭单位盘的稍大盘解析一致有界至所写量级。

## 五　三根上连续检验三项

L 的三根为 \(0,\pm r\)，其中 \(r=\sqrt{3(\tau-c)/(5(\tau^3-c))}\in(.77,.79)\)。它们均简单。式 (8) 给每一根上的 \(G=o(1)\)。但对每个块而言，G 关于 m 是有限个常系数转动指数之和，任何这样的和若趋零必逐项合并后恒为零。乘单个频率的共轭后求 Cesàro 均值即可。因此 G 在三根全为零，**对于每个正 m 的给定指数和**都成立。这里始终只取最大横向半径的一组方向。

置 \(y_0=G/L\)。取包住三根且避开它们的圆，在圆周除以 L 再用最大模原理，给稍小盘上的 \(y-y_0=O(\varepsilon)\)，导数也可在内盘估计。代回 (8) 得根上 \(P_1y_0=o(1)\)，同样用有限频率得恒为零。置 \(y_1=-P_1y_0/L\)，再用相同估计知 \(y-y_0-\varepsilon y_1=O(\varepsilon^2)\)，得根上
\[
                         P_1y_1+P_2y_0=0 .                         \tag{9}
\]
各次只需有限次缩盘，均留住闭单位盘。这三次提取不可用单个 m 的近似相容代替。

现在固定任一 m 及所选实块。由
\(A_0+iB_0=S\cos(hz)+i T\sin(hz)\)，零根首项给 \(\Im S=0\)。在奇偶分解中，L、\(P_1,P_2\) 都交换奇偶，故三项检验可分别施加于 S、T 的实部和虚部所给的两份数据。若 \(h>0\)，虚部所给 \(G=cP(z)\Im T\sin(hz)\)，于是
\[
            (P_1y_0)(0)=\sigma P'(0)cP'(0)\Im T\, h/L'(0).
\]
所以 \(\Im T=0\)。若 \(h=0\) 则 \(T=S\) 已为实数，正根首项直接给 \(S=0\)。

对 \(h>0\) 的实 S、T，首项必要条件为
\[
                  T\sin(hr)=P(\tau r)S\cos(hr).
\]
因 \(P(\tau r)\ne0\)，相容的 \((A_0,B_0)\) 只能是以下一对的实倍数
\[
 A_*=\frac{\sin(hr)}h\cos(hz),\qquad
 B_*=P(\tau r)\cos(hr)\frac{\sin(hz)}h .
\]
定义 \(y_{0*}=(B_*-cP A_*)/L\)，
\(y_{1*}=-(P_1y_{0*}-(P_1y_{0*})(r))/L\)，后一式在 r 附近取可去值。若非零倍数相容，必有
\[
             (P_1 y_{0*})(r)=0,\qquad
             (P_1y_{1*}+P_2y_{0*})(r)=0 .                           \tag{10}
\]
第六节用区间算术，[另一份解析推导](algebra-1438.md)用有理界，分别严格验证在 \(0\le t\le1\) 不可能同时成立。故两组的 S、T 都为零。

这样每个实正弦、余弦块的 \(C_\pm(m)\) 都消失。合并两块，分别对每一高度得
\(\sum_{\phi_j}Z_j e^{im\phi_j}=0\) 对所有正整数 m。在每一固定高度和最大横向半径组内，经度模 \(2\pi\) 两两不同，Vandermonde 可逆，与最大半径选取矛盾。

## 六　真实区间验证

[代码](../../experiments/certify_shell_pairing.py)的半径盒为中心 .70480470525923024、半宽 \(10^{-16}\)，含[第 1417 轮实际认证的根](../../experiments/devcloud/sphere-1417/20261222T055312Z-a8e7599a.txt)。用 \(c=\tau^{-3}/\Re(R_3(b)/R_3(a))\) 包住该根的 c。全部计算为 160 位 Arb 向外球运算。按 \(z-r\) 存五个 Taylor 系数。为计算 (10)，只需 \(y_{0*}\) 到三阶、\(y_{1*}\) 到一阶，故 G 只需到四阶。除以 L 时丢常数项的操作恰是先减去 r 处值，依次按一次至四次项解出四个系数。所需的 \(P_1y_{0*}\) 至二阶、\(P_2y_{0*}\) 至零阶都不受更高截断影响。\(P_j\) 直接按 (7) 中 X 的三次非交换复合，保留参数至二次。含零的 h 区间用
\(\left|\sin(hr)/h-r\right|\le h^2r^3/6\)。

[成功回执](../../experiments/devcloud/pairing-1438/20261222T152444Z-cbaa0a98.txt)给 51 个二分子区间在第一项即排除，35 个以第二项排除，最大深度 11。二进制端点都精确，覆盖整个闭区间。两项绝对值的最大值大于 .00024。此数针对所写归一的两项，不能作为形状逆范数的下界。[初版](../../experiments/devcloud/pairing-1438/original/certify_shell_pairing.py)在 P 的一次项漏乘 z，最低阶断言即[失败](../../experiments/devcloud/pairing-1438/20261222T152346Z-451a53a5.failure)，已修正。复算在仓库根目录执行 `python3 experiments/run_remote.py --detach python experiments/certify_shell_pairing.py`。

结论不用于方向表随 m 改动、无限逼近最大半径的测度或任意非轴对称连续密度。指定的一列斜束可取任意逼近极点的固定位置，但未给出方向碰撞时一致的下界。
