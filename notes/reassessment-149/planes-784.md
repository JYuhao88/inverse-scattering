# 第 784 轮　从一个球到整张平面的两种相反权重

[径向通量及端点](radial-777.md) · [双源核](flux-650.md) · [球谐单调性](scale-642.md) · [去相位的体能量](tail-648.md)

## 一　结论

设 \(V\) 在半径 \(R>0\) 的闭球以外及球面附近为光滑出射 Helmholtz 解，\(kR\ge1\)，球心为零。令
\[
 M=\int_{\partial B_R}|V|^2,\quad r=|x|,\quad n=x/r,\quad B=e^{-ikr}V .
\]
对任意单位向量 \(e\) 和 \(t\ge8R\)，在平面 \(\Pi=\{e\cdot x=t\}\) 上置 \(\mu=t/r\)。则
\[
 \begin{split}
 \int_\Pi\mu |V|^2 &\le 3M,\\
 \int_\Pi \mu^{-1}|\nabla B|^2/k^2
            &\le186(R/t)^2 M\le 3M,\\
 \int_\Pi \mu^{-1}|\partial_e V|^2/k^2 &\le12M .                      \tag{1}
 \end{split}
\]
这里梯度是空间全梯度。第二行的反权在平面远端增长。把 \(\partial_e V\) 当另一出射场只用第一行不能得到第三行。在远离内件的球外完全不要求内件的几何。以下给自足的降阶步骤。

## 二　球到平面，保留一阶矩

先取 \(3R/2\le s\le2R\)，\(U\) 是 \(V\) 或关于球心的任一无穷小旋转作用在 \(V\) 上。在 \(R\) 与 \(s\) 之间用径向截断，把 \(V\) 表成光滑紧内源的出射势；取旋转时用同一截断。写
\[
 L(U)(x)=\int\Phi_y(x)\frac{v_y-(n\cdot v_y)n}{1+n\cdot v_y}\,d\lambda_U(y),
 \quad v_y=(x-y)/|x-y|,
 \quad \Phi_y=\frac{e^{ik|x-y|}}{4\pi|x-y|},
\]
\(\lambda_U\) 是截断场的 \((-\Delta-k^2)\) 源。这里 \(L\) 是复切向量，两分量按 Hermitian 范数平方相加，即 650 两种编码一阶矩的平方平均。

用 777 的 \(\rho=1,\ Q=r^2/s^2-1\) 于 \(r\ge s\)。所有源严格在内球，收敛由 \(Q|\zeta_y|^2\le (r^2-s^2)/(r+\sqrt{r^2-s^2})^2<1\) 得。散度非正。在内球上 \(Q=0\)，径向通量为 \(|U|^2-|L(U)|^2\le|U|^2\)。在 \(B_N\cap\{e\cdot x<t\}\) 去掉内球，\(N>t\)。外球部分径向通量非负。平面部分 \(q=Q\ge15,\ \tau^2=r^2/t^2-1\le(q-15)/16\)。取
\[
 a_0=|U|,\qquad a_j=(q-1)^{1/2}q^{(j-1)/2}|L_j^\pm|,\quad j\ge1 .
\]
按 650 §四，每列通量除以 \(\mu\) 至少为
\(\sum_{j\ge0}a_j^2-2\sum_{j\ge0}\lambda_j a_j a_{j+1}\)，
\[
    \lambda_0=\tau/\sqrt{q-1},\qquad
    \lambda_{j\ge1}=\tau\sqrt q/(q-1)\le q/[4(q-1)]<1/3.
\]
第一系数不更大。余下至少三分之一平方和。取两列平均、分片光滑域散度积分，再令 \(N\to\infty\)，得
\[
   \int_\Pi\mu\big(|U|^2+(Q-1)|L(U)|^2\big)
                   \le3\int_{\partial B_s}|U|^2 .                    \tag{2}
\]
外球项只丢掉，无需在无穷端对矩产生一致的收敛半径。

## 三　径向一阶差由转动矩给出

对每个固定 \(r\)，把 \(L(V)(rn)\) 视作单位球面上的切向量场。则
\[
           \operatorname{div}_{S^2} L(V)=(ikr-1)V-r\partial_r V .     \tag{3}
\]
确实令 \(r_y=|x-y|,\ c=n\cdot v_y,\ \zeta=(v_y-cn)/(1+c)\) 为实向量。由 650 的切导公式取迹，\(\operatorname{div}_{S^2}\zeta=r/r_y-1\)，也可由 \(D_hv_y=(r/r_y)(h-(v_y\cdot h)v_y)\) 对单位球切向 \(h\) 直接微分。又 \(\nabla_{S^2}\Phi_y\cdot\zeta=r(ik-1/r_y)(1-c)\Phi_y\)。相加积分正是 (3)。

对反对称矩阵 \(A\) 写 \(W_A=(Ax)\cdot\nabla\)，\(W_j\) 对应三个坐标轴的单位角速度。径向截断与旋转交换，换元给
\[
       L(W_A V)=W_A L(V)-A L(V).
\]
在 \(n\) 点取正交切向量 \(u_1,u_2\)，令 \(A_i=u_i n^T-nu_i^T\)，则 \(A_i n=u_i\)，\(u_i\cdot A_iL=0\)。两个角速度 \(n\times u_i\) 正交归一。于是在该点
\[
   |\operatorname{div}_{S^2}L(V)|^2
    =\left|\sum_{i=1}^2 u_i\cdot L(W_{A_i}V)\right|^2
      \le2\sum_{j=1}^3|L(W_j V)|^2 .
\]
每点先固定矩阵，未对变动标架求导。结合 (3) 和三转动的切向平方和，
\[
 r^2|\nabla B|^2
 \le 2|V|^2+4\sum_j|L(W_j V)|^2+\sum_j|W_j V|^2.                     \tag{4}
\]

## 四　对同一球面取界

球面积分随半径不增，由 642 §二的球 Hankel 正系数。取径向分段线性截止 \(\chi\)，支于 \([R,5R/2]\)，在 \([3R/2,2R]\) 为一，斜率至多 \(2/R\)。实部测试给
\[
 \int|\nabla(\chi V)|^2
       =\int(k^2\chi^2+|\nabla\chi|^2)|V|^2
       \le(15/2)k^2 R M .
\]
故可选 \(s\in[3R/2,2R]\) 使 \(\int_{\partial B_s}|\nabla V|^2\le15k^2M\)，从而
\(\sum_j\int_{\partial B_s}|W_j V|^2\le60(kR)^2M\)。
在 (4) 乘 \(\mu/(kt)^2\)，用 \(\mu r^2/t^2=1/\mu\) 和 (2) 中 \(Q-1\ge14\)，得第二行，常数来自 \(6+3\cdot60\)。第三行用
\(e^{-ikr}\partial_e V=ik\mu B+\partial_e B\)
及前两行。此论证只用了一个常波数外场。下一步要用真零迹在整张斜平面消去未带权的入射交叉项。
