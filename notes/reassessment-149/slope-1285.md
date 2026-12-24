# 第 1285 轮　复斜率模大于一的排除，只用零图上的入射值

[1284 移动圆](moving-1284.md) · [1281 实象限卷积](oblate-1281.md) · [1283 实图障碍](signal-1283.md)

## 一　精确前提

沿用 1284 (1)–(3)，参数包括轴原点 a 和方向 e，且 \(e\ne\pm d\)。取开盒中一个实基点，F 关于轴参数联合解析，在无穷远为
\(F(x)=q x+C+O(1/x)\) 的单值亚纯芽。本稿只要求基点
\[
                                |q|>1 .
\]
允许负实或非实 q。记 \(\kappa=k/2,\ \theta=\arcsin(e\cdot d)\)，每个符号 \(\sigma=\pm1\) 使用
\[
           \lambda=\kappa(\sigma\cos\theta+i\sin\theta),\quad
           \mu=\kappa(\sigma\cos\theta-i\sin\theta).
\]
对每个符号各选择一个非零复数 \(\zeta\)，满足
\[
 \begin{split}
 \sigma\Re(\zeta(1+q))&>0,\\
 h=\Re(\zeta(q\lambda+\mu))/2&>\gamma=\kappa|\Re(\zeta\sqrt q)|,
       \qquad \delta=\Re(\zeta(q\lambda-\mu))/2>0 .                   \tag{1}
 \end{split}
\]
第二节证明总有这种方向。

假设**两次都可接入**。具体地，对每一次选取固定充分大的 R，置 \(x_b=\zeta R\)。要求在 \(x_b\) 附近有 (1) 式平均场（指 1284）的实际解析延拓，且在 \(t=F(x)\) 有零芽。初线 \(x=x_b,\ t=F(x_b+\zeta' Y)\)，\(Y\ge0\)，沿 \(\zeta'\) 在 \(\zeta\) 的一个小邻域可从该芽附近沿线继续。减去入射项后，乘 \(\sqrt{x_b+t}\) 的散射平均满足
\[
                     |V_{\rm sc}|\le C_0\exp(C_0\sqrt{1+Y}).         \tag{2}
\]
路径、初线及其估计对小复轴参数扰动要联合全纯且界一致。两次所用场的支允许不同，但必须是同一张 F 的同一组参数函数 q 和 C。这里 C 指展开的常数项。

**结论。** 这样的开族不存在。这里的可接入性是实质条件，方向选择总是可能并不代表实际延拓存在。与 1284 相比，初线在复起点，须另作检验。若起点可由实远端线按不遇核零点和方程极点的有限路径带入，且与零芽相合，1284 的矩形积分给出 (2)。不能只凭斜率指定延拓路径。

## 二　方向选择

本节只在基点算，写
\[
    \sqrt q=p e^{i\phi},\quad p>1,\quad |\phi|\le\pi/2,\qquad
                      l=\sin\theta,\quad c=\cos\theta>0 .
\]
若 \(|l|<|\sin\phi|\)，取 \(\zeta=\tau i/\sqrt q,\ \tau=\pm1\)，选 \(\sigma=-\tau\operatorname{sign}(\sin\phi)\)。这给所需的两个符号，且
\[
 \sigma\Re(\zeta(1+q))=(p-p^{-1})|\sin\phi|,\quad \gamma=0,\qquad
 \frac{2h}{\kappa(p-p^{-1})}
 =\frac{2\delta}{\kappa(p+p^{-1})}
 =c|\sin\phi|-\tau l\cos\phi>0.
\]
包括负实 q。

若 \(|l|\ge|\sin\phi|\) 且 \(l\ne0\)，先令 \(\zeta=-i\operatorname{sign}(l)/(q+1)\)。此时 \(\Re(\zeta(1+q))=0\)，另外
\[
 h=\frac{\kappa |l|(p^4-1)}{2|q+1|^2},\qquad
 \gamma=\frac{\kappa p(p^2-1)|\sin\phi|}{|q+1|^2},\qquad
 \frac{2\delta}{\kappa}\ge |l|-c\left|\Im\frac{q-1}{q+1}\right| .
\]
由 \(p^2+1>2p\) 得 \(h>\gamma\)。若 \(\sin\phi=0\) 则 \(\delta>0\) 直接成立，否则
\[
       \left|\Im\frac{q-1}{q+1}\right|
           =\frac{4p^2|\sin\phi\cos\phi|}
                        {(p^2-1)^2+4p^2\cos^2\phi}
                  <|\tan\phi|\le |l|/c .
\]
故可向两侧稍偏各满足一个符号。最后 \(l=\sin\phi=0\) 时取 \(\zeta=\sigma\)，直接满足 (1)。每个选择均有严格余量。

## 三　不交换整个入射项

固定一个符号及方向。以下 \(x=x_b+\zeta' X,\ y=x_b+\zeta' Y\)，先用 \(0\le X\le Y\) 实，\(\zeta'\) 在所取小邻域。轴参数邻域亦先缩小，(1) 中的指数界按实际复参数取实部，第一条相应使用 \(\sigma\Re(\cos\theta\,\zeta'(1+q))>0\)。

因 \(|q|>1\)，在此三角域
\[
 |x+F(y)|\ge c_1(R+X+Y).
\]
确实主项为 \(\zeta((R+X)+q(R+Y))\)，用反三角不等式，再吸收小扰动。此下界不一定适用于 \(y+F(x)\)。记
\[
 P(X,Y)=V(x,F(y)),\qquad J(X,Y)=I(x,F(y)),
 \qquad A(X,Y)=(\zeta')^2 F'(y)b(x+F(y))
\]
其中 b、I 分别为 1281 (2)、1284 §三 所用函数。P 在三角域上由 1281 (4) 的积分方程从已知初线、对角零迹恢复。其直段迭代始终留在有序三角域上，对任一紧三角域上稍小的复邻域仍成立。确实后继外变量按 \([0,1]\) 的比例递减，内变量为前两变量的凸组合，初始小扰动不会因反复取凸组合放大。故在到达的紧段上给出沿原芽延拓的解析解。不同邻近方向的解在公共芽相合。根号 \(\sqrt{x+F(y)}\) 沿该域选定。

困难是交换的 \(J(Y,X)\) 可能有大的错误指数，或根遇零点。为此只保留对角入射值，置
\[
    L(X,Y)=J(X,X)e^{\mu(y-x)}
         =B(x)e^{\lambda F(x)+\mu y},
    \qquad B(x)=I(x,F(x)) e^{-\lambda F(x)-\mu x}.                    \tag{3}
\]
由 (1) 第一条，在对角上完整 Bessel 自变量按 \(\sigma\) 变号后进入右半平面闭真扇区。用 1280 §六 的渐近式和复根的相合性，
\[
 B(x)=e^{ikd\cdot a}(B_0(e)+o(1)),\qquad
       |B'(x)|\le C_2/(R+X),\qquad B_0(e)\ne0 .
\]
导数估计由固定更宽扇区内半径为小常数乘 \(|x|\) 的圆上用 Cauchy 界。符号和选支固定，\(B_0\) 只依赖 e 和 k。可选大 R 使整个对角所需的闭扇区界成立。

在上三角域设 \(E=P-J+L\)，对角上恒零。两行 P 和 J 满足同一方程，故
\[
 E_{XY}=A E+H,\qquad
 H=(\zeta')^2 e^{\lambda F(x)+\mu y}
 \left[\mu B'(x)+\left(\tfrac{k^2}{4}F'(x)
                         -F'(y)b(x+F(y))\right) B(x)\right] .       \tag{4}
\]
此处用 \(\lambda\mu=k^2/4\)。令 \(s=X+Y\)，
\[
 |A-(\zeta')^2 q k^2/4|\le C_3(1+Y)^{-2},\qquad
 |H|\le C_3(1+s)^{-1} e^{hs}.
\]
后一式由 \( (1+X)^{-1}e^{hs-\delta(Y-X)}\) 控制，并吸收指数差。以上 h、\(\delta\) 以及 \(\gamma\) 均以 \(\zeta'\) 取值。边轴上 \(P-J\) 按 (2) 次指数，L 至多为常数乘 \(e^{(h-\delta)Y}\)。

关于对角作奇延拓，对 A 作偶延拓。逐项套用 1281 §四 的双积分公式，这次权为 \((1+s)^{-1}e^{hs}\)。核与权的卷积比较函数为
\((1+r)e^{-(h-\gamma)r}\)，其中 r 为两积分增量之和。仍可积，仍可在大处吸收系数差。得
\[
                   |E|\le C_4(1+s)^{-1}e^{hs}.
\]
对大 \(Y\ge X\) 的固定有界复位移使用 (4) 的原式和 1281 §五 的竖段估计，结论不变。只延拓上三角的原解析表达式，不要求奇延拓本身全纯。 (4) 右端两项的估计对这些位移仍成立，包括 \(X\) 小而 \(Y\) 大时。所有常数在更小复参数盒中一致。

## 四　用移动轴的方程收尾

令 \(t=qx+O(1),\ y=F^{-1}(t)=x+O(1)\)，则 (3) 的模与 \(e^{2hX}\) 可比，(4) 后的误差是其 \(O((1+X)^{-1})\) 倍。故从 \(P-J=-L+E\) 除去平方根，得到 1284 (5) 的同一首项
\[
 M_{\rm sc}=x^{-1/2} B_\sigma(q,e)
  \exp\{ikd\cdot a+q\lambda x+\mu t/q+(\lambda-\mu/q)C\}(1+o(1)).
\]
x 的有界复偏移通过稍改 \(\zeta'\) 实现，\(x_b\) 保持固定。所有参数微分按 1284 §四 先用 \(\xi=t-qx\) 作独立坐标，再换回，因而可在同一联合复盒中估计。

在基点及其小邻域 \(q\lambda-\mu\ne0,\ q\lambda+\mu/q\ne0\)，对两符号均成立，由基点 \(|q|>1,\ |\lambda|=|\mu|\) 可知。故 1284 (6)–(7) 同样给
\(\nabla_a q=0,\ \nabla_{S^2}q=0\)
和沿 \(n=\nabla_{S^2}\theta\) 的两份公式
\[
          D_{a,n} C=-i\sigma(q+1)
                    \frac{q\lambda+\mu}{q\lambda-\mu}.
\]
令 \(\lambda,\mu\) 暂取正号，负号则为 \(-\mu,-\lambda\)。两份相等将迫使
\[
 0=\frac{q\lambda+\mu}{q\lambda-\mu}
     +\frac{q\mu+\lambda}{q\mu-\lambda}
   =\frac{2(q^2-1)\lambda\mu}{(q\lambda-\mu)(q\mu-\lambda)} .
\]
这与 \(|q|>1\) 矛盾，不需要 q 为实数。

**边界。** 本文不排除固定轴、单侧可接入、非亚纯无穷端和 \(|q|=1\)。即使同一图在每个轴参数有局部芽，也未由此得到两条射线的初值。反过来，若一个实可达点给出的平均零图在移动轴下的确有这些共同解析资料，就违反任一真实单束的上述定理，不能将它当作该实验的延拓。
