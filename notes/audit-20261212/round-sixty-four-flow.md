# 第六十四轮　直接估计相位流，给出容量之外的显式正下界

[第 63 轮紧性论证](round-sixty-three-gap.md) · [提案](../../experiments/danus/signed-runs/round64-flow/proposal.json) · [文字审稿](../../experiments/danus/signed-runs/round64-flow/verification.json) · [网关记录](../../experiments/danus/signed-runs/round64-flow/receipt.json)

**证据。** 这是独立的纸笔证明。审稿文字给出 correct，但原生网关 HTTP 500，未签发事实编号。[Lean4](../../InverseScattering/RadialCurrent.lean)只验证几项代数。相比上轮，本节在正体积情形给出显式数值，并把严格损失定位于截断后的相位流。上轮允许零体积而有局部容量的结论仍有独立价值。

## 1　任意中心与任意正体积紧集

先以 \(k\) 乘长度，以下波数一。紧集 \(K\subset\mathbb R^3\)，体积 \(V>0\)，\(G=K^c\)。全空间局部 Lipschitz 复函数 \(s\) 在 \(G\) 中满足 Helmholtz 方程，在 \(K\) 上等于 \(-e^{id\cdot x}\)，\(|d|=1\) 实，且 \(s=O(|x|^{-1})\)。对任意 \(y\) 令 \(r=|x-y|\)。把 \(-e^{-ir}s\) 投影到复单位闭盘得 \(v\)，记
\[
 f=|v|,\quad X=\int|\nabla f|^2,\quad B=\int f^6,\quad
 T=\Im(\bar v\nabla v)/f,\quad Y^2=\int_G |T|^2.
\]
在 \(f=0\) 取 \(T=0\)。设 \(E=\int_G|\nabla(e^{-ir}s)|^2<\infty\)，则
\[
 E\ge X+Y^2,\qquad X\ge4\pi C(K)
\]
其中 \(C\) 为以球半径归一的牛顿容量。投影不增梯度能量，实模和相位梯度正交分解，\(f\) 在 \(K\) 上为一，常值集上梯度几乎处处为零。容量测试可先截大球，用 \(L^6\) 尾控制误差，再乘 \(1+\epsilon\) 和光滑化。

若 \(|K\cap B(z,L)|\ge m>0\)，置
\[
 a=\sqrt{\frac m{6\pi L}},\qquad
 M=2L+\frac{64L(B-V)}{3m},\qquad \lambda=\frac a{2M}.
\]
则
\[
 \boxed{Y\ge\min\left\{\frac{ma\lambda^{1/3}}{30M^2\sqrt X},
 \frac{m}{16L(32\sqrt X+\sqrt B/(2L))}\right\}.}                       \tag{1}
\]
这里 \(0<\lambda<1/2\)，因为 \(M\ge2L,\ a\le\sqrt{2/9}L\)。\(X,B\) 只取决于 \(|s|\)。不需要先假设 \(X\) 接近容量。

## 2　近中心的柱向测试

设 \(|z-y|+L\le M\)。取 \(e=\nabla r,\ t=d\cdot e,\ w=x-y,\ u=d\cdot w,\ w_0=w-ud,\ \rho=|w_0|\)。令
\[
 D=(\rho^2+\lambda^2u^2)^{1/2},\quad A=\frac{d\times w}{D},\quad
 \operatorname{curl} A=\frac{(\rho^2+2\lambda^2u^2)d+\lambda^2u w_0}{D^3}.
\]
有 \(|A|\le1,\ |\operatorname{curl}A|\le2/D\)。后式来自 \(h=\lambda^2u^2/D^2\) 时 \((1+h)^2+\lambda^2 h(1-h)\le4\)。关键在于
\[
 (d-e)\cdot\operatorname{curl}A
 =\frac{(1-t)[\rho^2-\lambda^2 t(1-t)r^2]}{D^3}
 \ge\frac{7(1-t)\rho^2}{8D^3}\ge0 .
\]
当 \(t\ge0\) 时用 \(t/(1+t)\le1/2\)，当 \(t<0\) 时直接成立。在 \(B(z,L)\) 中 \(\rho\ge a\) 处，\(D^2\le5\rho^2/4,\ 1-t\ge\rho^2/(2M^2)\)，故下界至少为 \(3a/(10M^2)\)。被去掉的圆柱部分体积至多 \(2\pi La^2=m/3\)，得到
\[
 \int_K(d-e)\cdot\operatorname{curl}A\ge ma/(5M^2).
\]

流 \(j=\Im(\bar v\nabla v)=fT\) 满足分布恒等式 \(\operatorname{curl} j=2\nabla f\times T\)，由实虚分量局部光滑化及零点集梯度性质得到。\(K\) 上 \(j=d-e\) 几乎处处。因此
\[
 \int_K(d-e)\cdot\operatorname{curl}A
 =\int_G(2 A\times\nabla f-f\operatorname{curl}A)\cdot T .
\]
在中心附近流局部有界，内截断误差 \(O(\epsilon^2)\)。远端截断误差受 \(C\|T\|_{L^2(G)}\|f\|_{L^6(r>N)}\) 控制。由等体积椭球，\(1/D^2\) 的对称递减重排为 \(\lambda^{-2/3}r^{-2}\)。先对紧支截断使用 Hardy–Littlewood 重排、三维 Hardy 和 Pólya–Szegő 不等式，再取极限，得
\[
                   \int f^2/D^2\le4\lambda^{-2/3}X .
\]
故上式右端至多为 \(6\lambda^{-1/3}\sqrt X Y\)，得到 (1) 的第一项。

## 3　远中心的球壳测试

否则 \(r_1=|z-y|-L>M-2L\ge0\)。令 \(\eta(r)\) 在 \(r\le r_1\) 为零，在下一段长 \(2L\) 的区间线性增到一，再保持一。取
\[
 h(t)=\min(t^4,32(1-t)),\qquad P(t)=\int_0^t 2u h(u)\,du,\qquad
 F(t)=t^2h(t)-P(t)\quad (0\le t\le1).
\]
则 \(P(1)\ge(31/32)^6/3>1/4,\ F(1)<0,\ F(t)\le2t^6/3\)。最后一项用 \(h(t)/t^4\) 不增，故 \(P(t)\ge t^2h(t)/3\)。

在 \(G\) 内用 \(\eta h(f)\) 测试 \(\operatorname{div}\Im(\bar s\nabla s)=0\)。先截大球再把 \(h(f)\) 换成 \((h(f)-\epsilon)_+\)，紧支远离 \(K\)。依次取极限，外截断误差由衰减、\(h(f)\le f^4,\ T\in L^2(G)\) 控制。仅在 \(f<1\) 上需要流值 \(f^2e+fT\)。注意 \(F'=t^2 h'\)。在全空间对 \(F(f)\) 的径向导数分部积分，\(\operatorname{div} e=2/r\)，得到
\[
           \int P(f)\eta'-\int(2/r)\eta F(f)=-\int_G fT\cdot\nabla(\eta h(f)).
\]
全空间项包括 \(K\)。这里 \(h(1)=0,\ \nabla f=0\) 几乎处处于 \(K\)，但 \(F(1)\ne0\)。右端绝对值至多为 \(Y(32\sqrt X+\sqrt B/(2L))\)。由于整球 \(B(z,L)\) 都在上升段，左端至少为
\[
              \frac{m}{8L}-\frac{4(B-V)}{3r_1}\ge\frac{m}{16L}.
\]
这给出 (1) 的第二项。

## 4　显式常数与原题

若 \(V\ge 2.008\cdot4\pi^4/3>260,\ X\le16\pi\)，锐 Sobolev 不等式给 \(B\le X^3/[27(\pi/2)^4]<800\)。取 \(\phi=(4\pi|\cdot|)^{-1}*1_K\)，则
\[
 V^2=\left(\int\nabla f\cdot\nabla\phi\right)^2\le X\int_K\phi .
\]
故某个 \(z\in K\) 处 \(\int_K|x-z|^{-1}dx\ge V/4\)。若 \(b=|K\cap B(z,10)|\le80\)，按球重排内段，该积分至多为
\[
 2\pi(3b/(4\pi))^{2/3}+(V-b)/10
 \le2\pi(60/\pi)^{2/3}-8+V/10<39+V/10<V/4 .
\]
中间用到函数在 \(b\le80\) 递增。故取 \(L=10,m=80\)，有 \(a>3/5,\ M\le1460<1500,\ \lambda>1/5000,\ \lambda^{1/3}>1/18,\ \sqrt X<8\)。两项均给 \(Y>4\cdot10^{-9}\)，从而
\[
                        E>4\pi C(K)+16\cdot10^{-18}.
\]

本地推论如下。对不同同测体，把公共外域上的物理散射修正向闭填充体 \(K\) 内延拓为负入射，前提由[第 63 轮第 5 节](round-sixty-three-gap.md)逐项检查，体积条件由[第 61 轮](round-sixty-one-volume.md)保证。若 \(X>16\pi\) 直接用 \(E\ge X\)。否则用上述数值和等容容量不等式。任取一方的实际外域 \(X_D\) 及修正 \(s_D\)，有
\[
 \inf_y\frac1{4\pi}\int_{X_D}|\nabla(e^{-i|x-y|}s_D)|^2
                  > \pi(2.008)^{1/3}+10^{-18}.
\]
这是绝对尺度的极小改进，不能指望用普通浮点数在该阈值附近作可靠判定。其主要作用是指出正间隙源于真实相位流。没有证明两壁矩阵在任何几何上都具备所需符号。
