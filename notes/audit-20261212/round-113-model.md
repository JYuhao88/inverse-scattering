# 第 113 轮　正交方向的共同复根在真实球散射中逃向无穷

[第 112 轮正反两式紧性](round-112-contact.md) · [第 10 轮提升与秩检验](round-ten-inner.md) · [实球散射展开](../sphere-inner.md)

## 1　结论与范围

波数取一，固定任意声软球 \(I=B_b(0)\)，\(b>0\)，入射 \(e^{id\cdot x}\)。令 \(F,G\) 为真实总场及其共轭从实外域出发的两个全纯延拓，根的提升按第 10 轮。固定任意实单位方向 \(v\perp d\)。存在
\[
 Z_n=x_n+i\tau_n v,\qquad x_n=s_n d,\qquad
 s_n>\tau_n+b,\quad \tau_n\to\infty,\quad F(Z_n)=G(Z_n)=0 .
\]
它们同时在圆盘安全域和可达的圆周安全域内。记
\[
 m_n=\min_{y\in\bar I}|(Z_n-y)\cdot(Z_n-y)|^{1/2}.
\]
则
\[
 \frac{m_n}{\tau_n}\sim\frac{2b^2}{(\log\tau_n)^2},
 \qquad s_n-\tau_n\sim\frac{2b^4\tau_n}{(\log\tau_n)^4}.
                                                            \tag{1}
\]
故虽靠近归一化的特征锥，实圆盘与球的距离本身也趋于无穷。把 \(x_n\) 沿第三方向移动，同时调整 \(\tau_n\)，还可以在任意远处得到两种检验的接触点，均满足零阶条件。

**限制。** 每个所构造的根在自己的竖直复直线上是单根。在三复变量中两梯度独立，第一阶秩检验即失败。这里并无第 10 轮的活跃根，也没有构造同测双壁。结论说明第 112 轮“所有内部共同根统一有界”不能覆盖正交方向，甚至固定一次真实球散射也不能。它不否定只对活跃根作紧性论证的可能。第 6 节另给出一般紧源模型可达到的更快逃逸尺度。

## 2　取两个实参数观察真实球场

写 \(r=(Z\cdot Z)^{1/2},\ w=d\cdot Z/r\)。圆盘安全域中 \(r\) 取主根。按[球场的分离变量公式 (2)](../sphere-inner.md)，有
\[
 \begin{split}
 F(Z)&=e^{irw}-\frac{e^{ir}}r A(r,w),\\
 A(r,w)&=\sum_{\ell\ge0} a_\ell P_\ell(w) p_\ell(r),\\
 a_\ell&=-i(2\ell+1)\frac{j_\ell(b)}{h_\ell^{(1)}(b)},\qquad
 p_\ell(r)=\sum_{j=0}^{\ell}
 \frac{(\ell+j)!}{(\ell-j)!\,j!}\left(\frac{i}{2r}\right)^j .
 \end{split}                                                   \tag{2}
\]
这里 \(P_\ell\) 为 Legendre 多项式，\(j_\ell,h_\ell^{(1)}\) 为球 Bessel 与球 Hankel 函数，使用
\(h_\ell^{(1)}(r)=(-i)^{\ell+1} e^{ir}p_\ell(r)/r\)。\(G\) 的表达式是把 (2) 的常系数全取共轭，变量 \(r,w\) 不变。特别地在 **\(r,w\) 均为实数** 时 \(G=\overline F\)，即使 \(Z\) 非实。

核对收敛所需的大阶估计。固定 \(b>0\)，由球 Bessel 的幂级数，\(j_\ell(b)\sim b^\ell/(2\ell+1)!!\)。把 \(p_\ell(b)\) 除以最后一项，倒数第 \(m+1\) 项的比值是
\[
  \frac{(2b/i)^m}{m!}\prod_{j=0}^{m-1}\frac{\ell-j}{2\ell-j}.
\]
绝对值以 \(b^m/m!\) 控制，故全和趋于 \(e^{-ib}\)。于是
\[
 h_\ell^{(1)}(b)\sim -i (2\ell-1)!!\, b^{-\ell-1},\qquad
 a_\ell\sim c_\ell:=\frac{b^{2\ell+1}}{[(2\ell-1)!!]^2},
 \qquad |a_\ell|\le C_b(C_b/\ell^2)^\ell\quad(\ell\ge1).         \tag{3}
\]
约定 \((-1)!!=1\)。又 \(|p_\ell(r)|\le(1+\ell/|r|)^\ell\)，这是把第 \(j\) 项的绝对值上界写成 \(\binom{\ell}j(\ell/|r|)^j\)。由 Rodrigues 公式
\[
 P_\ell(w)=2^{-\ell}\sum_{j=0}^\ell
          \binom{\ell}j^2(w-1)^j(w+1)^{\ell-j}.
\]
故在 \(r\ne0\) 的任意紧参数集上 (2) 正规收敛。圆盘安全域沿缩短虚部可回到实外域，且中心平方 \(Z\cdot Z\) 避开非正实轴。实外域的公式由全纯唯一性传遍该域，同一路径在圆周安全空间也可用。后文只在此提升或其闭包取值。

## 3　实参数 \(w>1\) 上的增长与有限距离误差

令
\[
 S(w)=\sum_{\ell\ge0} c_\ell P_\ell(w).
\]
各项正。上式的 Legendre 展开夹在
\(2^{-\ell}\binom{2\ell}{\ell}(w\pm1)^\ell\)
之间。乘 \(c_\ell\) 后两界分别为 \(b[2b^2(w\pm1)]^\ell/(2\ell)!\)。故
\[
 b\cosh(b\sqrt{2(w-1)})\le S(w)\le b\cosh(b\sqrt{2(w+1)}),
 \qquad S(w)\sim\tfrac b2 e^{b\sqrt{2w}}.                        \tag{4}
\]
还有
\[
 \frac{\ell}{w+1}P_\ell(w)\le P_\ell'(w)
                 \le\frac{\ell}{w-1}P_\ell(w)
\]
由每个正单项的对数导数得到。

以下令 \(w\to+\infty,\ S(w)/2\le r\le 2S(w)\)，所有小量一致。我们需要
\[
 A/S\to1,\qquad |A_r|=o(1),\qquad
 |A_w|=O(S),\quad \Re A_w\ge c S/w,\quad |\Im A_w|=o(\Re A_w).
                                                               \tag{5}
\]
为此把和分成 \(\ell\le w\) 和其余项。前一段由二项式估计有
\[
 |p_\ell-1|+|r p_\ell'|
     \le C\frac{w^2}{r}\exp(w^2/r)=o(1).
\]
后一段由 (3) 和 Legendre 公式，
\[
 |a_\ell|P_\ell(w)(1+\ell/r)^\ell
 \le C_b\left[C_b\left(\frac1w+\frac1r\right)\right]^\ell .
\]
对 \(c_\ell\) 同样成立。乘上 \(1+\ell\) 仍为总和趋零的尾项，足以兼顾 \(r\partial_r,\partial_w\)。于是 \(A_r=O_b(w^2 S/r^2)+o(1)=o(1)\)。在 \(\ell\le w\) 中删去任意固定的初段只损失多项式，其余 \(a_\ell p_\ell/c_\ell\) 的偏差可任意小。用正权 \(P_\ell\)、\(P_\ell'\) 分别求和，得 \(A/S\to1,\ A_w/S'\to1\)。确实由上面的导数界和尾项有 \((S-b)/(w+1)\le S'\le C S\)。这就证明 (5)。

## 4　先解模，再解相位

在上述区间解
\[
                  r=|A(r,w)|.
\]
由 (5)，端点异号，左减右对 \(r\) 的导数 \(1-o(1)>0\)。故对所有充分大 \(w\) 有唯一光滑根 \(r=r(w)\) 落在区间内，且 \(r\sim S\)。由 (5) 及 \(A/|A|\to1\)，
\[
 0< r'(w)=
 \frac{\Re(\overline A A_w)/|A|}
      {1-\Re(\overline A A_r)/|A|}=O(S).
\]
沿此曲线取接近零的连续 \(\arg A\)，其导数 \(\Im[(A_w+A_r r')/A]\) 一致有界。因此
\[
 \Phi(w)=r(w)(w-1)-\arg A(r(w),w),\qquad
 \Phi'(w)\ge r(w)-C>0,\qquad \Phi(w)\longrightarrow+\infty .
\]
对每个充分大的整数 \(n\)，取 \(\Phi(w_n)=2\pi n,\ r_n=r(w_n)\)，则 (2) 的两式在实参数 \((r_n,w_n)\) **精确地**同时为零。令
\[
             s_n=r_n w_n,\qquad \tau_n=r_n\sqrt{w_n^2-1},
             \qquad Z_n=s_n d+i\tau_n v.
\]
这些 \(Z_n\) 恰有上述 \(r,w\)。由 (4)，
\(s_n-\tau_n=r_n/(w_n+\sqrt{w_n^2-1})\to\infty\)，所以圆盘完全避开球。还可直接核对编号与位置的关系。相位方程给出 \(2\pi n=s_n-r_n-\arg A(r_n,w_n)\)，而 \(r_n/s_n=1/w_n\to0\)、\(\arg A\to0\)。因此 \(\tau_n\sim s_n\sim2\pi n\)。

分母的极小点也可精确定位。对 \(|y|\le b\) 有
\[
  |(Z_n-y)\cdot(Z_n-y)|\ge |s_n d-y|^2-\tau_n^2
          \ge (s_n-b)^2-\tau_n^2>0 .
\]
第二个等号只在 \(y=bd\) 成立，此处因 \(v\perp d\) 第一个等号也成立。故 \(m_n^2=r_n^2-2bs_n+b^2\sim r_n^2\)，其中 \(s_n/r_n^2=w_n/r_n\to0\)。结合 \(\log\tau_n\sim b\sqrt{2w_n}\) 即得 (1)。同时 \(\delta_v(\pi_v x_n)=s_n-b\sim\tau_n\)，故这些根并不满足[第 112 轮斜轴稿](round-112-tilt.md)的截断 \(m\ge\delta_v/\sqrt2\)。

## 5　第一阶失败和实际触壁

把 \(F\) 看成两个实参数 \(r,w\) 的复函数。在所构造的根处，模方程对 \(r\) 的偏导非零，沿模方程的相位导数 \(\Phi'\ne0\)，故实 Jacobian \(\partial(\Re F,\Im F)/\partial(r,w)\) 可逆。具体地，在根附近将 \(F\) 除以 \(e^{ir}A/r\)，所得为
\[
        (r/|A|)\exp\{i[r(w-1)-\arg A]\}-1 .
\]
于是 \(F,G\) 对 \(r,w\) 的复梯度线性独立。由 \(dr=Z\cdot dZ/r\) 及 \(dw=d\cdot dZ/r-w\,dr/r\)，在 \(Z_n\) 处也有三变量复梯度独立。固定实横向点 \(x_n\) 时，沿 \(Z=x_n+zv\) 在 \(z=i\tau_n\) 处的参数导数为
\[
           \frac{i\tau_n}{r_n}\,(1,-w_n/r_n).
\]
它是非零实方向的纯虚倍数。实 Jacobian 可逆保证两函数沿此复直线各有简单零。整个三复变量共同零集在附近是一维复曲线，不含公共超曲面芽。

取实单位 \(e\perp d,v\)，沿
\[
 Z_n(t)=s_n d+t e+i\,\sqrt{\tau_n^2+t^2}\,v,\qquad t\ge0,
\]
保持 \(r,w\) 不变。圆盘离原点的距离
\[
  \sqrt{s_n^2+t^2}-\sqrt{\tau_n^2+t^2}
  =\frac{r_n^2}{\sqrt{s_n^2+t^2}+\sqrt{\tau_n^2+t^2}}
\]
从大于 \(b\) 严格降至零。首次等于 \(b\) 时，圆盘与球在圆周上一点外切，两种检验同时出现接触。其虚部长度为 \((r_n^2-b^2)/(2b)\)，无界。此前路径一直在两种安全空间内。接触处 \(r=r_n>0\)，(2) 在该点附近仍给全纯延拓，故[第 10 轮](round-ten-inner.md)的接触导数极限就是这些导数。梯度独立性同样保留，故只满足零阶。这里谈的是未加 \(R,T\) 截断的接触点，并未声称它属于通过全阶检验的 \(E_a(B)\)。

## 6　一般紧源的对数界与两个点源

另可确定[第 112 轮两式相乘](round-112-contact.md)单凭紧源所允许的最大 \(m\) 量级。令 \(K\) 为固定紧连通集，取有限复测度及其共轭，两个积分如[斜轴稿 (3)](round-112-tilt.md)，共用 \(K\) 上连续且不取零的平方根。这里不施加该式第一行的下截断。记 \(m=\min_K|r_y|,\ \tau=|\Im Z|\)。则
\[
                       m\le C\frac{1+\tau}{\log(2+\tau)}.             \tag{6}
\]
常数可依赖源和 \(K\)。事实上，若 \(m\le (1+\tau)^{2/3}\) 已足够。否则由[接触稿 (1)](round-112-contact.md)有
\[
 \sup_K |q_y-q_*|\le C_K(\tau+m+1),\qquad
 q_y=r_y^2,\quad |r_*|=m .
\]
当 \(m\) 大时右侧为 \(o(m^2)\)，由连通性和近一根得
\(\operatorname{osc}_K\Im r_y\le C_K(1+\tau/m)\)。两式模相乘即给
\(\log m\le C(1+\tau/m)\)。用 \(\log m\ge(2/3)\log(1+\tau)\) 得 (6)，有界 \(m\) 可调整常数。此界未用 \(v\perp d\)。

**取等量级的固定源。** 令 \(v\perp d\)，波数一，放两个同强度点源在 \(\pm v\)，取
\[
 F=e^{id\cdot Z}-e^{ir_+}/r_+-e^{ir_-}/r_-,\qquad
 r_\pm^2=(Z\mp v)\cdot(Z\mp v),
\]
\(G\) 反转指数符号。取 \(K=\bar B_2\)。对充分大的实数 \(a\)，解
\[
 \left|H(a,b')\right|=1,\qquad
 H(a,b')=\frac{e^{b'}}{a-i b'}+\frac{e^{-b'}}{a+i b'} .
\]
在 \(b'\in[\log a-1,\log a+1]\) 上，模及其对 \(b'\) 的导数均为 \((e^{b'}/a)(1+o(1))\)，由两项直接求导得到。故有唯一根 \(b'=\log a+o(1)\)。令
\[
 \tau=a b',\quad s=a+\arg H,\quad
 x=s d+\sqrt{\tau^2+a^2-(b')^2-1-s^2}\,e,\qquad Z=x+i\tau v ,
\]
其中 \(e\perp d,v\) 为实单位向量，辐角取近零支。此时 \(r_\pm=a\mp i b'\) 为主根，\(F=G=0\)。因
\[
 |x|-\tau\sim a/(2b')\longrightarrow\infty,\qquad
 \sup_{y\in K}|(Z-y)^2-a^2|=O(\tau+(b')^2+1)=o(a^2)
\]
（向量平方用双线性约定），整个圆盘安全，且 \(m\sim a\sim\tau/\log\tau\)。这些根同样不是活跃根。固定 \(a\)，把上式中的 \(b',s\) 作为两个独立实参数变化。沿该实曲面始终 \(G=\bar F\)，对 \(b'\) 的模导数非零，对 \(s\) 的相位导数为一，故复梯度独立。

也可以把两点分别换成围绕各自中心的小球内光滑径向密度。选半径小于 \(1/2\) 的非负光滑径向核 \(\chi\)，使
\(\int\chi(y)\sin |y|/|y|\,dy=1\)。对实外点，基本解在源球中的球平均为中心值乘 \(\sin r/r\)，由 Helmholtz 方程的球平均常微分方程得到。因此以 \(\chi\) 对点源卷积保留正反两个实外场，沿安全域的延拓随之相同。这个例子有一束固定平面波和光滑紧源出射修正，未施加声软边界条件。真实单球的 (1) 已说明物理情形也不能有统一紧性，但 (6) 的最优量级是否能由声软体达到仍未确定。

复审时另以实部下界核对分母极小点，以相位整数核对逃逸尺度。以上为纸面推导，尚无 Lean 全文核验或外部评审。
