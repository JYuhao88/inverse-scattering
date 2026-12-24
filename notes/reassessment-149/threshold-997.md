# 第 997 轮　任意角频的三维环核与临界对数项

[990 §4 的零角频核](meridian-proposal.md) · [993 的非临界平均](period-993.md) · [995 的自由带源](hull-995.md)

## 1　量词和归一

取 \(k=1\)。截面点 \(X=(x,y),Y=(x',y')\) 对应柱半径 \(\rho=R+x,\rho'=R+x'\)，第二坐标为轴向高度。置
\[
 d=|X-Y|,\quad p=\sqrt{\rho\rho'}/R,\quad
 S_R(s)=2R\sin(s/(2R)),\quad \tau=m/R .
\]
记 \(F_d(u)=e^{i\sqrt{d^2+u^2}}/\sqrt{d^2+u^2}\)。将三维场及其体源分别乘 \(\sqrt{\rho/R}\) 及 \(\sqrt{\rho'/R}\)，均按 \(f_m=(2\pi)^{-1}\int f(\varphi)e^{-im\varphi}d\varphi\) 取 Fourier 系数。对出射体势，第 m 系数的二维积分核为
\[
 K_{R,m}(X,Y)=\frac{p}{4\pi}\int_{-\pi R}^{\pi R}
       F_d(pS_R(s))e^{-i\tau s}\,ds .                              \tag{1}
\]
确实三维距离平方为 \(d^2+4\rho\rho'\sin^2(\varphi/2)\)。角卷积乘子是整圈积分，体积元与归一相乘给 \(\sqrt{\rho\rho'}\)，令 \(s=R\varphi\) 即得 (1)。无需任何方位对称。

定义只依赖 R,m 的复数及平面核差
\[
 C_{R,m}=\frac1{4\pi}\int_{-\pi R}^{\pi R} F_1(S_R(s))e^{-i\tau s}\,ds ,
 \qquad
 D_\tau(d)=\frac1{4\pi}\int_{\mathbb R}(F_d(s)-F_1(s))e^{-i\tau s}\,ds .
\]
在任意固定 \(|X|,|Y|\le B,d\ge d_0>0\) 上，\(R\to\infty\) 时有
\[
 \boxed{K_{R,m}=C_{R,m}+D_{m/R}(d)+o(1)}                               \tag{2}
\]
误差对**全体整数 m** 一致，可取 X,Y 的任意固定阶导数。\(D_\tau\) 及这些导数在该区上一致有界，连续依赖实 \(\tau\)。特别地，两个任意离对角点对的核值之差有与 m 无关的界。

令 \(\log^+ t=\max(0,\log t)\)，零的倒数记为正无穷。全体 m 上还有
\[
 C_{R,m}=\frac1{4\pi}\log^+\min\big(R^{2/3},\,|1-|m|/R|^{-1}\big)+O(1). \tag{3}
\]
若 \(m/R\to\lambda\in\mathbb R\)，则当 \(|\lambda|\ne1\)，\(K_{R,m}\to G_\lambda(d)\)，当 \(|\lambda|=1\)，\(K_{R,m}-C_{R,m}\to G_\lambda(d)\)，其中
\[
 G_\lambda(d)=
 \begin{cases}
 (i/4)H_0^{(1)}(\sqrt{1-\lambda^2}\,d),&|\lambda|<1,\\
 K_0(\sqrt{\lambda^2-1}\,d)/(2\pi),&|\lambda|>1,\\
 -\log d/(2\pi),&|\lambda|=1 .
 \end{cases}                                                        \tag{4}
\]
此处 \(K_0\) 为修正 Bessel 函数。临界处 \(\Re C_{R,m}\to+\infty\)，不允许把 (3) 的有界余项直接删成 \(o(1)\)。减去的是完整标量。

## 2　全频一致的空间分离

只写正半轴，另半轴把 \(\tau\) 换成 \(-\tau\)。在 \(0\le s\le\pi R\) 有 \(2s/\pi\le S_R(s)\le s\)。对 \(1\le s\le\pi R\)，写 S 为 \(S_R(s)\)，则
\[
 pF_d(pS)=e^{ipS}/S+O(s^{-2}),\qquad
 F_d(S)=e^{iS}/S+O(s^{-2}).
\]
这些估计也在 X,Y 的固定小复邻域成立，将 \(d^2\) 取坐标差平方之和的复化，\(\Re d^2\ge d_0^2/2\)，且 \(|p-1|\le C/R\)，故 \(|\Im p|S\) 有界。两份余项之差在固定 s 区间一致趋零，因而其积分为 \(o(1)\)，任乘实频率相位不改变估计。\(s\le1\) 的原式直接一致收敛。

对主项差，\(1\le s\le\epsilon R\) 上用 \(|e^{i(p-1)S}-1|/S\le C/R\)，得 \(O(\epsilon)\)。在 \(\epsilon R\le s\le\pi R\) 上用实相位 \(S-\tau s\)，二阶导绝对值为 \(S/(4R^2)\ge c_\epsilon/R\)。振幅 \((e^{i(p-1)S}-1)/S\) 的上界与总变差均为 \(O_\epsilon(R^{-1})\)。二阶导估计给 \(O_\epsilon(R^{-1/2})\)，与 \(\tau\) 无关。这里使用的估计可直接从单调相位导数得到。若 \(|\phi''|\ge b>0\)，删去 \(|\phi'|\le\sqrt b\) 的长度至多 \(2/\sqrt b\) 的区间，在余下两段各分部一次，界为 \(C(\|A\|_\infty+\operatorname{Var} A)/\sqrt b\)。先令 R 趋无穷再令 \(\epsilon\) 趋零，即可在 (1) 中把 p 换成一。

余下 \(F_d(S)-F_1(S)\) 在 \(s\ge1\) 受 \(C/s^2\) 控制，在固定 s 段趋于 \(F_d(s)-F_1(s)\)。因此延零到全实轴后为 \(L^1\) 收敛，给出 (2)。上述复邻域的一致性和 Cauchy 估计给所有固定阶空间导数。极限核差的绝对可积性也给实频率连续性。

## 3　临界量级与非临界标量

由 §2 的展开，\(4\pi C_{R,m}\) 与 \(J_R(\tau)+J_R(-\tau)\) 只差统一有界量，其中
\[
 J_R(\nu)=\int_1^{\pi R} e^{i(S_R(s)-\nu s)}\,\frac{ds}{S_R(s)}.
\]
令 \(B_R=R^{2/3}\)。在 \(B_R\le s\le\pi R\) 上按倍程 \([A,2A]\) 分段，末段截短。二阶导绝对值至少 \(cA/R^2\)，振幅上界及总变差至多 \(C/A\)，故每段不超过 \(CR/A^{3/2}\)。求和为 \(O(1)\)，无需排除驻相点。

令 \(\delta=|1-\nu|,T=\min(B_R,\delta^{-1})\)。当 \(T\ge1\)，在 \([1,T]\) 用
\[
 |S_R(s)-s|\le C s^3/R^2,\qquad |1/S_R(s)-1/s|\le C s/R^2
\]
及 \(\delta T\le1\) 得积分为 \(\log T+O(1)\)，因相位误差积分至多 \(C(\delta T+T^3/R^2)\)。当 \(T<B_R\)，有 \(\delta\ge R^{-2/3}\)，并且
\[
 1-S_R'(s)\le s^2/(8R^2)\le\delta/8\qquad (s\le B_R).
\]
在 \([\max(1,T),B_R]\) 上一阶导单调且绝对值至少 \(7\delta/8\)，故积分至多 \(C/(\delta\max(1,T))\le C\)。这也包括 \(T<1\)。于是 \(J_R(\nu)=\log^+ T+O(1)\)。在正负两半中至多一半有正的对数项，即得 (3)。

若 \(\nu\to\nu_*\ne1\)，固定充分小 \(\epsilon>0\) 后，在 \([A,\epsilon R]\) 上相位一阶导远离零，尾界 \(O_{\nu_*}(1/A)\)。余下 \([\epsilon R,\pi R]\) 用 §2 的二阶界得 \(O_\epsilon(R^{-1/2})\)。绝对可积的核余项另有 \(O(1/A)\) 尾界。因此当 \(|\lambda|\ne1\)，标量趋于
\[
 C_{R,m}\longrightarrow (4\pi)^{-1}\int_{\mathbb R}F_1(s)e^{-i\lambda s}\,ds,
\]
两端各自作为振荡积分收敛。结合 (2) 得相同的 \(F_d\) 公式。

## 4　二维支别和临界常数

对 \(\Re z>0\) 有
\[
 \int_{\mathbb R} \frac{e^{-z\sqrt{d^2+s^2}-i\lambda s}}{\sqrt{d^2+s^2}}\,ds
       =2 K_0\big(d\sqrt{z^2+\lambda^2}\big).
\]
正实 z 时令 \(s=d\sinh u\)，把积分线平移 \(i\arctan(\lambda/z)\)，由 [K 函数积分](https://dlmf.nist.gov/10.32.E9) 得到，竖边双指数衰减。再在右半平面解析延拓，根取正实部。非临界时令 \(z\to-i\) 沿 \(z=\epsilon-i\) 取极限，原振荡积分的尾界在乘单调阻尼后仍一致。根趋于正实数或 \(-i\sqrt{1-\lambda^2}\)，由 [连接公式](https://dlmf.nist.gov/10.27.E8) 得 (4) 前两行。此时
\[
 D_\lambda(d)=G_\lambda(d)-G_\lambda(1).
\]
由 \(D_\lambda\) 对实频率连续，取 \(|\lambda|\downarrow1\)，[零点小量展开](https://dlmf.nist.gov/10.31.E2) 给 \(D_{\pm1}(d)=-(2\pi)^{-1}\log d\)。这证明临界处的完整差值极限。

**用于外圈紧性。** 若体源 \(f_j\) 在固定紧带上有界于 \(L^1\)，在临界序列下，外侧一块固定正面积紧区的势有统一 \(L^2\) 界，则由 (2) 立刻有 \(|C_{R_j,m_j}\int f_j|=O(1)\)，从而 \(\int f_j\to0\)。若再有 \(f_j\) 弱收敛为测度 f，则可抽列使势在源带外局部一致趋于一个常数加 \(-(2\pi)^{-1}\int\log|X-Y|\,df(Y)\)。因 \(\int df=0\)，该极限在无穷远有界。这里没有要求常数本身为零，也没有为临界通道假设二维 Sommerfeld 条件。

本稿只处理固定紧集离对角和自由带体源，不给移动至轴上的全空间一致渐近。以上为纸笔推导。
