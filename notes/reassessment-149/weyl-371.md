# 第 371 轮　任意固定对的逐线共同根与复远场半球判据

[隐藏层](cross-164.md) · [支撑间距与开投影](support-168.md) · [前一绝对压力界](width-365.md) · [重审](strategy-370.md)

## 1　同一列实际远场

取原题的任意假想不同同测对。保留原物理坐标。记 \(G\) 为无界公共外域，\(H=\mathbb R^3\setminus G\)，\(T\) 为两件隐藏壁之并的闭包，\(d\mu\) 为两件在各自隐藏部分的物理法导乘面积元之和。记 \(\nu=\sum\int_{T_i}|q_i|\,dS\)。由第 168 轮，任意单位 \(e\perp d\) 均有
\[
             b=h_H(e),\quad h=h_T(e),\quad g=b-h>0.
\]
不设对称性、凸性、解析性、非捕获、波数范围或壁间拓扑。令 \(A\) 为原题共同复远幅，约定散射项为 \(e^{ik|x|}A(\hat x)/|x|\) 加低阶项。于是
\[
    A(\omega)=-\frac1{4\pi}\int_T e^{-ik\omega\cdot y}\,d\mu(y),
                   \qquad \omega\cdot\omega=1 .                       \tag{1}
\]
右侧给出复球上的解析延拓。实球是全实开片的并，所用复值由原列唯一决定。也可对每个 \(\theta\in S^1_e=S^2\cap e^\perp\) 沿 \(\omega=\theta\cos z+e\sin z\) 作一变量延拓。没有改入射方向，不要求数值稳定。

对 \(0<t<g,\ \omega_s=\sqrt{1+s^2}\theta+i s e\) 定义两项无量纲实数
\[
\begin{split}
 P_e(t)&=\frac k{2\pi}\int_{\omega\cdot e>0}
            e^{-kt(1-\omega\cdot d)}|A(\omega)|\,dS,\\
 E_e(t,b)&=\frac k{2\pi}\int_0^\infty\int_{S^1_e}
       e^{-kbs-kt(1-\sqrt{1+s^2}\theta\cdot d)}
                    |A(\omega_s)|\,d\theta\,ds .
\end{split}
\]
则对**每个**这样的 \(e,t\)，
\[
                         \boxed{P_e(t)+E_e(t,b)>1.}                    \tag{2}
\]
该判据只含同一份远场、候选的实支撑高度和可用虚高。即使 \(\nu\) 极大也不进入 (2)。各项在平移原点时不变，因平移带来的倏逝谱模因子恰好抵消高度平移。更精确的复相等式见 §3。

## 2　每一条横线、每一个虚高

令 \(l\perp e,d\) 单位。固定 \(p\in\mathbb R\)，记
\[
 b_p=\sup\{e\cdot x:x\in\operatorname{int}H,\ l\cdot x=p\}.
\]
空集忽略。对每个 \(0<t<b_p-h\)，存在 \(R\ge b_p,\ z_0\in\mathbb R\)，使
\[
 x_\pm=R e+p l+(z_0\pm it)d,\qquad
       e^{ikd\cdot x_\pm}+U^s(x_\pm)=0,                              \tag{3}
\]
其中 \(U^s\) 由公共外域的真实散射项在 \(R>h,\ |\Im z|<R-h\) 续得。再取 \(b_p\uparrow b\) 的序列（意为趋近上确界），得某个 \(p\) 在 \(R\ge b\) 的结论。这里 \(p,R,z_0\) 可随 \(t\) 变动。

证明固定 \(h+t<B<b_p\)，让 \(R>B\) 变化。沿该线有一段非空开区间的 \(R\) 使实纵线穿过 \(\operatorname{int}H\)。取每根纵线在 \(H\) 的最后一点，在公开壁上取迹，得到实共同根。记
\(F(R,z)=e^{ikz}+U^s(Re+pl+zd)\)。以 \(F\) 和 \(\overline{F(\bar R,\bar z)}\) 为两式。对实 \(R>B,|\Im z|\le t\)，源点平方距离实部至少 \((B-h)^2-t^2>0\)，可用正实部的平方根，故两式在每点有全纯邻域。共同根的 \(R,\Re z\) 一致有界，因为 \(|\Im\sqrt Q|\le t\)，分母在实无穷远一致发散而入射模有正下界。此界可对有界 \(p\) 和固定 \(B\) 统一。

若没有 \(|\Im z|=t\) 的共同根，则投影到 \(R>B\) 是局部有限个实解析零集的并。确实 \(F(R,\cdot)\) 沿实无穷远不能恒零，竖条内截到有界实部后纤维有限。按第 168 轮 §3，逐根作 Weierstrass 预备及结式，紧性排除别的根从外进入。投影含开段则其内部相对闭，故占满无界区间，矛盾。共同根以共轭成对出现。令 \(B\uparrow b_p\)，取紧极限得 (3)。再让 \(b_p\to b\)，\(p\) 由 \(H\) 有界，统一紧性仍成立。此处不假设某条单值根曲线始终存在。

## 3　传播部与倏逝部

对 (3) 的 \(x_-\)，令 \(x=Re+pl+z_0d\)，记
\[
                 J(\omega;x,t)=
     A(\omega)e^{ik(\omega-d)\cdot x} e^{-kt(1-\omega\cdot d)}.
\]
有同时成立的两条等式
\[
             1=-\frac{ik}{2\pi}\int_{\omega\cdot e>0}J(\omega;x,\pm t)dS
               -\frac{k}{2\pi}\int_0^\infty\int_{S^1_e}
                                      J(\omega_s;x,\pm t)d\theta\,ds . \tag{4}
\]
即同一 \(x\) 使用两个权。由 (1)，\(|A(\omega_s)|\le(\nu/4\pi)e^{khs}\)，且 \(\sqrt{1+s^2}-1\le s\)，所以两项绝对收敛。

核对常数。横向实变量 \(Z\in e^\perp\) 作 Fourier 变换，频率 \(\eta\)，逆变换因子 \((2\pi)^{-2}\)。在纵距 \(L>0\)，出射基本解的变换为
\(i e^{i\lambda L}/(2\lambda)\)，\(\lambda=\sqrt{k^2-|\eta|^2}\) 取非负实或正虚根。这由一维方程 \((\partial_L^2+\lambda^2)\widehat\Phi=-\delta_0\) 的导数跳跃得到，先取 \(k+i\epsilon\) 衰减根再取极限。极限在 \(|\eta|=k\) 附近由 \(C||\eta|-k|^{-1/2}\) 控制，在无穷远用 \(L>0\) 的指数衰减。代入负的真实隐藏单层，用 (1) 取实或复方向。传播区 \(d\eta/\lambda=k\,dS\)，倏逝区 \(\eta=k\sqrt{1+s^2}\theta\) 给 \(d\eta/\lambda=-ik\,ds\,d\theta\)。故实点公式成立，沿 \(|\Im z|<R-h\) 绝对收敛延拓，再除入射项即得 (4)。

在 \(+t\) 权上取模并用 \(R\ge b\) 得 (2) 的非严格版。若取等，(4) 的两类被积函数连同各自前因子必须几乎处处是非负实数。连续性使它们在半球及倏逝片开集上处处如此。趋于公共方向 \(\omega=d\) 得 \(-iA(d)\) 与 \(-A(d)\) 同时为非负实数，故 \(A(d)=0\)。声软光学恒等式 \(4\pi\Im A(d)=k\|A\|_2^2\) 及出射唯一性将使散射场为零，平面波不可能在真壁为零。故严格。同理每条线有用 \(b_p\) 替换 \(b\) 的严格版。

## 4　对试图用大共振达标的反查

记 \(E_e^{[0,S]}\) 为倏逝积分截到 \(S\)，\(S>0\)。尾部以 (1) 估计，逐个固定对都有
\[
   1<P_e(t)+E_e^{[0,S]}(t,b)
          +\frac{\nu}{4\pi(g-t)}e^{-k(g-t)S}.                          \tag{5}
\]
所以对任何给定 \(\delta>0\)，若 \(P_e(g/2)+E_e^{[0,1]}(g/2,b)\le1-\delta\)，
\[
                         \nu>2\pi g\delta\,e^{kg/2}.                   \tag{6}
\]
指数为间距的一次，允许任意纵向宽度，但必须保留这项**已测谱条件**。它与第 365 轮无此条件的估计不可直接互换。若 \(\nu\) 只有多项式增长而 \(kg/\log k\to\infty\) 且 \(g\) 有界，则截断部分必至少为 \(1-o(1)\)。这对每个横向支撑方向都成立。前向峰很大、或小倏逝区已耗尽预算的真对仍能满足 (5)。

还有一个不显含法导的截断反查。设 \(\mathcal B_e(S)=\max_{0\le s\le S,\theta} e^{-khs}|A(\omega_s)|\)。则
\[
 E_e^{[0,S]}(t,b)\le\frac{\mathcal B_e(S)}{g-t}
            \min\!\left(1,\sqrt{\frac{\pi}{8kt}}\right).
\]
确实 \(\sqrt{1+s^2}\cos\phi-1\le s+\cos\phi-1\)，而 \(1-\cos\phi\ge 2\phi^2/\pi^2\) 于 \([-\pi,\pi]\)，作圆周平均即可。取 \(S=\infty\) 也合法，\(\mathcal B_e(\infty)\le\nu/(4\pi)\)。若传播项比一小 \(\delta\)，则复远场在相应复半球必须有大值。数值延拓可能病态，这里只对精确的原题远幅取值。

这些是必要条件。用某件完整壁的法导在另一件背后代替隐藏层没有依据。若仅有 \(P+E>1\)，既未产生同一 \(x\) 的双式相消，也未给真平面波反例。下一步应先检验该估计会否对单件自动成立，再尝试利用 (4) 的相位和逐线根。
