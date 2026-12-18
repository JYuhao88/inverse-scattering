# 第 120 轮　球面物理法导的任意实相都变号

[球场展开及通量约定](round-119-ball.md) · [两相球面矩阵](../supercritical-unit-ball-flux-gap.md)

## 1　一个正二次权

长度乘以波数 \(k\)，球半径记为 \(b\)，入射为 \(e^{id\cdot x}\)，其中 \(|d|=1\)。令
\[
 q(\omega)=\partial_r U_{B_b}(b\omega),\qquad
 \mu=-d\cdot\omega,\qquad
 \langle f\rangle=\frac1{4\pi}\int_{S^2}f\,dS .
\]
对轴对称函数，平均就是 \(\frac12\int_{-1}^1 f(\mu)\,d\mu\)。

**结论。** 只要
\[
                       2b^6+8b^4-27\ \ge\ 0,                         \tag{1}
\]
每个单位复数 \(\xi\) 的投影 \(\Re(\xi q)\) 均同时取严格正值和严格负值。特别地，\(b\ge5/4\) 全部满足，因而覆盖一阶球 Bessel 函数 \(j_1\) 的首个正零点至 \(5.77\) 及其后的整个半轴。去掉可能的零点后，复法导的相位不在任何闭半圆内。若 (1) 严格，则有处处严格正的实二次权 \(W\) 使 \(\langle Wq\rangle=0\)。

**证明。** 置 \(h_\ell=j_\ell+i y_\ell\)。在 \(P_\ell(d\cdot\omega)\) 前，法导的系数由球 Wronskian 给出
\[
 (2\ell+1)i^\ell
 \left(j_\ell'(b)-j_\ell(b)\frac{h_\ell'(b)}{h_\ell(b)}\right)
                 =\frac{(2\ell+1)i^{\ell-1}}{b^2 h_\ell(b)} .
\]
取 \(x=1/b,\ u=x^2,\ Q=b e^{ib} q\)。前三级 \(b h_\ell(b)\) 分别是
\[
       -i e^{ib},\quad -e^{ib}(1+ix),\quad
        i e^{ib}(1+3ix-3u).
\]
因 \(\mu\) 取了反号，球谐正交给
\[
   \langle Q\rangle=1,\qquad
   \langle \mu Q\rangle=\frac1{1+ix},\qquad
   \langle P_2(\mu)Q\rangle=\frac1{1+3ix-3u}.                         \tag{2}
\]
没有截断 \(q\) 的高角阶，测试函数对它们的积分精确为零。

设
\[
 D=1+3u+9u^2,\qquad r=\frac{1+u}{D},\qquad
 g=\frac{u(2+8u-27u^3)}{D^2}.
\]
代入 \(\mu^2=(1+2P_2(\mu))/3\) 得
\[
 \begin{aligned}
 \langle(\mu-r)^2 Q\rangle
   &=\frac{1+2/(1+3ix-3u)}3-\frac{2r}{1+ix}+r^2\\
   &=-g .
 \end{aligned}                                                       \tag{3}
\]
事实上虚部为 \(-2x/D+2rx/(1+u)=0\)，实部分子为
\((-1-u+3u^2)D+(1+u)^2=-u(2+8u-27u^3)\)。

由 (1) 有 \(g\ge0\)，故 \(W=(\mu-r)^2+g\) 非负且几乎处处严格正，并有 \(\langle WQ\rangle=0\)。若 \(\Re(\xi Q)\ge0\)，由连续性必恒零。但 (2) 前两项不共相，故没有这样的单位 \(\xi\)。同理排除非正，乘回常复因子即得结论。此证明也包括 \(g=0\) 的端点，没有断言 (1) 是变号的必要条件。

## 2　对积分误差的定量余量

在 \(b\ge4\) 时更有
\[
 \boxed{\quad
 \left\langle(\Re(\xi q))_\pm\right\rangle\ \ge\
                         \frac{3}{32 b^3}\qquad(|\xi|=1).\quad}       \tag{4}
\]
正、负部均取非负值。复数集 \(q(S^2)\) 的凸包含以原点为心、半径 \(3/(16 b^3)\) 的闭圆盘。

令 \(f=\Re((a+ic)Q),\ a^2+c^2=1\)，\(m_j=\langle\mu^j f\rangle\)，定义实对称矩阵
\[
      M=\begin{pmatrix}m_0&m_1\\m_1&m_2\end{pmatrix}.
\]
由 (2)、(3)，\(m_0=a,\ m_1=(a+cx)/(1+u)\)，且
\[
 \begin{split}
       -\det M&=g a^2+(m_1-r a)^2\\
          &=g a^2+\frac{u}{(1+u)^2}
                     \left(c+\frac{x(1+8u)}D a\right)^2 .
 \end{split}                                                         \tag{5}
\]
当 \(u\le1/16\) 时，\(D<5/4,\ g\ge u,\ (1+u)^{-2}\ge3/4\)，且 \(x(1+8u)/D\le3/8\)。用 \((c+t a)^2\ge c^2/2-t^2 a^2\)，得
\[
 -\det M\ge u\big((1-9/64)a^2+3c^2/8\big)\ge3u/8 .
\]
式 (2) 中三个复矩的模均不超过一，故 \(|m_j|\le1\) 对 \(j=0,1,2\) 成立，\(\|M\|_{\rm op}\le2\)。两个异号特征值的绝对值都至少 \(3u/16\)。各取一个实单位特征向量 \((v,w)\)，其二次型即 \(\langle (v+w\mu)^2 f\rangle\)。权的最大值至多二，平均 \(v^2+w^2/3\le1\)。前者给 \(\langle f_\pm\rangle\ge3u/32\)，后者给 \(\max f_\pm\ge3u/16\)。除以 \(b\) 并吸收常相位，便是 (4) 和凸包的每个支撑方向下界。

特别地，拉回同一单位球面后，若 \(\langle|\widetilde q-q|\rangle<3/(32b^3)\)，则每个单位实相仍有两种符号，均有正测度支撑。甚至只需对 (2) 所用的三个实测试 \(1,\mu,\mu^2\) 各有模小于上述值的复矩误差，因 \((|v|+|w|)^2\le2\)。原单位物理半径为 \(a_0\) 时，\(b=ka_0\)，物理法导等于此处法导乘 \(k\)，所以 (4) 的下界也乘 \(k\)。平移球心只多一个单位常相位。

这里只证明外球法导及其小误差数据的符号限制。没有直接排除任意夹层的本征法导，也没有把一般远幅误差换成壁上误差。前两节只用前三阶精确恒等式，无须数值证书。

## 3　任意大的球上一致的正负面积

结合[第 119 轮 §9 的前向和反足估计](round-119-ball.md#大球前向小帽和反足小帽)，还可去掉 (4) 在大半径时的损失。存在绝对 \(c>0\)，使 \(b\ge4\) 的每个单位实相 \(v=\Re(\xi q)\) 同时满足
\[
 \big\langle v_\pm\big\rangle\ge c,\qquad
 \big\langle 1_{\{v>c\}}\big\rangle\ge c,\qquad
 \big\langle 1_{\{v<-c\}}\big\rangle\ge c .                          \tag{6}
\]
这一节不指定数值常数。

由球壁的真实单层表示，\(A(e)=-b^2\langle q(\omega)e^{-ib e\cdot\omega}\rangle\)。因此
\[
 \langle |v|\rangle\ge
   \left|\big\langle v(\omega)e^{-ib d\cdot\omega}\big\rangle\right|
   =\frac{|\xi A(d)+\bar\xi\,\overline{A(-d)}|}{2b^2}
   \ge\frac{|A(d)|-|A(-d)|}{2b^2}.
\]
对充分大的 \(b\)，右端有绝对正下界，因前向虚部至少 \(c_0 b^2\)，反向为 \(O(b\log b)\)。又 \(|\langle v\rangle|\le1/b\) 由 (2)。正负部的平均各有绝对正下界，剩下的有界参数区间用 (4)。

最后 \(\langle |q|^2\rangle\le C\) 对全部 \(b\ge4\) 一致。由 §1 系数，其值是 \(\sum_{\ell\ge0}(2\ell+1)/(b^4 |h_\ell(b)|^2)\)。到 \(\lceil6b\rceil\) 用 \(|h_\ell(b)|\ge 1/b\)，其余用 \(|h_\ell(b)|\ge(2\ell-1)!!\,b^{-\ell-1}\)，所得尾项至多 \((2\ell+1)b^{-2}(eb/\ell)^{2\ell}\)。于是若 \(\langle v_+\rangle\ge c_1\)，在 \(v>c_1/2\) 的部分仍有至少 \(c_1/2\) 的积分，Cauchy 不等式给出正面积下界。负部同理，缩小常数即得 (6)。
