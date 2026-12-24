# 第 1353 轮　球面点核虚部的负实尾与正实尾

[球模公式](tune-1339.md) · [共相点迹](original-1351.md) · [两轴](axes-1351.md)

## 一　结论

固定 \(k>0\)。令 \(P(r,t)\) 为单位球面单位面积点质量作 Dirichlet 迹的出射解，t 为观察方向与口轴的方向余弦。记 \(W=\Im P\)，先在实点取虚部，再按 [1339 (1)](tune-1339.md) 作单值全纯延拓。对任意紧集 \(K\Subset\mathbb C^*\)、任意 \(\eta>0\)，在 \(r\in K,\ t\in\mathbb C\) 有
\[
 |W(r,t)|\le C_{k,K,\eta}\exp\left(
 k\max_{s\in\{r,1/r\}}\big|\Re\sqrt{2st}\big|+\eta\sqrt{|t|}\right).
                                                                    \tag{1}
\]
特别，对每个实 \(r_0>1\) 和任意 \(\eta>0\)，可取 \(r_0\) 的一个复邻域及负实轴的一个正开角锥，在该乘积上有
\[
                        |W(r,t)|\le C e^{\eta\sqrt{|t|}}.           \tag{2}
\]
对任意固定 \(0<\epsilon<\pi\)，在依赖于 \(\epsilon\) 的充分小 \(r_0\) 复邻域与 \(|\arg t|\le\pi-\epsilon\) 内，还有一致渐近
\[
 W(r,t)=\left(\frac{k}{8\pi}+o(1)\right)\exp(k\sqrt{2rt})
                     \qquad(|t|\to\infty),                         \tag{3}
\]
此处取实正支的延拓。因此在 \(|\arg t|\le\pi/2-\epsilon\) 内，固定常数 \(\alpha\ne0,\beta\) 时，\(\alpha W(r,t)+\beta W(r,-t)\) 的主项就是 (3) 乘 \(\alpha\)。这是因为实半径处 \(\Re\sqrt{2rt}\) 严格超过 (1) 中对 \(-t\) 的两项根实部的绝对值，差除以 \(\sqrt{|t|}\) 有正下界，半径盘可相应缩小。以下不对 P 的任意换支作同样断言。

## 二　将径向系数化为区间上的矩

写 \(d_\ell=(2\ell-1)!!,\ d_0=1\)。对球 Bessel 函数作归一化
\[
 j_\ell(z)=\frac{z^\ell}{(2\ell+1)!!}J_\ell(z),\qquad
 y_\ell(z)=-\frac{d_\ell}{z^{\ell+1}}N_\ell(z).
\]
由 [1339 (1)](tune-1339.md)，用 \(P_\ell\) 表示 Legendre 多项式，有
\[
\begin{split}
 W(r,t)&=\frac{k}{4\pi}\sum_{\ell\ge0}\frac{k^{2\ell}}{d_\ell^2}
       \big[r^\ell C_\ell^+(r)-r^{-\ell-1}C_\ell^-(r)\big]P_\ell(t),\\
 C_\ell^+&=J_\ell(kr)N_\ell(k)/D_\ell,\qquad
 C_\ell^-=N_\ell(kr)J_\ell(k)/D_\ell,\\
 D_\ell&=N_\ell(k)^2+
      \left(\frac{k^{2\ell+1}J_\ell(k)}{d_\ell(2\ell+1)!!}\right)^2 .
                                                                    \tag{4}
\end{split}
\]
实 k 处 \(D_\ell>0\)。我们证明对任给 \(0<\delta<1\)，可取整数 \(L\ge1\) 使两项在 \(\ell\ge L\) 均有
\[
 C_\ell^\pm(r)=1+\int_{[0,1]}u^{\ell-L}\,d\mu_r^\pm(u)
                      +O_{K,k,\delta}(\delta^\ell).                \tag{5}
\]
存在固定有限正测度 \(\sigma\) 满足 \(|\mu_r^\pm|\le\sigma,\ \sigma(\{1\})=0\)。这里的矩表示允许误差，L 和测度都可依赖 \(\delta\)。

事实上，球模径向方程的幂级数给出
\[
 J_\ell(z)=1+\sum_{j\ge1}
   \frac{(-z^2/4)^j}{j!\prod_{p=1}^j(\ell+p+1/2)},\qquad
 N_\ell(z)=1+\sum_{j\ge1}
   \frac{(z^2/4)^j}{j!\prod_{p=1}^j(\ell-p+1/2)} .
\]
这两式由在首幂 \(\ell,-\ell-1\) 后按偶幂递推即得，后一支由 \(y_\ell\) 的奇偶性确定。对 J 的 j 项，乘积的倒数是
\(\int_0^1 u^{\ell+1/2}(1-u)^{j-1}du/(j-1)!\)。
对 N 且 \(1\le j\le\ell\)，倒数是
\(\int_0^1u^{\ell-j-1/2}(1-u)^{j-1}du/(j-1)!\)。
把后一积分截为 \([\delta,1]\)，丢掉部分至多为
\(2\delta^{\ell-j+1/2}/(j-1)!\)。再把截后积分的 j 和补至无穷。对 \(j>\ell\) 原倒数至多 \(2^j\)，补入的积分至多 \(\delta^{-j-1/2}/(j-1)!\)。乘上 \((z^2/4)^j/j!\) 后两尾都为 \(O(\delta^\ell)\)，在 z 的紧集上一致。由此得到 J、N 的 (5) 形式，暂取 \(L=0\)。矩密度可由级数取绝对值后的可积函数一致控制。

两序列相乘时把测度按 \((u,v)\mapsto uv\) 卷积，记为 \(*\)。有界性使误差仍为 \(O(\delta^\ell)\)。除常数 1 外的测度仍由无端点 1 原子的固定有限正测度控制。由此 \(D_\ell\) 有同一形式，因为第二项超几何小。记它的非常数测度为 \(\nu\)，与 r 无关。升高起始阶至 L 时将矩测度乘 \(u^L\)，使 \(\|\nu_L\|_{\rm TV}<1/2,\ \nu_L=u^L\nu\)，这由支配收敛可行。故 \(D_\ell^{-1}\) 在 \(\ell\ge L\) 具有 (5) 形式，其非常数测度取
\(\sum_{a\ge1}(-1)^a\nu_L^{*a}\)。确实，先对无误差的矩取几何级数，再用 \(D_\ell\to1\) 恢复误差。该级数按总变差绝对收敛，不引入端点 1 原子。将分子同样移至 L 并相乘，即得 (5)。

## 三　显式求和及负实尾

令 \(v(y)=4y(1-y)\)，写
\[
 F(z)=\sum_{\ell\ge0}\frac{z^\ell}{d_\ell^2}
    =\int_0^1\left(\cosh w+w\sinh w\right)dy,\quad w=\sqrt{v(y)z}.
                                                                    \tag{6}
\]
逐项比较只需
\((2\ell)!/d_\ell^2=(2\ell+1)\int_0^1 v(y)^\ell dy\)。
令 \(F_L(z)=z^{-L}(F(z)-\sum_{\ell<L}z^\ell/d_\ell^2)\)，零处取可去值。则
\[
 |F(z)|+|F_L(z)|\le C_L(1+|z|)e^{|\Re\sqrt z|} .
\]
在单位盘用正常收敛，盘外直接用 (6)。以
\[
 a(t,\phi)=t+\sqrt{t^2-1}\cos\phi,\qquad
 P_\ell(t)=\frac1\pi\int_0^\pi a(t,\phi)^\ell\,d\phi
\]
代入 (4)。积分公式由实 \(t>1\) 时对几何级数积分得 Legendre 生成函数，再用多项式恒等延拓。取 \(\sqrt{t^2-1}\sim t\) 的根。在 \(|t|\ge2\)，有
\(a=t(1+\cos\phi)+O(|t|^{-1})\)。
对 \(s=r,1/r\) 各置 \(z=k^2 s a(t,\phi)\)。在 (5) 求和后，首项 1 给出 \(F(z)\) 减低次多项式，矩项给出
\[
                        z^L\int_{[0,1]} F_L(uz)\,d\mu_r^\pm(u).
\]
级数在每个紧集绝对一致，故交换合法。误差至多 \(C F(\delta|z|)\)。因两平方根可选符号使其差的模至多为被开方数之差的模的平方根，故
\[
       |\Re\sqrt{uz}|\le k\sqrt{u}\,\big|\Re\sqrt{2st}\big|
                        +C_K |t|^{-1/2}\qquad(0\le u\le1).
\]
先取 \(\delta\) 使 \(F(\delta|z|)\) 的指数小于 \(\eta\sqrt{|t|}/2\)，再吸收所有固定次多项式，得到 (1)。沿负实半轴、实正半径时两个实部都为零，将 (1) 中的 \(\eta\) 换为 \(\eta/2\)，连续性即给 (2)。

## 四　正实尾的系数

固定 \(|\arg t|\le\pi-\epsilon\)，因 \(r_0>1\) 且 \(\cos(\arg t/2)\ge\sin(\epsilon/2)>0\)，可缩小 r 盘，令 \(A=k\sqrt{2rt},\ B=k\sqrt{2t/r}\) 取实正支的延拓，保证
\[
            \Re A\ge c\sqrt{|t|},\quad
            \Re A-\Re B\ge c\sqrt{|t|},\quad \Re B>0
\]
对某 \(c>0\) 成立。第三节逐项的界表明 (4) 的负号部分相对 \(e^{\Re A}\) 指数小。取 \(\delta\) 足够小，误差和低次项也同样。以下固定 \(s=r,\ z=k^2r a(t,\phi)\)。

先看
\[
 I(u)=\frac1\pi\int_0^\pi F(uz)\,d\phi,\qquad 1/2\le u\le1 .
\]
在 (6) 中置 \(b=y-1/2\)，选根使
\[
 w=A\sqrt{u}\,f(\phi,b)+O(|A|^{-1}),\qquad
 f(\phi,b)=\cos(\phi/2)\sqrt{1-4b^2}.
\]
这仍由第三节的根差估计给出。整个矩形上
\(0\le f\le1,\ 1-f\ge c_1(\phi^2+b^2)\)，因唯一最大点为 \((0,0)\)，在那里
\(1-f=\phi^2/8+2b^2+O((\phi^2+b^2)^2)\)。故对上述 u 一致有
\[
                        |I(u)|\le C e^{\sqrt u\Re A}.             \tag{7}
\]
确实 (6) 中的一次因子 \(1+|A|\) 被二维 Gaussian 积分的 \(O(|A|^{-1})\) 抵消。

更精确地，\(I(1)e^{-A}\to 1/2\)。将 (6) 的两项合写为
\(((1+w)e^w+(1-w)e^{-w})/2\)，负指数项显然可略。沿任意 \(A/|A|\to\gamma\) 的子列，令 \((p,q)=\sqrt{|A|}(\phi,b)\)。与 (7) 同一 Gaussian 界给支配收敛，极限为
\[
 \frac{\gamma}{2\pi}\int_0^\infty\int_{\mathbb R}
      e^{-\gamma(p^2/8+2q^2)}\,dq\,dp=\frac12 ,
\]
因 \(\Re\gamma>0\)。极限与子列无关。

最后矩项在 \(u\le1/2\) 由第三节的界得指数小。在 \(u>1/2\) 用 \(z^L F_L(uz)=u^{-L}(F(uz)-\sum_{\ell<L}(uz)^\ell/d_\ell^2)\)。减去的多项式可略，其余项除以 \(e^{\Re A}\) 后的角平均积分绝对值由 (7) 控制在
\[
             C\,2^L\int_{(1/2,1]}e^{-(1-\sqrt u)\Re A}\,d\sigma(u)
                 \longrightarrow0 .
\]
这里用到 (5) 的统一控制测度在 1 无原子。于是 (4) 只有 \(k I(1)/(4\pi)\) 留下主项，证明 (3)。
