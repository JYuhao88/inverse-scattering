# 第 1398 轮　保留掠射能量使细柱加权强制性对全部半径成立

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [薄柱压力稿](pressure-1398.md)

## 一　结论和归一

沿用薄柱压力稿第六节的 \(k=1\) 缩放。**任意合法真件 D 若被一根半径小于绝对常数的直柱包含，且入射方向平行于柱轴，则对原题任意合法对手唯一。** 无总长、纵向形状、曲率、隐藏室及对手横径限制。一般 k 时半径条件乘 k。证明只用同测对所必有的一点及沿轴导数零。核心为下述全半径强制性。非平行入射则得到与总长无关的加权真压力界。

记 \(G(x)=e^{i|x|}/(4\pi|x|),\ c_*=(4\pi)^{-1}\)，\(x=(x',z),y=(y',t)\)。令 \(a\downarrow0,\ D_a=\log(1/a)\)。给定 \(p=(p',0)\)，\(r=|p'|\ge\pi/2\)，令
\[
 J(x,y)=G(p-y)\cos z+\partial_{p_z}G(p-y)\sin z,\qquad
 B(x,y)=\frac{m(t)}{m(z)}[G(x-y)-J(x,y)] .
\]
有界 r 可直接用压力稿第六节。对 \(L=\log r\ge2\)，令
\[
 A(z)=\sqrt{r^2+z^2},\quad s(z)=\log(A(z)/r),\quad
 w(z)=\left(\frac{1+2s(z)}{L+s(z)}\right)^{1/4},\qquad
 m(z)=\sqrt{A(z)}(1+z^2/r^4)^{1/4}w(z).                          \tag{1}
\]
此处 L 只记半径对数，不指轴长。取任何紧支于 \(|x'|\le a\) 的复 \(H^{-1}(\mathbb R^3)\) 分布 \(\eta\)，令 \(\lambda\) 为向轴的投影，第一槽共轭，一维 Fourier 采用酉归一。置
\[
 \ell(\xi)=\log^+\frac1{\min(|\xi-1|,|\xi+1|)},\quad
 H_0=\|\eta\|_{H^{-1}}^2,\qquad
 E=H_0+c_*\int\ell(\xi)|\hat\lambda(\xi)|^2\,d\xi .
\]
则 a 充分小时对 \(L\ge2\) 有统一的
\[
                           \Re\langle\eta,B\eta\rangle\ge c E .       \tag{2}
\]
有界半径采用 (1) 时也可由压力稿第七节的同样证明得到，因为在任意固定 \(2\le L\le L_0\) 上 w 正且上下有界，\(|w'/w|\le C/A\)，并在下文 (3) 保留第二项。故以下只须对 \(a\to0,L\to\infty,E=1\) 的任意列证明统一严格正下界。可先用光滑紧支分布。一般情形支集固定时光滑逼近，允许管径先加倍，轴投影 Fourier 在有界频段一致收敛。

压力稿第三节把 \(\Re G\) 中正定的 \(f(z)=c_*\cos z\,(2/\sqrt\pi)\int_0^1 e^{-u^2z^2}\,du\) 舍去。保留它，得到
\[
 \Re\langle\eta,G\eta\rangle
             \ge \tfrac12 H_0+c_*\int\ell|\hat\lambda|^2 .           \tag{3}
\]
确实 \(f\) 卷积的乘子为
\(c_*\sum_{\epsilon=\pm1}\int_0^1 e^{-(\xi-\epsilon)^2/(4u^2)}du/u\)，每个奇点附近为 \(c_*\log(1/|\xi-\epsilon|)+O(1)\)。有限频段的负余项为 \(O(H_0/D_a)\)，因为横截面截断 \(\chi\) 满足 \(\|\chi\|_{H^1}^2\le C/D_a\)，测试 \(\chi(x')h(z)\) 给
\[
                   \|\lambda\|_{H^{-1}(\mathbb R)}^2\le C H_0/D_a.
\]
压力稿第三节的实核余项可先压到 \(H_0/4\) 即够。下文将同时用
\(\ell_*=\ell+(1+\xi^2)^{-1}\) 及 \(\int\ell_*|\hat\lambda|^2\le c_*^{-1}+o(1)\)。

## 二　按轴向尺度读取两个频段

取非负 \(\varphi\in C_c^\infty((-1,1))\)，使 \(\sum_{j\in\mathbb Z}\varphi(s-j)=1\)，故 \(\int\varphi=1\)。令 \(N=\lfloor L\rfloor\)，
\[
 \varphi_j(z)=\varphi(\log(|z|/r)-j),\quad 1\le j\le N,
\quad \varphi_0=\sum_{j\le0}\varphi(\log(|z|/r)-j),\quad
 \varphi_\infty=1-\sum_{j=0}^N\varphi_j .
\]
零号在原点附近等于一。记 \(T_j=r e^j\)，中间各段满足 \(|z|\asymp T_j\)。取 \(\epsilon,\sigma\in\{-1,1\}\)，定义
\[
 \begin{split}
 a_{\epsilon,\sigma,j}
    &=\sqrt{L+j}\int_{\sigma z>0}\lambda(z)
            e^{i\epsilon z}\varphi_j(z)\frac{dz}{\sqrt{|z|}},\\
 b_{\epsilon,j}
    &=\sqrt{2j}\int_{\epsilon z>0}\lambda(z)
            e^{i\sqrt{r^2+z^2}}\varphi_j(z)\frac{dz}{\sqrt{|z|}} .
 \end{split}                                                       \tag{4}
\]
读数为分布配对。它们的平方和有绝对界。若只取内部指标
\(\mathcal I=\{j:\delta L\le j\le(1-\delta)L\}\)，\(0<\delta<1/4\) 固定，则有锐一些的
\[
 \sum_{\epsilon,\sigma,j\in\mathcal I}|a_{\epsilon,\sigma,j}|^2
       +\sum_{\epsilon,j\in\mathcal I}|b_{\epsilon,j}|^2
                        \le \int\ell_*|\hat\lambda|^2+o_\delta(1).   \tag{5}
\]
仅 j 受 \(\mathcal I\) 限制。对全体 j 的粗界允许在两行的振幅上乘以任意在 \(z/T_j\) 坐标各阶一致有界的光滑因子。

**证明。** 取 (4) 对应的不含前置平方根的测试 \(P_j\)，写 d 为 \(L+j\) 或 \(2j\)。通过共轭取内积时相位可以同时变号，不影响下述对称频率估计。有
\[
        \left\|\left(\sqrt{d/\ell_*}-1\right)\widehat P_j\right\|_2
                                                      \le C/d .      \tag{6}
\]
第一行以 \(z/T_j\) 缩放后是调制的光滑紧支振幅，Fourier 质量在离相应载频约 \(T_j^{-1}=e^{-d}\) 的尺度。第二行调去 \(e^{i|z|}\) 后，缩放相位是
\(\rho(\sqrt{u^2+e^{-2j}}+|u|)^{-1}\)，其中 \(u=z/T_j\)，
\(\rho=T_j e^{-2j}=r e^{-j}\ge1\)。括号的倒数在振幅支撑上所有固定阶导数有界，一阶导数绝对值有正下界。若 v 表示离相应载频的距离，则 \(v<c e^{-2j}\) 时 Fourier 模至多 \(C_M\sqrt{T_j}\rho^{-M}\)，而 \(v>C e^{-2j}\) 时至多 \(C_M\sqrt{T_j}(T_j v)^{-M}\)，由分部即得。第一行也有同样界，取 \(\rho=1\) 及尺度 \(e^{-d}\)。故
\[
      \int_{|\ell-d|>h}(1+\xi^2)|\widehat P_j|^2\,d\xi\le C e^{-c h}
                            \qquad (h\ge0).
\]
具体地，离载频小于 \(e^{-d-h}\) 的积分由长度乘上界平方，远于 \(e^{-d+h}\) 的积分由分部界。另一载频附近的小区间也由分部界，因为在该处相位导数有常数倍 \(T_j\) 的下界。对 \(|\ell-d|\le d/2\) 用均值估计，其余用 \(1/\ell_*\le 1+\xi^2\)，得 (6)。

在 \(\ell_*\) 加权配对的对偶合成算子中，(6) 允许把每一列 \(\sqrt{d/\ell_*}\widehat P_j\) 换成 \(\widehat P_j\)，误差的算子范数至多列误差的平方和开方，为全段 \(O(1)\)、内部 \(o_\delta(1)\)。未加权的合成在全段由支撑有限重叠有界。内部同一相位、同号的合成范数至多一，因
\[
      \int\left|\sum c_j\varphi(s-j)\right|^2 ds\le\sum |c_j|^2 .
\]
不同号的支撑不交，同号而不同相位的内积矩阵只有同指标或相邻指标可能非零，模均为 \(o_\delta(1)\)，因缩放后相位导数至少为常数乘 \(e^{\delta L}\)，高阶导数有对应上界，用上述分部即可。这证明 (5) 及粗界。对零号的光滑振幅，载波为 \(e^{\pm iz}\)，尺度 r，归一 \(r^{-1/2}\) 时同样的 (6) 给配对为 \(O(L^{-1/2})\)。

## 三　差核的全部可留项

记
\[
 g_j=[(L+j)2j]^{-1/4},\qquad h_j=(2j)^{1/4}(L+j)^{-3/4}.
\]
本节证明
\[
\begin{split}
 c_*^{-1}\langle\eta,(B-G)\eta\rangle
  ={}&\sum_{\epsilon,\sigma}
      \sum_{j,k\in\mathcal I}
      g_j\overline{a_{\epsilon,\sigma,j}}\,
       \big[\mathbf1_{j<k} h_k a_{\epsilon,\epsilon,k}
                                 -g_k b_{\epsilon,k}\big]\\
   &\hspace{16mm}+O(\delta^{1/4})+o_\delta(1).                         \tag{7}
\end{split}
\]
\(O\) 常数与 \(\delta\) 无关，\(o_\delta\) 先让 L 及 \(D_a\) 趋于无穷。注意第一项只在较远的源端留下，第二项不分先后。

先列出用于舍项的界。差核中 \((m(t)/m(z)-1)G(x-y)\) 的近对角部分以尺度 \(0<\gamma<1/4\) 平滑切去，配对代价 \(C\gamma H_0\)，同压力稿第六节。因 \(|m'/m|\le C/A\)，两槽各至多一阶的混合导数由 \(C|x-y|^{-2}\) 控制。其余一切核在 \(|x'|,|y'|\le1/4\) 只要自身及两槽各至多一阶导数受轴向有界二范数算子的非负核控制，代价为 \(O_\gamma(1/D_a)\)。这是压力稿第三节横向截断、两槽分部及 Cauchy 不等式。特别可舍去
\(C_\gamma/\max(A(z),A(t))\) 控制的误差，用 \(A^{-1/2}\) 作 Schur 权。下述分段均为在光滑分割后逐点估导数，不对硬切指标求导。最后先令 \(D_a,L\) 趋于无穷，再令 \(\gamma\downarrow0\)。

按 \(\varphi_0,\varphi_j,\varphi_\infty\) 分两槽。称零号和中间段的并为有限段，\(\infty\) 为尾段。设有限段接收、有限段发送。对于带权 G 减 G 的远对角部分，逐段保留下列核，含相应的分割因子，
\[
         c_*\frac{e^{-i\epsilon z}}{m(z)}
                       \frac{m(t)e^{i|t|}}{|t|},
       \qquad 0\le j<k\le N,\quad \epsilon=\operatorname{sgn}t .       \tag{8}
\]
核中 j 对应接收，k 对应发送。其余误差受上段 Schur 核控制。确实，若 \(|t|\) 大于 \(r+|z|\) 的充分大固定倍，G 的平面主项余量连指定导数为 \(O(A(z)/t^2)\)，因 \(|x'-y'|\le1/2\)，见压力稿 (21)。又
\(m(t)/m(z)\le C A(t)/A(z)\) 在此有限段成立，由 (1) 直接比较。故乘权后仍为 \(O(1/|t|)\)，被减的 G 同样。若 \(|t|\le C(r+|z|)\) 则权比有界，距离小于 \(A(z)/2\) 时用对数导数消去逆距奇性，其余用距离下界，均为 \(O_\gamma(A(z)^{-1})\)。互相重叠的相邻指标使 (8) 与严格远段分界有差时，两尺度可比，所多取或少取的主项也只有此量级。分割函数及导数一致有界。

减去的 J 在有限发送段内保留
\[
            c_*\frac{e^{-i\epsilon z}}{m(z)}
                       \frac{m(t)e^{i\sqrt{r^2+t^2}}}{|t|},
       \qquad 1\le k\le N,\quad \epsilon=\operatorname{sgn}t .         \tag{9}
\]
这里对接收段暂不加限制。说明误差。J 总是两支 \(e^{\pm iz}/m(z)\) 乘以仅依赖 y 的系数。对于 \(|t|\asymp T_k\)，纯标量发送项替换后的差及其 y 一阶导数至多
\[
                      C\frac{m(t)}{A(t)}\frac r{A(t)} .
\]
这是将 \(G(p-y)\) 中的 \(|p'-y'|\) 换成 r 所付出的相位误差 \(O(r/A(t))\)，分母和轴导替换的误差不更大。注意轴导主乘子是 \(-i\epsilon\)。零号发送端全部舍去，其系数及 y 一阶导数至多 \(C m(t)/A(t)\)。这些发送误差沿 t 的二范数有绝对界，因为 \(w\le C\)，有额外的 \(r/A(t)\) 衰减。乘横向截断测试 \(\eta\) 得 \(O(1/\sqrt{D_a})\)。接收端与 \(\lambda\) 的配对有绝对界，详见下面的求和。

**有限段求和。** 第 j 个中间段上 \(m(z)/\sqrt{|z|}\) 等于
\(w_j=(2j/(L+j))^{1/4}\) 乘以在 \(z/T_j\) 坐标各阶一致有界、且倒数也有相同界的因子。该因子在内部指标上一致趋于一，任一固定正阶导数也趋于零，由 (1) 代入即得。故 (8)(9) 中读到的接收、第一发送、第二发送量，分别是 (4) 的对应量乘
\[
                \frac1{w_j\sqrt{L+j}}=g_j,\qquad
                \frac{w_j}{\sqrt{L+j}}=h_j,\qquad
                \frac{w_j}{\sqrt{2j}}=g_j
\]
并允许上述光滑因子。它们的绝对值逐段求和有界，因为第二节的平方和有界且
\(\sum(g_j^2+h_j^2)\le C\)。去掉内部指标后，剩余指标的权平方和至多 \(C\sqrt\delta+o(1)\)，故各槽的绝对值和损失至多 \(C\delta^{1/4}+o(1)\)。内部指标的额外光滑因子均可换成一，误差由第二节同一估计为 \(o_\delta(1)\)。具体只需固定有限多阶的分部，故因子与一之差可在那些阶的范数下抽出统一的 \(o_\delta(1)\)。零号接收的 \(1/m(z)\) 在 z/r 坐标下为 \(L^{1/4}r^{-1/2}\) 乘光滑有界因子，故相应读数 \(O(L^{-1/4})\)。尾段接收的 \(\varphi_\infty/m\) 及其一阶导数的二范数为 \(O(1)\)，由 \(|z|\gtrsim r^2,\ m(z)\asymp |z|/r\) 即得，因此与任一轴向载波相乘后的配对为 \(O(D_a^{-1/2})\)。这也证明 (9) 估计所需的接收界。

**含尾段的其余配对。** 尾段接收而有限段发送时，J 已处理，带权 G 减 G 由 \(|t|\le C A(z)\) 的同一 Schur 估计处理。两槽均为尾段时，若 \(|t|\le 4(r+|z|)\)，J 的加权大小连同导数至多 \(C/A(z)\)，G 差同前。否则将 G 和 J 的共同平面主项消去，余量至多
\[
   C\left(\frac1{|t|}+\frac{A(z)+r^2}{A(z)|t|}\right)\le C'/|t|,
\]
包含指定导数，见压力稿 (21) 的远端展开及尾段权的线性增长。

最后考虑有限段接收而尾段发送。可在带权 G 减 G 中保留 (8) 主核，此时 k 指尾段，不作 \(j<k\) 之外的追加截断。为核对，当 \(|t|\) 大于 \(r+|z|\) 的大固定倍时，平面主项余量乘权后至多
\[
              C\frac{A(z)}{r\,m(z)|t|}\le C'/|t|,
\]
因为 \(A(z)\le C r^2\) 时 \(\sqrt{A(z)}/(r w(z))\le C\)。后一式可分 \(s(z)\ge L/2\) 及其余两段直接验证。可比半径时 \(A(z)\asymp |t|\asymp r^2\)，所加主项及原差均受 Schur 核控制。J 仍可换成 (9)，发送误差及导数至多 \(C/|t|\)，二范数有界。于是必须把保留的两主项合在一起，发送因子为
\[
       \frac{\varphi_\infty(t)m(t)}{|t|}
             \left(e^{i|t|}-e^{i\sqrt{r^2+t^2}}\right).
\]
它和一阶导数至多 \(Cr/|t|\)，在 \(|t|\gtrsim r^2\) 上二范数为 \(O(1)\)。分开两符号半轴后，与 \(\lambda\) 的配对均为 \(O(D_a^{-1/2})\)，接收因子总配对有界。没有在这一无限段单独对两个不衰减的调制作二范数估计。至此仅有限段的两项留下，(7) 得证。

## 四　带余量的离散不等式

在 (7) 中固定 \(\epsilon\)，将读数在 \(\mathcal I\) 外置零。令
\[
 X_j=(a_{\epsilon,\epsilon,j}+a_{\epsilon,-\epsilon,j})/\sqrt2,\qquad
 Y_j=(a_{\epsilon,\epsilon,j}-a_{\epsilon,-\epsilon,j})/\sqrt2,
 \qquad F_k=\sum_{j\le k}g_jX_j,\qquad b_j=b_{\epsilon,j}.
\]
以 \(F_0=0\) 起始。则相应实部为
\[
 \Re\sum_{k=1}^N\overline{F_{k-1}}h_k(X_k+Y_k)
                   -\sqrt2\Re\left(\overline{F_N}\sum_{k=1}^N g_k b_k\right).
                                                                    \tag{10}
\]
记 \(I_L=\sum g_j^2,\ J_L=\sum h_j^2,\ K_L=\sum g_jh_j\)，
\(\rho_j=h_j/g_j=\sqrt{2j/(L+j)}\) 递增至 \(1+o(1)\)。Riemann 和给
\[
 \begin{split}
 I_L&\to I=\int_0^1\frac{du}{\sqrt{2u(1+u)}}=\sqrt2\,\operatorname{arsinh}1,\\
 J_L&\to J=\int_0^1\frac{\sqrt{2u}\,du}{(1+u)^{3/2}}=2I-2,
 \qquad K_L\to K=\log2 .
 \end{split}
\]
首项在零端有可积的平方根奇性，截去 \(u<\delta\) 的和及积分都为 \(O(\sqrt\delta)\)。精确保留三角形的次序给
\[
 \Re\sum_k\overline{F_{k-1}} h_k X_k
   =\tfrac12\rho_N|F_N|^2
     -\tfrac12\sum_{k<N}(\rho_{k+1}-\rho_k)|F_k|^2
     -\tfrac12\sum_k g_k h_k|X_k|^2 .
\]
由 \(|F_k|^2\le(\sum_{j\le k}g_j^2)\|X\|_2^2\)，两个负项的绝对值和至多
\(\tfrac12(\rho_N I_L-K_L+1/L)\|X\|_2^2\)。对 (10) 中 Y 与 b 两项以 \(\theta=9/10\) 使用 Young 不等式，损失合计至多
\[
       \theta(\|Y\|_2^2+\|b\|_2^2)
       +\frac{I_LJ_L}{4\theta}\|X\|_2^2+\frac{I_L}{2\theta}|F_N|^2 .
\]
和正端点项合并后 X 的总损失系数上极限至多
\[
                \frac{I-K}2+\frac{I J}{4\theta}
                   +\frac I2\big(I/\theta-1\big)_+ <\frac 9{10}.
\]
只要用 \(I<1.3,\ K>0.65,\ J<0.6\) 即可。故 (10) 对充分大 L 不小于
\(-\tfrac9{10}(\|X\|_2^2+\|Y\|_2^2+\|b\|_2^2)\)。将两种 \(\epsilon\) 合在一起，联用 (5)(7) 和 (3)，得到
\[
 \Re\langle\eta,B\eta\rangle
   \ge \tfrac12 H_0+\tfrac1{10}c_*\int\ell|\hat\lambda|^2
                                  -C\delta^{1/4}-o_\delta(1).
\]
这里 \(\int(\ell_*-\ell)|\hat\lambda|^2=O(1/D_a)\)。因 E 已归一为一，先沿列取下极限再送 \(\delta\downarrow0\) 即得到 (2)。上述论证不需要 L 与 \(D_a\) 的比有界。

## 五　回到纯束

若 D 与任意合法不同 O 同测，取压力稿第六节的公开支持点，原点平移后 \(U(p)=U_z(p)=0\)，且 \(r\ge\pi/2\)。\(P\) 记同一入射波，记 \(d\mu=q\,dS\) 为 D 的真压力，令 \(\eta=\mu/m\)。由 D 上的零迹及 \(p\) 的两式，
\[
            (B\eta)(x)=\frac{P(x)-P(p)(\cos z+i(d\cdot n)\sin z)}{m(z)}
                         \qquad(x\in\partial D).                     \tag{11}
\]
若 \(d=\pm n\)，右端恒零。(2) 及有界 r 时的压力稿第六节使 \(\eta=0\)，从而真场等于纯束，违背 D 的零迹。证明了第一节的轴向唯一性。没有使用同测两件的嵌套关系。

一般入射时，(1) 有
\[
        \|1/m\|_{L^2(\mathbb R)}^2\le C(1+L),\qquad
        \left\|m(t)r/(r+|t|)^2\right\|_{L^2(\mathbb R)}\le C .
\]
首式在零号段代价 \(O(\sqrt L)\)，中间各段至多 \(C\sqrt{(L+j)/j}\)，尾段有界。第二式由 \(w\le C\) 和压力稿第七节得到。因此用横向截断将 (11) 右端延到全空间，\(H^1\) 范数至多 \(C\sqrt{\log(2+r)/D_a}\)。配对并用 (2) 得
\[
              \boxed{\displaystyle
                 \|\mu/m\|_{H^{-1}}\le C\sqrt{\log(2+r)/D_a}.}       \tag{12}
\]
对 \(\pi/2\le r<e^2\) 取压力稿第六节权。还可令 \(p\) 为 O 的最大柱半径点，此时轴向仍切于壁，故 (11)(12) 成立。若另在支撑点使用横向切向导数，沿用压力稿 (24) 得
\(\beta\le C\sqrt{\log(2+r)}/D_a\)，此处不需再假设 \(\log(2+r)\le c_2D_a\)。本稿未单用该不等式判定任意非轴向入射。
