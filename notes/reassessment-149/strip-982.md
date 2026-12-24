# 第 982 轮　条带内的振荡卷积零解只有有限个指数模

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [978 径向传递](volterra-978.md)

## 一　命题

固定 \(\kappa>0,\ M\ge0\)。设 \(g\) 在某水平带 \(|\Im s|<d\) 全纯，且
\[
                        |g(s)|\le C e^{M|\Re s|}.
\]
取 \(0<\delta<\min(d,\pi/2)\)。路径 \(\Gamma\) 从左到右，在充分负和充分正的横坐标上分别为 \(\Im s=-\delta,+\delta\)，中间在带内分段光滑相接。若
\[
 I(t)=\int_\Gamma g(s)K(s-t)\,ds=0\quad(t\in\mathbb R),
              \qquad K(s)=\exp(i\kappa\cosh s),                       \tag{1}
\]
则有一个只依赖 \(\kappa,M\) 的非零多项式 \(P\)，使
\[
                           P(-\partial_s^2)g=0.                     \tag{2}
\]
更确切地，\(g\) 为有限个 \(s^j e^{zs}\) 的线性组合，可用同一有限清单容纳全部这样的 \(g\)。结论适用于径向传递中的偶函数，证明无需偶性。

下文的双边 Laplace 约定为 \(\widehat f(z)=\int_{\mathbb R}e^{-zx}f(x)\,dx\)。所有涉及 \(K\) 本身的复积分都写明路径。

## 二　先平移路径，再用 Gaussian 核

有 \(|K(x+iy)|=\exp(-\kappa\sinh x\sin y)\)。故在上述两尾上，\(K\) 比任意 Gaussian 衰减更快。对固定实 \(t\)，(1) 的路径可移到 \(t+\Gamma\)，因为两路径在足够远处重合。令 \(\gamma(x)=e^{-x^2}\)，置
\[
               Q(w)=\int_{\mathbb R}\gamma(w-u)K(u)\,du .
\]
这是整函数。把积分移到 \(\Gamma\) 时，两侧竖边上的 \(|K|\le1\)，故竖边在无穷消失。由移后的积分，在任意固定带 \(|\Im w|\le b\) 内
\[
                       |Q(w)|\le C_b e^{-(\Re w)^2/2}.              \tag{3}
\]
事实上若 \(x=\Re u\)，可用 \((\Re w-x)^2\ge(\Re w)^2/2-x^2\)，余下的 \(e^{x^2}\) 由两尾吸收。因 \(K,\gamma\) 均偶，\(Q\) 也偶。

现在 \(I(t)=\int_\Gamma g(t+u)K(u)\,du\)。对实 \(x\)，
\[
 \begin{aligned}
 0&=\int_{\mathbb R}\gamma(x-t)I(t)\,dt\\
  &=\int_\Gamma K(u)\int_{\mathbb R}\gamma(x-t)g(t+u)\,dt\,du\\
  &=\int_\Gamma K(u)\int_{\mathbb R}\gamma(x+u-v)g(v)\,dv\,du\\
  &=\int_{\mathbb R}Q(x-v)g(v)\,dv .
 \end{aligned}                                                       \tag{4}
\]
第一次换序用 \(e^{M(|t|+|\Re u|)}\) 和两尾衰减。第二个内积分由 \(v=t+u\) 后把水平线移回实轴得到，竖边由 Gaussian 控制。再换序时，对 \(v\) 的绝对积分至多为 \(C_x e^{M|\Re u|}\)，最后把 \(u\) 移到实轴并用偶性。先作路径平移是必要的估计步骤，固定 \(s\in\Gamma\) 时 \(K(s-t)\) 对实 \(t\) 的另一端可能超指数增长。

按 (3)，\(\widehat Q\) 为整函数。使用 \(Q\) 在 \(\Gamma\) 上的积分并先积实变量，得到
\[
       \widehat Q(z)=\sqrt\pi\, e^{z^2/4}D(z),\qquad
               D(z)=\int_\Gamma e^{-zs+i\kappa\cosh s}\,ds .         \tag{5}
\]
这里 Gaussian 的复平移给因子 \(e^{-zu}\)，再次由超指数尾保证绝对换序。特别 \(\widehat Q\) 与 \(d,\delta\) 无关。

## 三　任何固定竖带内只有有限个零点

取 \(z=\alpha+i\tau,\ |\alpha|\le A\)。令
\[
 \phi(s)=\kappa\cosh s-\tau s,\qquad
 s_0=\operatorname{arsinh}(\tau/\kappa),\qquad
 q=\kappa\cosh s_0=\sqrt{\kappa^2+\tau^2}.
\]
当 \(|\tau|\to\infty\)，一致有
\[
       D(\alpha+i\tau)=
         e^{-\alpha s_0+i\phi(s_0)+i\pi/4}
                   \sqrt{2\pi/q}\,(1+o(1)).                        \tag{6}
\]

为证此式，先把路径改成实段 \([-R,R]\) 加两端竖边及原来的两尾，\(R\) 充分大且超过 \(|s_0|+2\)。用固定的紧支光滑截断 \(\chi(s-s_0)\) 取出实驻点小邻域，\(\chi=1\) 在更小邻域。设 \(u=s-s_0\)，则
\[
 \frac{\phi(s)-\phi(s_0)}{q}
       =\cosh u-1+\frac{\tau}{q}(\sinh u-u).
\]
右侧在零处的二阶导为一，在一致小邻域内以带符号平方根化成 \(v^2/2\)，其中 \(dv/du=1\) 于零。因 \(|\tau/q|\le1\)，坐标变换及逆的各固定阶导数一致有界。取出 \(e^{-\alpha s_0+i\phi(s_0)}\) 后的振幅为一致光滑紧支族 \(B(v)\)，且 \(B(0)=1\)。于是该部分积分的余因子为
\[
       \int e^{iqv^2/2}B(v)\,dv
             =e^{i\pi/4}\sqrt{2\pi/q}\,(1+O(q^{-1})).
\]
例如先加 Gaussian 阻尼作 Fourier 反演再去阻尼，括号是
\((2\pi)^{-1}\int \widehat B(i\xi)e^{-i\xi^2/(2q)}\,d\xi\)。
四次分部使 \(\int \xi^2|\widehat B(i\xi)|\,d\xi\) 一致有界，即得余量。

其余实段上
\[
              |\phi'(s)|\ge c(|\tau|+\kappa\cosh s).
\]
这由 \(\phi'(s)=2\kappa\cosh((s+s_0)/2)\sinh((s-s_0)/2)\) 和 \(|s-s_0|\) 与零分离得到。令 \(R\) 再增大，使两端竖边和尾上 \(\kappa|\sinh s|>2|\tau|\)，那里也有同类界，右侧用 \(\cosh(\Re s)\)。将 \(e^{i\phi}\) 的导数除以 \(i\phi'\)，分部 \(n\) 次。新振幅的模至多
\[
           C_{n,A}\,e^{A|\Re s|}
                       (|\tau|+\kappa\cosh(\Re s))^{-n}.
\]
确实 \(\phi^{(j)}\) 对 \(j\ge2\) 都由分母一次幂控制，实截断的各阶导数有界，竖边处的振幅为解析的同一表达式，拐角的端项消掉。两尾的无穷端项由 \(K\) 衰减消去。在固定 \(\tau\) 下先令 \(R\to\infty\)，因竖边及尾上 \(|e^{i\phi}|\le e^{|\tau|\delta}\)，这些段在 \(n>A\) 时消失。剩下的实积分按 \(|s|=\log(2+|\tau|)\) 切开，绝对值至多
\[
                    C_{n,A}(1+|\tau|)^{A-n}\log(2+|\tau|).
\]
取 \(n>2A+3\) 即得 (6)，因为 \(e^{-\alpha s_0}\ge c_A(1+|\tau|)^{-A}\)。

综上，\(\widehat Q\) 在每一闭竖带内只有有限多个零点，且带内充分大的 \(|\tau|\) 有
\[
       |\widehat Q(\alpha+i\tau)|
             \ge c_A e^{-\tau^2/4}(1+|\tau|)^{-A-1/2}.               \tag{7}
\]

## 四　正负半线的 Laplace 商

固定 \(A>M\)，使两边 \(\Re z=\pm A\) 没有 \(\widehat Q\) 的零点。由上节可只按 \(\kappa,M\) 选取。令 \(g_\pm\) 为实轴上两半线的限制补零，单点取值无关。由 (4)
\[
                          F=Q*g_+=-Q*g_- .
\]
在 \(x<0\) 用第一个卷积，在 \(x>0\) 用第二个，(3) 给 \(|F(x)|\le C e^{-x^2/2}\)，因为参与积分的 \(x,v\) 异号，\((x-v)^2\ge x^2+v^2\)。故 \(\widehat F\) 整且在闭竖带内有界。商
\[
                          G(z)=\widehat F(z)/\widehat Q(z)
\]
在带内亚纯，极点只在第三节的有限集合内。右边线上 \(G=\widehat{g_+}\)，左边线上 \(G=-\widehat{g_-}\)，这些等式通过对应带权卷积的绝对积分成立。因此两边上 \(G\) 有界。

减去全部极点的主部之和，余下函数 \(G_0\) 在闭带上全纯且两边有界。由 (7) 它在带内至多 \(C e^{C|\tau|^2}\)。对 \(G_0(z)e^{-\epsilon z^4}\) 用矩形最大模原理，先令水平边趋于上下无穷，再令 \(\epsilon\downarrow0\)。确实带内 \(\Re z^4=\tau^4-6\alpha^2\tau^2+\alpha^4\) 在两端至少为 \(\tau^4/2\)，全带下界为 \(-8A^4\)。由此 \(G_0\) 在整个带内有界。

对任一实轴紧支光滑测试函数 \(\varphi\) 置 \(B_\varphi(z)=\int e^{zx}\varphi(x)\,dx\)。它在固定竖带内任意次多项式衰减。由两条边上的 Fourier 反演，
\[
  \int_{\mathbb R}g(x)\varphi(x)\,dx
     =\frac1{2\pi i}
       \left(\int_{A-i\infty}^{A+i\infty}
                     -\int_{-A-i\infty}^{-A+i\infty}\right)
                       G(z)B_\varphi(z)\,dz .
\]
刚证的带内界和减去的有限主部使水平边消失。留数定理给出右侧是有限个 \(B_\varphi^{(j)}(z_*)\) 的线性组合，其中 \(z_*\) 取遍带内 \(\widehat Q\) 的零点，\(0\le j<m_*\)，\(m_*\) 为相应零重数。因此 \(g\) 在实轴上按分布等于有限个 \(x^j e^{z_*x}\) 的组合。连续性与全纯性将等式传到原带。取
\[
                     P(w)=\prod_{z_*}(w+z_*^2)^{m_*}
\]
即得 (2)，无零点时空积为一。该引理只处理已得到 (1) 的函数，不从障碍物假设独立推出 (1)。本文为纸笔推导，未经 Lean 核验或外部同行评审。
