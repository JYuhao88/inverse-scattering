# 第 1541 轮　保留前向实部和口袋代价的光学估计

[固定对](overlap-1541.md) · [第 45 轮径向核](../audit-20261212/round-forty-five-optical.md) · [第 126 轮角算子](../audit-20261212/round-126-optical.md) · [Danus 原稿](../../experiments/danus/signed-runs/round1541-pockets/proposal.json)

沿用[固定对第三节](overlap-1541.md)的 \(K,P,\mu=|q|,Y,f\)，\(S=\mu(\mathbb R^3)\ge4.97,\ c\le2/3\)。只需该稿中给出的 (3)、\(Y=p-G_{\rm out}*q,\ f\ge|Y|\)、P 外取等、\(\Im\int Y\,d\bar q=0\)、\(\mu\) 的 Newton 势连续。这里证明
\[
 \boxed{\displaystyle
                \int f\,d\mu+0.432\,\Re\int p\,d\bar q\le5.4 .}     \tag{5}
\]
第一个正项控制两份真实口袋场的交叉项，第二项与屏蔽能量中的同一前向读数合并。丢弃任一项都会损失下文的定量消元。

## 一　真实光学角算子

记 \(q=S\alpha_0\nu_0,\ \nu_0=\mu/S,\ s=1/S\le0.202\)，其中 \(|\alpha_0|=1\)。以下 \(d\omega\) 表示球面概率测度。置
\[
 v(\omega)=\int e^{-i\omega\cdot y}\alpha_0(y)d\nu_0(y),\quad
 v(d)=b-i x,\qquad H_v(y)=\int e^{i\omega\cdot y}v(\omega)d\omega .
\]
由 \(\Im\int Y\,d\bar q=0\) 与 sinc 核的平面波平均，
\(x=S\|v\|_2^2\in[0,1]\)，而 \(Sb=\Re\int p\,d\bar q\)。
令 \(h=sp-iH_v,\ N(r)=1/r,\ J_0(r)=|\cos r|/r\)。于是
\[
                       |Y|/S\le J_0*\nu_0+|h| .                   \tag{6}
\]

使用[第 45 轮第三组密度](../../experiments/optical_density.py)定义的非负旋转不变测度 \(\eta\)，径向推送 \(\lambda\) 支于 \([0.1,2.2]\)，\(\int\operatorname{sinc}r\,d\lambda=1\)。记
\[
\begin{split}
 a&=\int d\lambda\le1.687,\quad m=\int\operatorname{sinc}^2r\,d\lambda\le0.648,
 \qquad d\eta\le0.801\,dx/(4\pi),\\
 W(\omega,\theta)&=\int\operatorname{sinc}(r|\omega-\theta|)\,d\lambda(r)\ge0,\\
 g(t)&=\int_{r>t}\frac{\sin(r-t)}{rt}\,d\lambda(r),\qquad
                         N-g+\eta*J_0\le1.040 .
\end{split}                                                       \tag{7}
\]
数值证据见[本轮审计](audit-1541.md)。W 行和为 m，故在每个 y，
\(\int|H_v(y+z)|^2d\eta(z)\le m\|v\|_2^2\)，因为把 v 乘单位模平移因子后即为 W 的二次型，用 \(2|ab|\le|a|^2+|b|^2\)。

在 \(L^2(\nu_0)\) 取核
\[
 L(y,y')=\bar p(y)p(y')\int e^{i\omega\cdot(y-y')}
                                       W(\omega,d)d\omega/m .
\]
它是秩一正交投影的概率平均，\(m>0\)。取 \(u=\langle1,L1\rangle\in[0,1]\)，内积第一格共轭。则 \(\|L1-u\|^2\le u(1-u)\)。置 \(c_0=\alpha_0\bar p\)，均值 \(b-i x\)。展开平方并以 \(\eta\) 的 Fourier 变换读出交叉项，得
\[
\begin{split}
 T&=\iint |h(y+z)|^2d\eta(z)d\nu_0(y)
        \le as^2+ms x+2sm\Im\langle1,Lc_0\rangle \\
  &\le as^2+ms\left((1-2u)x+
                 2\sqrt{u(1-u)(1-b^2-x^2)}\right)\\
  &\le as^2+ms\sqrt{1-b^2}
   \le as^2+ms(13-5b)/12 .                                       \tag{8}
\end{split}
\]
第二行将两列都减去均值再用 Cauchy，第三行用 \((1-2u,2\sqrt{u(1-u)})\) 为单位向量，再取 \(\sqrt{1-b^2}\) 在 \(5/13\) 的切线。此步不要求角密度有特殊谱隙。

## 二　正源比较和漏入 P 的成本

由 (7) 的径向导数跳跃与原点归一，
\[
   g\ge0,\quad(\Delta+1)g=4\pi(\eta-\delta_0),\qquad
                         f+g*\mu\le\eta*f .                       \tag{9}
\]
最后用非负核卷积 (3)。可先平滑，再用 \(g-N\) 有连续有界延拓及 Newton 势连续性取极限。设 \(Q=N*\nu_0,\ M=\sup f/S<\infty\)。有
\[
             f/S\le s+Q+N*({\bf1}_P f/S)/(4\pi)
                          \le s+Q+2M/9.                           \tag{10}
\]
P 外由单层表示，P 内将左边减第一上界是次调和函数且边界非正。最后用 \(|P|\le(4\pi/3)(2/3)^3\) 并按层取同心球。

每一平移 \(\eta\) 落入 P 的量不超过 \(0.801(2/3)^3/3<0.08\)。对 (9) 除 S，加 \((N-g)*\nu_0\)，用
\(f/S\le J_0*\nu_0+|h|+M{\bf1}_P\)，得到
\[
           Q+f/S\le1.040+a s+\sqrt{a m s}+0.08M .
\]
和 (10) 相加，取上确界得
\((2-2/9-0.08)M\le1.040+2.687s+\sqrt{1.687\cdot0.648s}\)，
故 \(M<1.22\)。在 P 内再由 (10) 及
\((1-|\cos r|)/r\le2/\pi\) 得
\[
                  f/S\le J_0*\nu_0+s+0.91 .                       \tag{11}
\]
余弦不等式在半 π 以内用凹性，之后用分子至多一。

## 三　相同荷的加权平均

此时保留 (9) 中的 f。除 S 加 \((N-g)*\nu_0\) 后对 \(\nu_0\) 平均，利用 \(\int Qd\nu_0\ge1/c\ge1.5\)。在 P 内用 (11)，其余用 (6) 及 Cauchy。记
\(\delta=\iint{\bf1}_P(y+z)d\eta(z)d\nu_0(y)\le0.08\)。则
\[
 1.5+\int f\,d\mu/S^2\le1.040+\delta(s+0.91)+\sqrt{(a-\delta)T}
       \le1.040+\delta(s+0.91)+(a-\delta)/6.4+1.6T .
\]
用 (8)，乘 \(S^2\)。此时 \(\delta\) 系数非负，代上界即有
\[
          \int f\,d\mu+0.432 Sb
               \le -0.136 S^2+1.204 S+2.7 \le 5.4 .
\]
这证明 (5)。最后一式可单用 \((S-4.43)^2\ge0\) 和 \(S\ge0\) 检查。
