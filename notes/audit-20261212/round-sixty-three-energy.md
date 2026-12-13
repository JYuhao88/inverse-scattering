# 第六十三轮　用同一散射场的三个相位给出外域能量下界

[本轮报告](round-sixty-three.md) · [三相不等式及原生审稿](../../experiments/danus/signed-runs/round63-curl/164b1d564352d659.md) · [物理推论及原生审稿](../../experiments/danus/signed-runs/round63-physical/e0e4d7b3e7abb81c.md)

## 1　结论与可观测量

按 \(k>0\) 缩放全部长度至波数一，取实单位向量 \(d\)。设有界连通非空光滑声软体 \(D,O\) 有连通外域，入射均为 \(p=e^{id\cdot x}\)。以 \(D\) 为参考，写 \(X_D=\mathbb R^3\setminus\bar D\)，总场 \(U=p+s\)，出射修正 \(s(r\omega)\sim e^{ir}A(\omega)/r\)，法导 \(q=\partial_\nu U\)，\(\nu\) 指向流体，\(j=\Im(\bar s\nabla s)\)。假设全部方向的复远幅相同。令 \(G\) 为公共外域的无界分支，本文用**闭**填充体 \(K=\mathbb R^3\setminus G\)，\(Q=\operatorname{int}K\setminus\bar D\)。

对紧集 \(L\) 写 \(h_L(t)=\max_{x\in L}t\cdot x\)，取任意实单位 \(a\)，置
\[
\begin{split}
 B(a,L)={}&2\int_{S^2}h_L(\omega-a)|A(\omega)|^2\,dS_\omega-8\pi\Re A(d)\\
 &-\int_{\partial D}(x\cdot\nu)|q|^2\,dS
 +2\int_{\partial D}((a-d)\cdot x)\,[d\cdot\nu-\Im(\bar p q)]\,dS .
\end{split}
\]
任选正交规范标架 \(n_i\) 使 \(n_i\cdot d=1/\sqrt3\)，即把空间对角线转到 \(d\)。取 \(a_i=d-2n_i/\sqrt3\)，则 \(|a_i|=1,\ a_i\cdot d=1/3\)。记 \(\bar B(L)=\tfrac13\sum_i B(a_i,L)\)。三个 \(a_i\) 只用于改变积分中的相位，全部数据取自**同一次入射**。

记
\[
 c=\frac8{5^{4/3}},\quad V=|K|,\quad R=(3V/(4\pi))^{1/3},\quad
 X=\int_G|\nabla\min(1,|s|)|^2,\quad
 H(R)=\frac{4\pi}3\left(\frac{8R^2}{3\sqrt c}-\frac{4R}{3c}\right).
\]
同测必有
\[
 \bar B(K)\ \ge\ \frac23\int_Q|U|^2+\frac43\int_Q|s|^2+
 \underbrace{X+\frac{16V^2/9}{c R^2 X+4V/3}}_{\displaystyle\ge H(R)} .       \tag{1}
\]
其中 \(H\) 的主项正比于 \(V^{2/3}\)。当 \(R\ge3\) 时它超过同体积球的 \(4\pi R\)。很细长的填充体自身容量仍可能给更好估计。

**单侧检验。** 只用参考体定义
\[
 L_D=\left\{x:\int_{\partial D}\frac{|q(z)|}{4\pi |x-z|}\,dS_z\ge1\right\},
 \quad V_\pi=\frac{4\pi^4}3,\qquad R_0=\left(\frac{3(|D|+2.008V_\pi)}{4\pi}\right)^{1/3}.
\]
若 \(O\not\subset D\) 则
\[
                  \boxed{\bar B(L_D)>H(R_0)+28V_\pi/15.}                \tag{2}
\]
故反向弱不等式排除所有向外伸出的候选。若 \(|D|\le2.008V_\pi\)，还可排除所有真子体。这里需要参考体的正问题解，未从未知几何的远场直接重建 \(q\)。

## 2　三相的旋度估计

先只要求 \(K\) 紧、为内部的闭包、边界零测、体积正。设三个全空间局部 Lipschitz 复函数 \(v_i\) 在 \(K\) 上等于 \(e^{ib n_i\cdot x}\)，其中 \(b>0\)，\(n_i\) 是任意正交规范标架。它们有共同模 \(\rho=O(|x|^{-1})\) 并有有限外域 Dirichlet 能量。令
\[
 E=\tfrac13\sum_i\int_G|\nabla v_i|^2,\qquad X=\int_G|\nabla\min(1,\rho)|^2.
\]
则
\[
                (E-X)(cR^2X+4V/3)\ge \tfrac43 b^2 V^2.                 \tag{3}
\]
投影到复单位闭盘不增能量并保持 \(K\) 上的值，下文可设 \(\rho\le1\)。

令 \(\phi=(4\pi|\cdot|)^{-1}*1_K,\ g=\nabla\phi,\ P=D^2\phi\)。由 \(-\Delta\phi=1_K\) 和 Plancherel，\(\int|P|_F^2=V\)，因为相应的 Fourier 投影矩阵的 Frobenius 范数为一。在 \(K\) 上有 \(|P|_F^2\ge1/3\)，故 \(\int_G|P|_F^2\le2V/3\)。还有
\[
                            \|g\|_\infty\le R/5^{2/3}.
\]
对任一方向投影，以观测点为原点，正半球的有利核为 \(\cos\theta/(4\pi r^2)\)。固定体积时优先选取核最大的区域 \(r<L\sqrt{\cos\theta}\)，比较两个差集上的阈值即证最优性。此区域体积 \(4\pi L^3/15\)，核积分 \(L/5\)，得到上界。

写 \(j_i=\Im(\bar v_i\nabla v_i),\ Y_i=j_i/\rho\)，在零点置零。分解实虚部并用常值集上梯度几乎处处为零，有
\[
 |\nabla v_i|^2=|\nabla\rho|^2+|Y_i|^2,\quad
 \operatorname{curl}j_i=2\nabla\rho\times Y_i .
\]
后式可由局部平滑取分布极限。取 \(A_i=g\times n_i\)，则
\(\operatorname{curl} A_i=P n_i+1_K n_i\)。对 \(\int j_i\cdot\operatorname{curl} A_i\) 分部积分再求和。这里 \(A_i\in H^1_{\rm loc}\)，远处 \(A_i=O(|x|^{-2}),\ j_i\in L^2\)，径向截断误差消失。在 \(K\) 上 \(j_i=b n_i\)，左边合计 \(b\int_K(\operatorname{tr}P+3)=2bV\)，得
\[
  2bV=\sum_i\int_G Y_i\cdot[2A_i\times\nabla\rho-\rho P n_i].
\]
记 \(w=\nabla\rho\)。方括号内向量模平方之和，由 \(\operatorname{tr}P=0\) 于 \(G\)，为
\[
 4(|g|^2|w|^2+(g\cdot w)^2)+\rho^2|P|_F^2+4\rho\, w\cdot P g .
\]
末项为 \(\nabla(\rho^2)\cdot\nabla |g|^2\)，积分得 \(2\int_G(1-\rho^2)|P|_F^2\)。具体以 \((1-\rho^2-\epsilon)_+\) 乘大球截断测试 \(G\) 中的 \(\Delta|g|^2=2|P|_F^2\)。紧支集远离 \(K\)，依次令 \(\epsilon\downarrow0\) 和截断半径趋于无穷，使用 \(\nabla |g|^2\in L^2_{\rm loc}\) 与远处 \(P=O(|x|^{-3})\)。故括号的平方积分和至多为
\(8\|g\|_\infty^2 X+2\int_G|P|_F^2\le cR^2X+4V/3\)。再用 \(\sum_i\int_G|Y_i|^2=3(E-X)\) 及 Cauchy 得 (3)。当 \(b=2/\sqrt3\) 时，对 \(X+4V/(3cR^2)\) 和 \(E-X\) 用算术几何平均即得 \(E\ge H(R)\)。

## 3　回到真实双壁

Rellich 和唯一延拓给两总场在 \(G\) 相同，故 \(U=0\) 于 \(\partial G\)。该边界包含于两物理壁之并，每点都靠近实体内部。由此 \(K\) 满足上节的几何假设。把总场在 \(D\) 内补零，所得分布满足 \((\Delta+1)U=q\delta_{\partial D}\)。由全空间出射唯一性，延拓后的 \(U-p\) 为 \(q\) 的负出射单层势，故 \(\int_{\partial D}\bar p q=-4\pi A(d)\)。在 \(\partial G\) 上 \(|s|=1\)，给出 \(L_D\) 中势函数的边界下界。它连续、在无穷远趋于零且超调和，由最小值原理 \(K\subset L_D\)。

对每个 \(a\) 取
\[
 \psi(x)=\min_{z\in K}(a\cdot z+|x-z|).
\]
它全局 1-Lipschitz，在 \(K\) 等于 \(a\cdot x\)。在 \(G\) 的可微点有一个从上方相切的锥，故 \(|\nabla\psi|=1\) 几乎处处。远处 \(\psi(r\omega)=r-h_K(\omega-a)+O(r^{-1})\) 一致成立。对物理外域 \(X_D\) 用向量场
\[
 Z=2\Re[(x\cdot\nabla\bar s+\bar s+i\psi\bar s)\nabla s]-x(|\nabla s|^2-|s|^2).
\]
由散射方程和 \(\operatorname{div}j=0\)，有 \(\operatorname{div}Z=|\nabla(e^{-i\psi}s)|^2\)。在远球上
\[
 Z\cdot\omega=r|\partial_r s-is|^2-r|\nabla_{\tan}s|^2+
 2\Re(\bar s\partial_r s)+2(r-\psi)j\cdot\omega .
\]
切导为空间切导。由出射展开只末项积分有非零极限。在物理壁上 \(s=-p,\ \nabla s=q\nu-idp\)，故
\[
 Z\cdot\nu=(x\cdot\nu)|q|^2-2\Re(\bar p q)-2((a-d)\cdot x)j\cdot\nu .
\]
注意外域的内边界法向为 \(-\nu\)。取散度积分得
\[
                   B(a,K)=\int_{X_D}|\nabla(e^{-i\psi}s)|^2.           \tag{4}
\]
此处始终在光滑物理壁上积分，不曾在接触线对填充体假设光滑性。

在 \(Q\) 中，\(U\in H^1_0(Q)\)，因为两实分量向零截断后紧支，且梯度在零水平集几乎处处为零。记 \(M=\int_Q|U|^2,\ I=\int_Q\bar p U\)。用 \(U,x_j U\) 测试弱方程及分部积分得
\[
 \int_Q|\nabla U|^2=M,\qquad \int_Q\bar U\nabla U=0,\qquad
 \int_Q\bar p\nabla U=id I .
\]
所以 \(\int_Q j=d(|Q|-2\Re I)\)，\(\int_Q(|\nabla s|^2+|s|^2)=2M+2(|Q|-2\Re I)\)。每个 \(a_i\) 给 (4) 的室内贡献恰为 \(2M/3+4\int_Q|s|^2/3\)。

在 \(G\) 取 \(v_i=-e^{-i\psi_i}s\)，在整个 \(K\) 改用 \(v_i=e^{2i n_i\cdot x/\sqrt3}\)。两侧迹相符，从光滑物理壁局部延拓 \(s\)，跨侧点对沿线段取交界点比较，得到局部 Lipschitz。这里对 \(K\) 内的重新赋值只用于 (3)，并未替换 (4) 中 \(Q\) 的物理场。于是 (1) 成立。

若 \(O\not\subset D\)，光滑开域的正则开放性保证 \(Q\) 含一非空分支。两实相依外域延拓及入射在无穷远的振荡在该室独立。由[第 61 轮](round-sixty-one-volume.md)该室体积大于 \(2.008V_\pi\)，由[第 62 轮](round-sixty-two-energy.md)该室上 \(\int|s|^2>7V_\pi/5\)。故 \(R>R_0>3\)，\(H\) 在该段严格递增，由支撑函数单调性得到 (2)。对于真子体交换两方，差室位于 \(D\)，得到所述体积补充结论。没有对出射映射取逆，也没有设固定重数或两壁对称。
