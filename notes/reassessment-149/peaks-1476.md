# 第 1476 轮　单实迹与所有一阶空间测试的球面反模型

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [共同荷](common-1007.md) · [乘积](product-1297.md) · [双峰](fixed-1475.md)

**纸笔候选，供独立反查。** 这里检验一道有意放松的推理。取 \(k=1,\theta=0\)，记
\(C(x)=\cos |x|/(4\pi |x|),\ S(x)=\sin |x|/(4\pi |x|),\ L=\Delta+1\)。
是否仅从下列信息即可在双峰分支推出 \(ab\to\infty\)？

* 固定填充体 K 的边界有实荷 \(\mu,\chi\)，分别受 \(aLm,bLm\) 绝对控制。m 是 K 内一个真 Dirichlet 第一模补零，非负、二范数一。
* 整解 \(F=\cos(d\cdot x)+S*\chi\) 在 K 上确切等于 \(C*\mu\)。
* \(A=-(\widehat\mu+i\widehat\chi)/(4\pi)\) 限制在单位频球上，满足单束光学恒等式 \(\|A\|_2^2=4\pi\Im A(d)\)。

答案为否。甚至可令 K 为固定圆球、\(a\downarrow0,\ ab\asymp1\)，以大偶数 n 为参数，使
\[
 \|\mu\|_{L^\infty(\partial K)}\lesssim a,\quad
 \|\chi\|_{L^\infty(\partial K)}\lesssim b,\qquad
 n\|F\|_{\infty,K}+\|\nabla F\|_{\infty,K}\lesssim a,\qquad
 T_e=\int(\omega\cdot e)^2|A|^2\,d\omega\asymp n
 \quad(e\perp d,\ |e|=1).
 \tag{1}
\]
于是任意有界可测权的零阶、一阶空间正交上界都可以同时成立。例如任意支于 K、总变差至多 b 的体或面测度 \(\eta\)，有
\(\left|\int Fd\eta\right|\lesssim ab/n,\ |\int\nabla Fd\eta|\lesssim ab\)。
这同时保留了 [1297 第二节](product-1297.md) 的二阶横向测试等式和 [1475](fixed-1475.md) 的双峰首项。**没有保留第二实迹 \(C*\chi=\sin(d\cdot x)-S*\mu\)**，没有把荷认作真差室的有符号法导，也没有构成原题同测对。

## 一　保持第一实迹，把光学定理化成一个标量方程

取 \(K=\overline{B_R(0)}\)，固定 \(R>\pi\) 避开所有球 Bessel 函数 \(j_l,y_l\) 的零点，可避因仅可数。m 取 \(R-\pi<r<R\) 内 \(\sin(R-r)/r\) 归一后补零，故 \(Lm\) 为内外球面上各一正常数乘面积测度。下文两荷均为外球面上的密度。写 \(p_l=2l+1,\ J_l=j_l(R),\ Y_l=y_l(R)\)，空间球面和频球面均以 d 为极轴，用 \(P_l(1)=1\) 的 Legendre 基。只用偶数 l，置
\[
 \chi_l=-\frac{(-1)^{l/2}p_l t_l}{R^2J_l},\qquad
 \mu_l=-\frac{(-1)^{l/2}p_l(1-t_l)}{R^2Y_l},
 \tag{2}
\]
下标指 \(P_l\) 的展开系数。\(t_l\) 实且最终为零。球面单层在内球对 \(P_l\) 的 S、C 乘子依次为 \(R^2 J_l j_l(r),-R^2 Y_l j_l(r)\)，由出射基本解按球谐分离即得。余弦入射的系数为 \((-1)^{l/2}p_l j_l(r)\)，所以第一实迹在整个闭球成立。对面积测度乘 \(P_l\) 作 Fourier 限制，乘子为 \(4\pi(-1)^{l/2}R^2 J_l\)，故
\[
 A=\sum_{l\ {\rm even}} p_l \big[(J_l/Y_l)(1-t_l)+it_l\big]P_l.
\]
正交性给光学方程
\[
 \mathcal D=\sum_{l\ {\rm even}}p_l
 \left[t_l(1-t_l)-(J_l/Y_l)^2(1-t_l)^2\right]=0.
 \tag{3}
\]

## 二　两次端点消去和一维根

固定 R 大阶渐近为
\(J_l=R^l/(2l+1)!!\,(1+O(1/l))\)，
\(Y_l=-(2l-1)!!/R^{l+1}\,(1+O(1/l))\)。
前一式对自变量换成 \(0\le r\le R+1\) 的相对级数余项一致，零点按提取 \(r^l\) 理解。可由半整数 Bessel 级数直接得，负半整数级数的相邻项绝对比至多 \(C_R/[(m+1)|m+1/2-l|]\le C_R'/l\)，其中 \(m\ge0\)。

令 \(t_l=1\) 于 \(l<n-2\)，\(t_l=0\) 于 \(l>n+2\)。其余取
\[
 t_n=1-u,\quad
 \tau=\frac{p_n J_{n+2}}{p_{n+2}J_n}\asymp n^{-2},\quad
 t_{n+2}=\tau(1-u),\quad
 1-t_{n-2}=\frac{Y_{n-2}}{p_{n-2}}
 \left[\frac{p_n u}{Y_n}-\frac{p_{n+2}(1-t_{n+2})}{Y_{n+2}}\right].
\]
这样 \(\chi_n+\chi_{n+2}=0,\ \mu_{n-2}+\mu_n+\mu_{n+2}=0\)，逐一都是密度系数的和。取 \(-2\tau\le u\le0\)，有 \(1-t_{n-2}=O(n^{-4})\)，且
\[
 \mathcal D=p_n u+p_{n+2}\tau+O(n^{-3}).
\]
确实三个调节项的二次误差总计 \(O(n^{-3})\)，\(l\ge n-2\) 的 \(J_l/Y_l\) 平方尾超代数小。两端异号，取根，允许 \(t_n>1\)。没有对单一方向的散射列假设球对称散射算子的逐阶幺正性。

## 三　压力和整解的一致控制

有 \(\|P_l-P_{l+2}\|_\infty\lesssim l^{-1/2}\)。直接在 Laplace 表示中写
\(z=\cos\vartheta+i\sin\vartheta\cos\psi\)，
\(P_l(\cos\vartheta)=\pi^{-1}\int_0^\pi z^l d\psi\)。
用 \(|1-z^2|\le C\sin\vartheta\)，
\(|z|^l\le\exp(-l\sin^2\vartheta\sin^2\psi/2)\) 积分即得，包含两极。

取固定足够大的 \(C_0\)，
\[
             b=C_0\sqrt n/J_n,\qquad
             a=C_0 J_n/\sqrt n .
\]
亮荷的 n 和 \(n+2\) 两项为 \(O(n/J_n)\) 乘上述差，较低各项绝对系数之和 \(O(n/J_{n-2})=O(1/(n J_n))\)。弱荷的三项各 \(O(J_n)\)，因 \(|Y_n|^{-1}\asymp nJ_n\)，且系数和为零。余尾 \(l\ge n+4\) 的绝对系数和为 \(O(n/|Y_{n+4}|)=O(J_n/n^2)\)。两处求和都只需相邻偶阶比 \(O(l^{-2})\)，低阶有限项另计。于是密度受 (1) 控制，增大 \(C_0\) 便有 \(|\mu|\le aLm,\ |\chi|\le bLm\)。

在 \(r\le R+1/n\)，整解 F 仍由系数 \(-R^2Y_l j_l(r)\mu_l\) 给出，超出 R 用整解级数，不把外侧单层当成内侧。令 \(s=r/R\)，三个主阶的乘子为
\[
          \frac{R}{2l+1}s^l(1+O(1/n)).
\]
可同时换成 \(R s^{n-2}/(2n+1)\)，绝对误差 \(O(n^{-2})\)，因 \(s^{n-2}|1-s^4|\lesssim1/n\) 在该范围成立。故三项用同一端点消去，总贡献 \(O(a/n)\)。高尾由原余弦级数绝对值控制，至多 \(C n j_{n+4}(R+1/n)=O(J_n/n^3)\)。得到 \(\sup_{B_{R+1/n}}|F|\lesssim a/n\)。内估计给 (1) 的梯度界，也给 \(\|\nabla^2 F\|_{\infty,K}\lesssim na\)。

## 四　双峰和缺失的物理条件

写 \(A_0=i\sum_{l\le n,\ l\ {\rm even}} p_l P_l=2\pi i[K_n(\cdot,d)+K_n(\cdot,-d)]\)，这里 \(K_n\) 是通常球面积下的投影核。由 (2)(3) 的参数范围，\(\|A-A_0\|_2=O(n^{-3/2})\)，且 \(n\log n=\log(1/a)+O(n)\)。有
\(\sum_{l\le n,\ l\ {\rm even}}p_lP_l=P_{n+1}'\)。
沿横向取方位平均，令 \(m'=n+1\)，则
\[
 \int(\omega\cdot e)^2 |A_0|^2=
 \pi\int_{-1}^1 (1-t^2)|P_{m'}'(t)|^2dt
 =\frac{2\pi m'(m'+1)}{2m'+1}.
\]
由此得 (1)。在本模型中 \(\widehat\mu\) 的频球范数超代数小，两实荷的 Fourier 限制均实，故
\(\int(-\partial_{ee} F)\,d\chi=(16\pi^2)^{-1}\int(\omega\cdot e)^2|\widehat\chi|^2\asymp n\)。
这也说明二阶上界的 n 不能只靠这些假设删去。

第二实迹在本例明确失败。\(C*\chi\) 在 K 内是偶函数，\(\sin(d\cdot x)-S*\mu\) 有非零奇部。且亮层在外球面 n 阶 Dirichlet 系数绝对值 \(\asymp 1/J_n\)，与第二实迹要求的一致有界不符。若要排除真件中的 \(ab=O(1)\)，需使用这些松弛条件以外的信息，例如同时处理亮相的余弦层和真实有符号法导的几何来源。本文不判断真件中此支可达性。
