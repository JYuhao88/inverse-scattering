# 第 125 轮　单体容量界与真实源的角向分散

[第 45 轮光学定理稿](round-forty-five-optical.md) · [第 28 轮 Kato 不等式及双室体积](round-twenty-eight-balanced.md) · [本轮谱端点稿](round-125.md)

## 1　原题中只限制任一件的判据

设两件三维声软障碍物均为有界连通光滑域，外域各自连通，在相同实波数 \(k>0\) 和相同实单位方向的**一束**平面行波下，全观测方向复远场相同。若两件不同，则必有
\[
         k\min_i \operatorname{cap}(\overline D_i) >
                            \frac{147}{250}=0.588 .                  \tag{1}
\]
容量用核 \(1/|x|\)。无需直径界、容器、谱端点、对称、星形、包含或交角假设。下文改进第 45 轮的 \(117/200\)，主要变化是估计光学定理二次型时保留源中心的变化。数值改进有限，该方法本身也受径向核与总壁源下界限制。

### 输入和归一

无量纲化令 \(k=1\)，任选其中一件。沿用第 45 轮 §§1–3 的单体记号，在此复述所需输入。以 \(Y\) 表示总场的补零，\(p(y)=e^{id\cdot y}\)，\(q=\partial_\nu Y\) 取外侧，\(\mu=|q|\,dS/(4\pi),\ S=\mu(\partial D),\ s=1/S,\ \nu=\mu/S,\ \alpha=q/|q|\)。令 \(d\omega\) 为单位球面概率测度，
\[
 v(\omega)=\int e^{-i\omega\cdot y}\alpha(y)\,d\nu(y),\qquad
 x=S\|v\|_2^2=-\Im v(d),\qquad
 h(y)=s p(y)-i\int e^{i\omega\cdot y}v(\omega)\,d\omega .
\]
光学定理给上式及 \(0\le x\le1\)。总场为行波减去出射单层势，故 \(N*\mu\ge1\) 在填充体边界上，由超调和性在整个填充体成立。至少一个非空差域上的两实列产生正负两个 Dirichlet 试验，故填充体体积至少两倍半径 \(\pi\) 球的体积，因而 \(S\ge 2^{1/3}\pi>3.958\)。这一步对任选的真实单体壁源都成立。

用第 45 轮第一组径向球壳测度 \(\eta\)，半径分布为 \(\lambda\)。半径 \(0.3,0.5,\ldots,1.9\)，整数权
\[
  (3843,6165,7898,9252,10319,11097,10359,8146,93877)
\]
同除以各权乘 \(\operatorname{sinc}(r)\) 的和。以
\[
 \begin{split}
 a&=\int d\lambda,\qquad
 W(\omega,\theta)=\int\operatorname{sinc}(r|\omega-\theta|)\,d\lambda(r),\\
 m&=\int W(\omega,d)\,d\omega=\int\operatorname{sinc}^2 r\,d\lambda(r),
             \qquad w(\omega)=W(\omega,d)
 \end{split}
\]
记其总量、角核、常模及一列。该轮的[整数程序](../../experiments/optical_capacity.py)和[回执](../../experiments/devcloud/20261213T035328Z-05155176/run.log)给 \(a<1.61,\ W\ge0,\ C\le1.047\)，其中 \(C\) 为该轮 §3 的径向核上界。记
\[
       E_\nu=\iint |y-z|^{-1}\,d\nu(y)d\nu(z),\qquad
       T=\iint |h(y+u)|^2\,d\eta(u)d\nu(y).
\]
由该轮 (4)–(5) 的 Kato 配对和 Cauchy，
\[
  1/\operatorname{cap}(\bar D)\le E_\nu\le C+\sqrt{a T},
               \qquad  T\le a s^2+m s .                            \tag{2}
\]
先用 (2) 得 \(E_\nu<1.71\)。这只是对实际概率源的先验能量界，未假设待证的容量结论。

## 2　两种球面测度的损失

令 \(d\sigma_0=d\omega,\ d\sigma_1=w\,d\omega/m\)，记特征函数为 \(\phi_j(\xi)=\int e^{i\omega\cdot\xi}\,d\sigma_j\)。下证对 \(t=|\xi|>0\) 有
\[
      1-|\phi_0|^2\ge 0.306-0.116/t,\qquad
      1-|\phi_1|^2\ge 0.1875-0.07/t.                               \tag{3}
\]
均匀项 \(\phi_0=\operatorname{sinc} t\)。在 \(0<t\le2\) 用 \(1-\operatorname{sinc}^2 t\ge t^2/3-2t^4/45\)，由 \(\cos(2t)\) 的交错尾即得。该多项式足够，见 §4。\(t>2\) 直接用 \(|\phi_0|\le1/2\)。

对加权项，取球谐相对概率面积正交归一。\(W\) 在第 \(l\) 阶空间的特征值是
\[
    \lambda_l^*=\int j_l(r)^2\,d\lambda(r)\ge0,\qquad
                \sum_{l\ge0}(2l+1)\lambda_l^*=a .
\]
这是因为每层的核是 \(\exp(ir\omega\cdot n)\) 关于单位 \(n\) 的 Gram 核，平面波在该阶的乘子是 \(i^l j_l(r)\)，取平方并用 Parseval 即得。记 \(P=\lambda_1^*,\ Q=\lambda_2^*\)，本节用到
\[
 0.6660<m<0.6661,\quad 0.2445<P<0.2446,\quad 0.0376<Q<0.0377 .     \tag{4}
\]
由于 \(\int l(\omega) w(\omega)\,d\omega=\lambda_j^* l(d)\) 对任意 \(j\) 阶球谐 \(l\) 成立，\(\sigma_1\) 下 \(\omega\) 的协方差矩阵在轴向与横向的特征值依次为
\[
        (1+2Q/m)/3-(P/m)^2,\qquad (1-Q/m)/3 ,
\]
都超过 \(0.235\)。对独立同分布 \(\omega,\omega'\) 取 \(X=(\omega-\omega')\cdot \xi/2\)。\(0<t\le2\) 时
\[
      1-|\phi_1|^2=2\mathbb E\sin^2 X
           \ge 2(\sin t/t)^2\mathbb E X^2\ge 0.235\sin^2 t.
\]
在 \(0<t\le1\) 用 \(\sin^2t\ge t^2-t^4/3\) 及 §4 的多项式界。在 \(1\le t\le2\) 用 \(\sin t\ge\sin 1\ge5/6\) 即可。

当 \(t\ge2\)，从 \(w/m\) 减去 \(1+3(P/m)d\cdot\omega\)。由加法公式，残差的二范数至多
\[
   \frac{\sqrt{\sum_{l\ge2}(2l+1)(\lambda_l^*)^2}}m
        \le \frac{a-m-3P}{\sqrt5\,m}<0.145 .
\]
常数项的变换为实数，模至多 \(1/2\)，线性项的变换为纯虚数，模至多 \(3P/(2m)\)，因 \(\int|d\cdot\omega|\,d\omega=1/2\)。两者合成模小于 \(0.755\)，加回残差仍小于 \(0.9\)，这证明 (3)。

## 3　把两项都严格压到常模以下

令 \(A_j:L^2(\sigma_j)\to L^2(\nu)\)，
\[
           (A_j u)(y)=\int e^{i\omega\cdot y}u(\omega)\,d\sigma_j .
\]
核 \(A_j A_j^*\) 为 \(\phi_j(y-z)\)，所以
\[
 \|A_j\|^2\le\|A_j A_j^*\|_{\rm HS}
         =\left(\iint|\phi_j(y-z)|^2\,d\nu(y)d\nu(z)\right)^{1/2}.
\]
实际源的有限能量排除对角原子。由 (2)–(3)，
\[
    \|A_0\|^2\le\sqrt{1-0.306+0.116\cdot1.71},\qquad
    \|A_1\|^2\le\sqrt{1-0.1875+0.07\cdot1.71}.                      \tag{5}
\]
取 \(k_*=0.6435\)，则
\[
           P+(m-P)\|A_0\|^2<k_*,\qquad m\|A_1\|^2<k_* .             \tag{6}
\]

对每一中心 \(y\)，置 \(v_y(\omega)=e^{i\omega\cdot y}v(\omega)\)。二阶及更高的 \(\lambda_l^*\le(a-m-3P)/5<P\)。于是
\[
 \begin{split}
 \int |A_0 v(y+u)|^2\,d\eta(u)
    &=\langle W v_y,v_y\rangle_{L^2(\sigma_0)}\\
    &\le P\|v\|_2^2+(m-P)|A_0v(y)|^2 .
 \end{split}
\]
积分 \(y\) 后至多为 \(k_* s x\)。这里 \(A_0v\) 始终取积分给出的连续代表。

对混合项照第 45 轮写
\[
     c_y=\alpha(y)\overline{p(y)},\qquad
     b_y=m\,\overline{\alpha(y)}(A_1v)(y),\qquad
     B=\mathbb E_\nu b_y=\int w|v|^2\,d\omega .
\]
则 \(B\) 为实数，\(\mathbb E_\nu|b_y|^2\le m\|A_1\|^2 B\le k_* B\)。故
\[
 \mathbb E_\nu|b_y-k_*/2|^2\le k_*^2/4,\qquad
       \Im\mathbb E_\nu(c_y b_y)\le k_*(1-x)/2 ,
\]
其中 \(\Im\mathbb E_\nu c_y=-x\)。在 \(T\) 中混合项的符号为 \(+2s\Im\mathbb E_\nu(c_y b_y)\)。这给出
\[
   T\le a s^2+k_* s x+k_* s(1-x)=a s^2+k_*s .
\]
因此
\[
       \frac1{\operatorname{cap}(\bar D)}
       \le 1.047+\sqrt{1.61\left(\frac{1.61}{3.958^2}
                             +\frac{0.6435}{3.958}\right)}
       <\frac{250}{147}.
\]
这对同测对中每件分别成立，恢复尺度即得 (1)。

## 4　可复核范围

球谐展开可核对 [DLMF §10.60](https://dlmf.nist.gov/10.60) 的加法及平面波公式，角模递推见 [DLMF §10.51](https://dlmf.nist.gov/10.51)。本轮[精确有理数程序](../../experiments/optical_spread.py)对相同的半径与整数权，以正余弦交错尾夹出 \(j_0,j_1,j_2\)，核验 (4)、协方差和大参数余量。在小参数处，把两条待证差乘以 \(t\)，在相应区间等分 128 份后检查每份的全部 Bernstein 系数为正。最后检查 (5) 代入 (6) 及容量倒数的比较。此处 \(P+(m-P)\|A_0\|^2\) 在 \(0\le\|A_0\|^2\le1\) 时对 \(P,m\) 均不减，故可同时代入上界。

[远端运行回执](../../experiments/devcloud/20261215T210631Z-e0133af5/run.log)通过，[哈希](../../experiments/devcloud/20261215T210631Z-e0133af5/source-sha256)包括本轮脚本及第 45 轮原脚本。后者与[原回执](../../experiments/devcloud/20261213T035328Z-05155176/source-sha256)一致。本轮没有重证 Kato 分布不等式、光学定理及径向核的全部数值界。第 45 轮 [OpticalCapacity](../../InverseScattering/OpticalCapacity.lean) 核验了前驱的若干实代数步骤。新算子估计是纸笔推导，数值证书用 Python 有理数，不属于 Lean 核验。§§1–3 与程序已作独立 AI 反查，未获外部评审。

同一证明可用于第 45 轮已经合法拼成单支、没有分支重数损失的情形，仍须逐条满足其 §§1–3 的输入。特别当该轮 \(P=\varnothing\) 时，(1) 的下界也适用于全体闭体交集。没有把这条推论直接用于有未消除口袋的交集，也未对多支求和时的额外模长作新的估计。
