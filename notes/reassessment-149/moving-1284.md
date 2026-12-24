# 第 1284 轮　移动轴上复值平均零图的双侧增长矛盾

[1283 实图的限制](signal-1283.md) · [1281 一图交换估计](oblate-1281.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　场与条件

对任意一个原题单束散射实验，取轴原点 a、单位方向 e。本稿保留平移相位。用
\[
 x=T-z,\quad t=T+z,\qquad
 M(a,e,x,t)=\fint_{\omega\perp e,\ |\omega|=1}
                       U(a+ze+iT\omega)\,d\omega .                   \tag{1}
\]
先取充分大的正实 z 和小 T，所用 U 是真实总场的全纯化。角平均在 \(T=0\) 附近由轴迹给出，见 1283。记 \(V=\sqrt{x+t}\,M\)。以实开盒中的 a 及 e 为参数，e 用局部球面坐标，将轴参数复化到小盒。设有如下的联合全纯资料。

1. 零图 \(t=F(x)\) 在无穷远单值亚纯，
\[
                         F(x)=q x+C+O(1/x) .                        \tag{2}
\]
   在某个实内点 \(0<|e\cdot d|<1\)，q 为大于一的实数。允许 q 在附近取复值，C 和所有低阶系数也允许复值。图及展开关于参数联合解析。
2. 在充分大正 \(x_0\) 附近，图有从 (1) 传来的零芽，且该支沿初线 \(x=x_0\) 接到由实远端取得的散射项次指数界。精确地，缩盒，令 \(s=\operatorname{sign}(e\cdot d)\) 取基点值。需要初线 \(V(x_0,F(y))\) 在 \(y=x_0+\zeta Y,\ Y\ge0\) 上全纯接入，其中 \(\zeta\) 分别来自靠近 \(-is\) 的两个小扇区，一侧实部正，一侧实部负。可以取任意靠近 \(-is\) 的这样的两条射线。初线减去按同支平方根得到的入射项后有界于 \(C_0\exp(C_0\sqrt{1+Y})\)，对小复参数扰动及所选射线周围的闭子扇区一致。两个扇区都从同一个零芽和同一个 q、C 出发。

**定理。** 这些条件不能同时成立。不要求实际壁有旋转对称性，不要求图与共轭行共同为零。这是开族阻碍，单条轴上允许 1281 的例子。

第二项有如下充分来源。在 \(u=-x\) 坐标中，若能把真实初线从固定远处 \(u=U_*\) 沿实区间 \([-x_0,U_*]\) 用 \(t=T_0\) 的同一份解析数据传来，且所取的图上零芽在该支上，则 [1281 (3)](oblate-1281.md) 的证明还适用于
\[
                 |\arg(t-T_0)|\le \pi/2+\epsilon<\pi .
\]
先取 \(U_*\) 大于源点模，再取 \(T_0\) 足够大。扇区中 \(|t|\) 一致大，平方距离的一次式无零点，从顶点到 t 的直段远离所用 u 区间，故两次有序积分仍得 \(O(\exp(C_1\sqrt{1+|t|}))\)。取 \(x_0\) 大，\(F(x_0+\zeta Y)-T_0\) 为大正数与 \(q\zeta Y\) 之和加有界项，留有角度余量。这里核的平方根按路径继续，越过负实轴割线时不重新取主值。全程在缩小的参数盒中有相同估计。此充分来源需要核实接入，不能只由一个局部隐图推得。

## 二　移动圆的三个恒等式

令 w 为 e 的单位切向。方向微分 \(D_{e,w}\) 取球面上以 w 为速度，原点导数为 \(D_{a,w}\)。有
\[
 \begin{split}
 (D_{a,e}+\partial_x-\partial_t)M&=0,\qquad (\Delta_a+k^2)M=0,\\
 (\partial_x+\partial_t)D_{e,w}M
        &=(-x\partial_x+t\partial_t)D_{a,w}M .                       \tag{3}
 \end{split}
\]
前两式直接由平移得。令 \(L=\fint(w\cdot\omega)U\,d\omega\)，移动圆时可取 \(\dot\omega=-(w\cdot\omega)e\)，故
\(D_{e,w}M=zD_{a,w}M-iT\partial_z L\)。
沿圆分部积分，用 \(\omega''=-\omega\)，得
\(\partial_T(T L)=iT D_{a,w}M\)。于固定 z 求 T 导得到第三式。三式沿任何共同解析延拓保持。减去精确入射平均 \(M_{\rm in}\) 后亦保持。

## 三　从两条复射线分别读取反射项

在实参数上写
\[
 \theta=\arcsin(d\cdot e),\qquad n=\nabla_{S^2}\theta,\qquad |n|=1 ,
\]
并在小盒中解析延拓。分别取 \(\sigma=+1,-1\)，令
\[
 \lambda=\tfrac k2(\sigma\cos\theta+i\sin\theta),\qquad
 \mu=\tfrac k2(\sigma\cos\theta-i\sin\theta),\qquad
 P=q\lambda,\quad Q=\mu/q,\quad D=\lambda-\mu/q .
\]
有 \(4PQ=k^2,\ ik\sin\theta=\lambda-\mu,\ D\ne0\)。每次选模一 \(\zeta\) 靠近 \(-is\)，\(\operatorname{sign}\Re\zeta=\sigma\)。在基点有
\[
 h=\tfrac12\Re\{\zeta(q\lambda+\mu)\}>
        \tfrac k2|\Re(\zeta\sqrt q)|,\qquad
 \delta=\tfrac12\Re\{\zeta(q\lambda-\mu)\}>0.                        \tag{4}
\]
确实左边 h 与 \(\delta\) 在极限分别为 \(k(q-1)|d\cdot e|/4\) 和 \(k(q+1)|d\cdot e|/4\)，核的指数趋零。选定两射线后再缩小参数复盒，严格间隙仍保持。此外 \(\Re(\cos\theta\,\zeta)\) 和 \(\Re(\cos\theta\,q\zeta)\) 都保持符号 \(\sigma\)。

以 \(x=x_0+\zeta X,\ X\to+\infty,\ t=qx+O(1)\) 取有界复偏移。断言散射平均 \(M_{\rm sc}=M-M_{\rm in}\) 满足
\[
 M_{\rm sc}=
        x^{-1/2} B_\sigma(q,e)\exp\{ikd\cdot a+P x+Q t+D C\}
                  (1+o(1)) ,                                       \tag{5}
\]
其中 \(B_\sigma\) 是非零全纯因子，与 a 的依赖仅通过 q。估计对轴参数小复邻域和任意固定大小的偏移盘一致，x 也可在该射线点附近作有界复位移。

详列对 1281 的使用。置 \(y=F^{-1}(t)\)，则 \(y=x+O(1)\)。对角零值给 1281 (4) 的延拓，积分只需在包含相应射线的凸角内使用。\(x+F(y)\) 在两个射线参数 \(X,Y\ge0\) 上的模一致至少为 \(c(x_0+X+Y)\)，因为两个大向量方向都接近 \(-is\)，与正实起点之和不相消。同样适用于交换式。对入射项
\[
 I(x,t)=e^{ikd\cdot a}\sqrt{x+t}\ e^{ik\sin\theta(t-x)/2}
                       I_0(k\cos\theta(t+x)/2)
\]
使用 \(I_0(w)=I_0(\sigma w)\)。大参数时 \(\sigma w\) 落在固定闭真右扇区，由两实部的符号即知。正负两次都给非零首因子乘 \(\exp(ikd\cdot a+\mu x+\lambda t)\)，首因子只依 e 和固定的根号选支。系数差及交换项按 1281 (7) 估计，那里振幅幂取零。常系数核的模由 \(I_0(k\zeta\sqrt{qrs})\) 的实角积分控制为
\(\exp(k|\Re(\zeta\sqrt q)|(r+s)/2)\)，其中 r、s 为非负实积分变量。于是用 (4) 代替 1281 (6)，该稿 (8)–(10) 的每一项仍成立，给出
\[
         V(x,t)-I(x,t)=-I(y,F(x))+O(X^{-2} e^{2h X}).
\]
若 x 也有有界复位移，可取邻近的射线方向 \((x-x_0)/|x-x_0|\) 及长度 \(|x-x_0|\)，估计一致。不同射线的公式在重合处相同，由同一初线在凸小扇区上的 (4) 积分解可知。代入
\(y=(t-C)/q+O(x^{-1})\) 后除以 \(\sqrt{x+t}\) 即得 (5)。因偏移有界，主项模与 \(X^{-1/2}e^{2hX}\) 可比。只用散射平均使两个同阶大项的相消不会损伤 (5)。

## 四　比较三个恒等式的主阶

以下在固定 \(x,t\) 求轴参数导数，求完再代 \(t=qx\)。为避免将点态渐近式直接微分，定义
\[
 R(a,e,x,\xi)=
 x^{1/2}M_{\rm sc}(a,e,x,qx+\xi)\,
 \exp\{-ikd\cdot a-Px-Q(qx+\xi)-DC\}.
\]
由 (5) 它在参数盒及 x、\(\xi\) 的固定偏移盘上局部一致趋于 \(B_\sigma(q,e)\)。用小复圆作 Cauchy 估计，前两阶导数也局部一致收敛到对应导数。换回固定 \(x,t\) 求任一参数导时，须在固定 \(\xi\) 的导数上加 \(-x(\partial q)\partial_\xi\)。因此一阶导的误差是 \(o(|x|)\)，与 x、t 再作一次混合导时仍是 \(o(|x|)\)。已知某方向 \(\partial q=0\) 在开集成立后，沿该方向对误差求导不再损失这个因子。

先对所有邻近参数使用 (3) 的首式。除以非零 \(x M_{\rm sc}\) 取极限，即得 \(D\,D_{a,e}q=0\)，因
\(\partial_a(Px+Qt)|_{t=qx}=xD\,\partial_a q\)。
用 (3) 的第三式，除以 \(x^2 M_{\rm sc}\) 取极限。左侧只有一阶增长，右侧给
\[
                    0=(-P+qQ) D\,D_{a,w} q .
\]
由于 \(P-qQ=qD\ne0\)，有 \(\nabla_a q=0\) 在整小盒成立。这里并未假设 q 在邻近实轴上取实值。

置
\[
       K=ikd+D\nabla_a C,\qquad \beta=\nabla_{S^2}q/q .
\]
由 (5) 及已得结论，平移导数与场之比趋于 K。因为
\(\nabla_{S^2}\lambda=i\sigma\lambda n,\ 
\nabla_{S^2}\mu=-i\sigma\mu n\)，固定 \(x,t\) 求球面导数再代 \(t=qx\) 得
\[
  \nabla_{S^2}(Px+Qt)=x(P-qQ)(\beta+i\sigma n).
\]
现在将 (3) 的首式除以场，第三式除以 x 乘场，分别取极限，得到
\[
          e\cdot K=Q-P,\qquad
          \pi_{e^\perp}K=-(P+Q)(\beta+i\sigma n).                    \tag{6}
\]
第三式中左侧的因子是 \((P+Q)(P-qQ)\)，右侧因子是 \(-P+qQ\)。由 (6) 可知 K 与 a 无关。因此 \(\Delta_a M_{\rm sc}/M_{\rm sc}\to K\cdot K\)，余项控制仍用同一参数盒，点积不共轭。由 Helmholtz 方程
\[
          K\cdot K=-k^2,\qquad
           \beta\cdot\beta+2i\sigma\,\beta\cdot n=0.                 \tag{7}
\]
后一式用 \(4PQ=k^2,\ P+Q\ne0,\ n\cdot n=1\)。

## 五　同一张图不能给两个横向导数

在基点对两种符号使用 (7)。q 为同一个函数，故 \(\beta\cdot n=\beta\cdot\beta=0\)。切空间为二维，n 为实单位向量，其复正交补在切面内只剩一条由实单位向量张成的复线，故 \(\beta=0\)。代入 (6) 并注意 \(ik\cos\theta=i\sigma(\lambda+\mu)\)，得到
\[
        D_{a,n} C=-i\sigma(q+1)
                    \frac{q\lambda+\mu}{q\lambda-\mu}.              \tag{8}
\]
在基点 q 为大于一的实数，两种符号的右侧互为共轭，且不相等，因为比值的实部为
\((q^2-1)/|q e^{2i\theta}-1|^2>0\)。左侧相同，矛盾。证毕。

**限度。** 严格的角度裕量、两侧初线和无穷远展开是实际假设。不能由某条轴存在这样的图推出邻轴也有，更不能把所有来自同测的局部复图自动延至无穷远。此定理对单个场就成立，尚未利用第二件的完整零边界。
