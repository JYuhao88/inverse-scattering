# 第 179 轮　真实复零点的三阶项与相隔一倍的两个角频率

[二阶通量](complex-178.md) · [球面种子](seed-165.md) · [第 154 轮](counter-154.md)

**问题。** 能否把第 178 轮对每个固定有限维方向空间成立的负号，推广到有共同净空、共同解析邻域、甚至真实内件外场逐阶光滑收敛的无限维序列？本稿计算决定符号的项。最后给出对真实实现所需精度的充分条件。外场的产生方式另行检验。

## 1　保留当次实图的三阶恒等式

设 \(U\) 是同一单平面波加出射解，在半径 \(R\) 的固定球面附近的共同复邻域有统一界，并有零净通量。最后一项对真实内件、实标量势都成立。沿球半径的真复零点写成 \(R+s+i\beta\)，\(s,\beta\) 是实函数。以半径 \(R+s\) 的图作 \(S\)，\(n\) 为原球径向，\(N\) 为 \(S\) 外法向，\(a=n\cdot N\)。用当次外件 \(O\) 的场 \(U_O\)、法导 \(q\)、出射算子 \(\Lambda,\mathcal F\)。以 \(S\) 面积配对，第二变量线性。定义
\[
 \mathfrak m=\int_S a\beta |q|^2,\qquad
 f=U|_S,\qquad p=a\beta,\qquad u=pq .
\]
不把 \(q\) 换成内件法导，也不把实图先投到某个指定相位的零集。令 \(L_j f\) 为出射解沿固定直线 \(n\) 在 \(S\) 的 \(j\) 阶导数，\(Q_j\) 为 \(U_O\) 对应导数。于是
\[
 \begin{aligned}
 f_1&=-iu,\\
 f_2&=-\beta L_1 u+\tfrac12\beta^2 Q_2,\\
 G_3&=-\beta L_1 f_2-\tfrac12\beta^2 L_2 u+\tfrac16\beta^3 Q_3,\\
 f&=f_1+f_2+iG_3+O_{L^2}(\varepsilon^4),\qquad
                         \varepsilon=\|\beta\|_{C^6}.
 \end{aligned}                                                       \tag{1}
\]
以下在实图充分光滑趋球的族上使用。取共同复管中到七阶的实空间及短复线段导数界，并保留外件在所用阶数的统一边值估计。取 \(s\) 的 \(C^{10}\) 范数充分小即可对出射问题使用固定球的局部扰动界。

**推导。** Taylor 公式给
\[
 f=-i\beta(Q_1+L_1 f)+\tfrac12\beta^2(Q_2+L_2 f)
                    +\tfrac i6\beta^3(Q_3+L_3 f)+O(\varepsilon^4).
\]
先用一步积分得 \(f=O_{H^4}(\varepsilon)\)，再分别到一阶、二阶得
\(f-f_1=O_{H^3}(\varepsilon^2)\)、\(f-f_1-f_2=O_{H^2}(\varepsilon^3)\)。这里逐次使用 \(L_j:H^h\to H^{h-j}\) 的固定阶估计，直线微分是先取空间导数后与 \(n\) 缩并。把前两阶代回即得 (1)。相应的三阶 Taylor 余项在 \(L^2\) 中已经足够。

零通量给 \(\Im\langle f,q\rangle+k\|\mathcal F f\|^2=0\)。由第 178 轮的斜法向抵消，\(f_2=-p\Lambda u+\text{实函数}\cdot q\)，故 \(\Im\langle f_2,q\rangle=k\|\mathcal F u\|^2\)。所以
\[
 \boxed{\ 
 \mathfrak m=-2k\|\mathcal F u\|^2+\mathcal C_S(\beta)+O(\varepsilon^4),
 \qquad
 \mathcal C_S(\beta)=
       \Re\langle q,G_3\rangle
        -2k\Re\langle\mathcal F f_1,\mathcal F f_2\rangle .\ }       \tag{2}
\]
\(iG_3\) 在共轭线性位置给的是负实部。保留随动图对 \(\mathfrak m\) 至关重要。

## 2　固定球上计算带符号的主项

先取 \(S=\Gamma=\partial B_R\)，\(k=1,R=10\) 时适用[第 165 轮 (1)](seed-165.md)的 \(\min |q|>0\)。以 \(d\) 为北极，球面法导 \(q\) 与方位角 \(\varphi\) 无关。令
\[
 A_m=\sin^m\theta\cos(m\varphi),\quad
 C_m=\sin^{2m}\theta\cos(2m\varphi),\quad B_{m,t}=A_m+t C_m,\quad
                   -1\le t\le1.
\]
两项是实球谐，分别为次数 \(m,2m\)。令 \(B=B_{m,t}\)，在 (1) 取 \(\beta=B\) 计算齐次系数，不要求 \(B\) 的范数小。记 \(H=2/R\)。由径向方程，
\[
 L_1=\Lambda,\quad L_2=-H\Lambda-\Delta_\Gamma-k^2,\quad
 Q_2=-H q,\qquad Q_3=(6/R^2-k^2)q-\Delta_\Gamma q.
\]
于是 \(u=Bq,\ f_2=-B(\Lambda+H/2)u\)，以及
\[
 G_3=B\Lambda[B(\Lambda+H/2)u]
          +\tfrac12 B^2(H\Lambda+\Delta_\Gamma+k^2)u+\tfrac16B^3 Q_3 .
\]

对 \(j=m,2m\) 和相应实球谐 \(Y_j\)，有
\[
 \begin{aligned}
 \|Y_j\|_2&=O(j^{-1/4}),\\
 \|(\Delta_\Gamma+j^2/R^2)(qY_j)\|_2&\le C j\|Y_j\|_2,\\
 \|(\Lambda+j/R)(qY_j)\|_2+
 \|(\Lambda^*+j/R)(qY_j)\|_2&\le C\|Y_j\|_2,\\
 \|\mathcal F(qY_j)\|_2&\le (C/j)^j\|Y_j\|_2 .
 \end{aligned}                                                       \tag{3}
\]
首式直接积分。第二式用乘积法则和球谐梯度范数。第三式先对非负平方根 \(\sqrt{-\Delta_\Gamma}\) 利用第二式，分母至少 \(j/R\)。再用球 DtN 的乘子
\[
 \lambda_l=k(h_l^{(1)})'(kR)/h_l^{(1)}(kR)
    =-(l+1)/R+k h_{l-1}^{(1)}(kR)/h_l^{(1)}(kR),\quad l\ge1 .
\]
它和 \(-\sqrt{l(l+1)}/R\) 的差一致有界。最后一式用 \(\mathcal F\) 的径向远幅因子 \(1/(k|h_l^{(1)}(kR)|)\)，保留面积换算常数，因 \(qY_j\) 只有 \(l\ge j\) 的角阶。这里用的固定 \(x>0\) 下大阶估计
\(|h_l^{(1)}(x)|\sim (2l-1)!!/x^{l+1}\) 也可由显式有限和核对。提出最后一项及公共因子后，第 \(l-r\) 项与最后一项的比值是
\[
 \frac{(-2ix)^r}{r!}\prod_{p=0}^{r-1}\frac{l-p}{2l-p},
\]
由 \(x^r/r!\) 支配，和趋于 \(e^{-ix}\)。有限个小阶无零由 Wronskian 得到。

在 \(\Re\langle q,G_3\rangle\) 中对首项把外层 \(\Lambda\) 移到 \(u\) 作伴随，然后使用 (3)。低一阶各项及替换误差合计 \(O(m^{1/2})\)，例如一个误差因子范数 \(O(m^{-1/4})\)，另一个一次导数因子 \(O(m^{3/4})\)。辐射交叉项由 (3) 及 \(f_2\) 的多项式界更小。故
\[
 \begin{aligned}
 \mathcal C_\Gamma(B)
 &=\frac{m^2}{R^2}\int_\Gamma |q|^2\left[
    B(A_m+2t C_m)^2-\tfrac12 B^2(A_m+4t C_m)\right]+O(m^{1/2})\\
 &=\frac{2tm^2}{R^2}\int_\Gamma |q|^2 A_m^2 C_m+O(m^{1/2})\\
 &=t\,c_0 m^{3/2}+O(m^{1/2}),\qquad
 c_0=\pi\sqrt{\pi/2}\,|q(\pi/2)|^2>0 .                               \tag{4}
 \end{aligned}
\]
方位角积分中只有 \(A_m^2 C_m\) 留下，其余弦乘积积分为 \(\pi/2\)。高度坐标 \(x=\cos\theta\) 的权是 \((1-x^2)^{2m}\)，总积分为 \(\sqrt{\pi/(2m)}(1+O(1/m))\)，来自 Beta 积分。奇项消失，二阶高度矩低一次 \(m\)。全部误差对 \(t\) 一致，因三次多项式的系数逐项有界，关于 \(t\) 的一阶误差估计也成立。

## 3　从参考球回到实际复根

取 \(k=1,R=10\)，下标零表示固定球对象。置
\[
 a_m=\|\mathcal F_0(q_0 A_m)\|_2^2,\qquad
 b_m=\|\mathcal F_0(q_0 C_m)\|_2^2,\qquad
 c_m=\frac{2m^2}{R^2}\int_\Gamma |q_0|^2 A_m^2 C_m .
\]
两个角列辐射正交。由 (3)，\(a_m\le(C/m)^{2m}\)，\(b_m\le(C/m)^{4m}\)。另一方面 \(q_0 A_m\) 投到 \(A_m/\|A_m\|_2\) 的系数为 \((q_0(\pi/2)+o(1))\|A_m\|_2\)，因权集中在赤道且 \(q_0\) 光滑。由第 165 轮的非零界和 Hankel 估计，\(a_m\ge(c/m)^{2m}\) 对某固定 \(c>0\) 最终成立，故 \(b_m=o(a_m)\)。

取任意 \(\tau_m>0\) 使 \(\tau_m e^{C m}\to0\) 对全部固定 \(C\) 成立。若在第 1 节共同管界下
\[
   \|s\|_{C^{10}}+\|\beta-\tau_m B_{m,t}\|_{C^{10}}
                              \le \tau_m^2 e^{C_1 m},                  \tag{5}
\]
则对当次真实外图的均值有
\[
 \mathfrak m=-2\tau_m^2(a_m+t^2 b_m)
                   +\tau_m^3\{t c_m+O(m^{1/2})+o(1)\}.
\]
特别取 \(\tau_m=4a_m/c_m\)，有
\[
 \boxed{\qquad \frac{\mathfrak m}{\tau_m^3 c_m}=t-\tfrac12+o(1).\qquad} \tag{6}
\]
若 (5) 两个余量及其 \(t\) 导数同阶，短复管内 \(U,\partial_t U\) 导数界统一，则 (6) 也在 \(C^1([-1,1])\) 成立。

**误差核对。** 按原球面参数拉回。用径向截断把实图变形延到外领，远处固定。在大球加精确球 DtN 后，原球的可逆弱形式在小 \(C^{10}\) 图上作 Neumann 级数求逆。边界提升与近壁椭圆估计给出所用有限阶边值算子界及其相对于 \(s\) 的 Lipschitz 界。具体地，对相同的拉回边值作两个解之差，右端为系数差作用在球解上，最高二阶，系数及到六阶导数由 \(C\|s\|_{C^{10}}\) 控制，先在 \(H^1\) 再在局部高阶估计。取迹得到 \(L_j:H^h\to H^{h-j}\) 的差界（\(1\le j\le h\le4\)，可先用一阶法导，再由方程递推），远幅由固定自由环带给出。对 \(t\) 求导同理。

于是 \(\mathcal F u=\tau_m\mathcal F_0(q_0B)+O_{L^2}(\tau_m^2e^{C_2m})\)。在平方中交叉误差至多 \(C\tau_m^3\sqrt{a_m+b_m}\, e^{C_2m}=o(\tau_m^3)\)。若直接把两个列都按 \(O(\tau_m)\) 估计就丢掉这个结论。三次型中以球代图、以主项代 \(\beta\)，总误差至多 \(C\tau_m^4e^{C_3m}\)，四阶余项也满足同一估计。求 \(t\) 导数时用 \(\|\partial_t\beta\|_{C^6}\le\tau_m e^{C_4m}\)，每个被微分的虚高因子仍带一个 \(\tau_m\)。这证明 (5)–(6)。

**界限。** (6) 的零点只令一个加权均值为零，虚高度本身有非零 \(m\) 阶。它不推出第二个实零面。若能以真空内件实现，所证伪的是将第 178 轮的严格负号无条件推广到随动图及高角阶。
