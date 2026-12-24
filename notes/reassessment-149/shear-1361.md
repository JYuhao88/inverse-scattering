# 第 1361 轮　固定对的转动应力与两侧旋量权差

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [角矩散度](normal-1360.md) · [平移应力修正](stress-1361.md)

## 一　判据

设 \(I\Subset O\)，I 关于原点严格星形，沿用[平移稿第一节](stress-1361.md)的 \(R,r,n,l,\gamma,z,B,W,\chi,M\) 及其对 \(\chi\) 的全部条件。令
\[
 Z=(d\times x)/R,\qquad \rho=|d\times x|,\qquad
 w=Z\cdot\nu,\qquad \Lambda=\max(1,\max_{\bar O}r/R).
\]
取实 Lipschitz 函数 \(a(\rho)\)，在 \([0,R]\) 上为零，且
\[
                    |a'|\le (4R\Lambda^{5/4})^{-1}.                 \tag{1}
\]
记 \(D_* =0\) 于 \(\chi=0\)，其余外壁上置
\[
 D_* =|1-e^{-\chi}|\,|\gamma|(1-M)
                [lB+l^{-1/4}(W+w^2)] .
\]
\(g_i,g_o\) 分别满足[平移稿](stress-1361.md)中壳、外域的梯度条件（包括其内球推广），\(g_o=0\) 于充分远处。若存在实常向量 u 和常数 \(C>0\) 使
\[
 \begin{array}{ll}
 (B+W+w^2)/\gamma+2g_i z\le C\gamma+u\cdot\nu
                                                     &\text{于内壁},\\
 D_*+2(g_i-g_o)z+a(\rho)w\ge C\gamma+u\cdot\nu
                                                     &\text{于外壁},
 \end{array}                                                        \tag{2}
\]
则每个 \(k>0\) 均排除该 d 的单束同测。

## 二　转动项的代价

反设同测，沿用 \(U=e^{ikd\cdot x}+V,\ q=\partial_\nu U\)。除了 \(d^\perp\) 的两正交单位方向导数 \(f_1,f_2\)，增加一份出射标量
\[
                       f_3=Z\cdot\nabla U=Z\cdot\nabla V .
\]
它是绕 d 旋转的无穷小生成元作用在 V 上再除以 R，故保持 Helmholtz 方程和出射条件，亦可直接旋转源积分求导。三列壁值模方和为 \((W+w^2)|q|^2\)。

对每列标量 f 在壳内 \(r>R\) 有
\[
       -\operatorname{div}(e^{-H/4}J_f)\ge e^{-H/4}|f|^2/(4r),
       \qquad H=\log_+l.
\]
事实上[角矩散度第二节](normal-1360.md)取 \(m=\xi=0\)，第一和为
\(\sum_{j\ge0}Q^j(A_j-A_{j+1})/4\)，第二和的下一指标吸收全部负项，且 \(A_0=|f|^2\)。定义实应力张量
\[
 T=2\Re(\nabla U\otimes\nabla\bar U)
                   +(k^2|U|^2-|\nabla U|^2)\operatorname{Id}.
\]
它对称、逐行无散，真壁上 \(T\nu=|q|^2\nu\)。只在壳内加流 \(a(\rho)TZ\)。因 \(DZ\) 反对称且 \(Z\cdot\nabla\rho=0\)，在其非零导数区
\[
 \operatorname{div}(aTZ)=2a'\Re(\partial_\rho U\,\bar f_3)
       \le |a'|\sum_{j=1}^3|f_j|^2
       \le \frac{e^{-H/4}}{4r}\sum_{j=1}^3|f_j|^2.
\]
此处 \(\rho>R\)，\(\nabla\rho\in d^\perp\)。在其余区散度零。故三列标量流加新流仍散度非正。旋量流仍乘二，只用[平移稿第二节](stress-1361.md)的修正。分别积分，得到 (2) 外壁左项乘 \(|q|^2\) 的积分至多为内壁左项乘 \(|q|^2\) 的积分。内壁 \(a=0\)。另一方面在壳中取 \(X=Cn+u,\ A=C/r\) 的 Rellich 恒等式，右端为 \(2C\int r^{-1}|\nabla U-n\partial_r U|^2>0\)，与 (2) 矛盾。

## 三　沿同一射线反复升降的差值

给出一个只用一份 Lipschitz 延伸的充分条件。为此取有界 \(\chi\)，选 \(L>R\) 包围 O，取
\[
  0\le 2\beta\le R^{-1}\min(1,7e^{-\sup\chi}/8),\qquad
  b=\beta\min((r-R)_+,L-R),\qquad T_0=\beta(L-R).
\]
给定实常数 t 和全空间实函数 f，使其 Lipschitz 常数至多 \(2\beta\)，在 \(r\le R\) 和 \(r\ge L\) 均为 t。取
\[
       g_i=b+t-T_0+(f-t)/2,\qquad
       g_o=b-T_0-(f-t)/2 .
\]
两梯度在过渡带均落在以 \(\beta n\) 为心、半径 \(\beta\) 的球内，故 \(|\nabla g|^2\le 2\beta\partial_r g\)，带外梯度零。外壁所需的差恰为 f，内壁 \(g_i=t-T_0\)。只须在两闭区和外壁指定满足相同两点 Lipschitz 界的数据，再用 \(\inf_y(f(y)+2\beta|x-y|)\) 延伸。取 \(t=T_0\) 时无内壁代价，差值非负但允许多次升降。取 \(t=0\) 时允许变号，必须计入内壁 \(-2T_0 z\)。

这个代价不能仅以出射性为由舍去。若 \(V=e^{ikr}A(n)/r+O(r^{-2})\)，则旋量首项为 \(ik e^{ikr} A(n)(\Sigma(n)-1)c/r\)，在负特征空间，故
\[
    \lim_{r\to\infty}\int_{|x|=r} S\cdot n
                =-2k^2\int_{S^2}(1-n\cdot d)|A(n)|^2\,dn<0.
\]
严格性用散射非零和远幅连续性。在远球上乘正的常数会给错误方向的通量，用上面的有限截断避免了这一点。

## 四　相反方位的折回

以下检验 (2) 确实能穿过平移稿在固定中心无法处理的折回。取 \(d=e_3,\ u=Cd,\ g_i=g_o=0\)。内件满足[1360 式 (1)](normal-1360.md)，将其中常数加倍作为 C 即可，因内壁 \(w^2\le W\)。

以 \(\eta,\theta\) 为极角、方位角参数，在赤道上两个不同经度 \(\theta_i\) 附近各取互不交的小矩形。外壁参数为
\[
     x=NR e^{s(\eta,\theta)}n(\eta,\Phi),\qquad
     \Phi=\theta+\epsilon F((\theta-\theta_i)/\epsilon)
                          G((\eta-\pi/2)/\epsilon)
\]
（各矩形外取 \(\Phi=\theta\)）。\(F,G\) 光滑紧支在 \((-1,1)\)，\(\|F\|_\infty<1,\ \min F'<-1,\ 0\le G\le1\)，G 在零附近为一。取矩形半宽 \(3\epsilon\)，在各矩形上 \(s=s_i+c_i(\theta-\theta_i)\)，\(c_1=1,c_2=-1\)。取 \(s_1=0,s_2=\log 3\)，在略大邻域光滑截断，极点附近为零。取 \(\epsilon\) 充分小。

这是嵌入球面。固定极角时，变动后的方位仍落在原矩形内，在其中半径严格单调，故无重合。两参数导数线性无关，因方位导数有非零径向分量而极角导数有非零极向分量；矩形外是径向图。把角扰动系数变到零给出避开原点的同伦，故围住原点。充分大 N 时严格包含 I。矩形内按 \((e_r,e_\eta,e_\phi)\) 写外法向，正比于
\[
        (\sin\eta\,\Phi_\theta,\ c_i\sin\eta\,\Phi_\eta,\ -c_i).
\]
故矩形内 \(w/N\) 的符号相反，绝对值一致离零。两个矩形的 \(\rho/(NR)\) 分别落在 1 和 3 的互不交小闭邻域内。在赤道上 \(z=0\)，存在 \(\gamma>0\) 任意接近零的点。固定 N 时，在这些点足够接近零后，原角矩条件强制 \(\chi=0\)，任何平移稿的 \(2(g_i-g_o)z\) 都为零，无法达到 \(C(\gamma+z)>0\)。

取光滑 A 紧支于正半轴，在上述两个闭邻域分别取符号与 w 一致的充分大常数，使 \(a=N^{-1}A(\rho/(NR))\) 在两矩形均有 \(aw\ge2C\)。因 \(\Lambda=O(N)\) 且 \(|a'|=O(1/(N^2R))\)，充分大 N 时 (1) 成立。在矩形外 \(\gamma\ge\delta>0\)，按固定形状选光滑外侧权 \(\chi\)，在矩形外有统一正下界，在 \(\gamma\le\delta/2\) 处为零。用薄领延拓、整体乘小常数再按 N 缩放即可，非零处的角矩条件对充分大 N 一致成立。

矩形外 \(D_*\ge c[lB+l^{-1/4}(W+w^2)]\) 且 \(l\asymp N\)。由[1360 第四节](normal-1360.md)的 \(y\le B+\sqrt{2BW}\)，一半下界足以支付 \(C y\)。在 a 非零处 \(|n\times d|\) 一致离零，故 \(B+W\) 也一致离零，因 \(W=0,\ B=0\) 迫使 \(n=-d\)。另一半下界至少为 \(c' N^{-1/4}(1+w^2)\)，可支付 \(|aw|\le \|A\|_\infty |w|/N\)。故 (2) 全壁成立。此例只区分两份固定中心的点态判据，不主张充分放大后的障碍物无法由其他尺度估计排除。
