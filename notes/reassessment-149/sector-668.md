# 第 668 轮　球场在复半径与复角度上的两项指数

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [666 实轴方法](poles-666.md) · [球的复延拓](../ball-nodal-rigidity.md)

## 1　不能沿连续路径同时保持有界

固定 \(k>0\)，单位球纯束总场为 \(F(r,s)=e^{ikrs}+E(r,s)\)，\(s=d\cdot\omega\)。两变量在 \(\mathbb C^*\times\mathbb C\) 上独立全纯。令 \(F^\#(r,s)=\overline{F(\bar r,\bar s)}\)。若 \(r\to r_0,\ r_0^2\notin\mathbb R\)，则不存在一条连续路径同时满足
\[
             |s|\to\infty,\qquad |F(r,s)|+|F^\#(r,s)|=O(1).                \tag{1}
\]
不声称任意离散子列都不可能。连续性是处理整数相位所必需的。

在 \(r\) 的任意紧集 \(K\Subset\mathbb C^*\) 上，写 \(\beta=\Re(iks/r)\)。下文证明对任意固定 \(\delta>0\)，
\[
 \begin{array}{ll}
 |E(r,s)|\le C_\delta(1+|s|)\exp\big(\max(\beta,\delta|s|)\big),\\
 E(r,s)=-r^{-1}e^{iks/r}\big(1+O_\delta(1/|s|)\big)
                         &(\beta\ge\delta|s|,\ |s|\to\infty).
 \end{array}                                                           \tag{2}
\]
对 \(E^\#\) 同样将 \(i\) 换成 \(-i\)，前系数仍为 \(-1/r\)。

先用 (2)。置 \(\alpha=\Re(ikrs)\)。因 \(r_0^2\notin\mathbb R\)，有 \(\max(|\alpha|,|\beta|)\ge c|s|\) 在端点附近成立。若 \(|\alpha|\) 主导，用入射增长的那一支和 (2) 第一行，强迫同号的 \(|\beta|\ge c|s|/2\)。若 \(|\beta|\) 主导，用反射项增长的那一支及第二行，强迫同号的 \(|\alpha|\ge c|s|/2\)。取 \(\delta<c/4\)。故足够靠后两者有同一固定符号 \(\epsilon\in\{1,-1\}\)。用增长的那一式抵消得
\[
                          e^{\epsilon ik(r-1/r)s}\longrightarrow 1/r_0 .
\]
在非零极限附近取一支对数。路径相位与此对数之差是连续的 \(2\pi i\mathbb Z\) 值函数，必恒定。因此 \(s\) 有界，矛盾。

## 2　归一化乘子的有限区间积分

用 [DLMF 球 Bessel 幂级数](https://dlmf.nist.gov/10.53) 定义
\[
 J_\ell(z)=\frac{(2\ell+1)!!}{z^\ell}j_\ell(z),\qquad
 H_\ell(z)=\frac{i z^{\ell+1}}{(2\ell-1)!!}h_\ell^{(1)}(z).
\]
在任意固定有界 \(z\) 集，二者均具有如下形式。对每个固定 \(T>0\)，有
\[
                 M_\ell=1+\int_0^T e^{-\ell x} f(x)\,dx
                              +O_T(e^{-\ell T}),                       \tag{3}
\]
其中 \(f\) 在 \([0,T]\) 一致有界，不依赖 \(\ell\)，可依赖参数。只需 \(\ell\) 充分大。

具体地，\(J_\ell\) 的第 \(j\ge1\) 项为 \((-z^2/4)^j/j!\) 乘
\[
 \frac1{\prod_{a=0}^{j-1}(\ell+3/2+a)}
   =\frac1{(j-1)!}\int_0^\infty
             e^{-\ell x}e^{-3x/2}(1-e^{-x})^{j-1}\,dx.
\]
\(H_\ell\) 中来自 \(j_\ell\) 的项由双阶乘一致小于任意固定指数尾，来自 \(-y_\ell\) 的归一项在 \(j\ge1\) 为 \((z^2/4)^j/j!\) 乘
\[
 \frac1{\prod_{a=0}^{j-1}(\ell-1/2-a)}
   =\frac1{(j-1)!}\int_0^\infty
             e^{-\ell x}e^{x/2}(e^x-1)^{j-1}\,dx\qquad(j\le\ell).
\]
两个积分用 \(e^{-x}\) 换元即可验证。后一幂级数 \(j>\ell\) 的项整体为超指数小量，因为相邻项的模比至多 \(C/[j|\ell-j+1/2|]\le C'/\ell\) 对所有 \(j\ge1\) 成立。从 \(T\) 到无穷的积分尾，在后一式中不计外部幂和阶乘，至多
\(e^{-\ell T}e^{(j-1/2)T}/(\ell-j+1/2)\)。乘回阶乘求和为 \(O_T(e^{-\ell T})\)。前式更直接。有限区间上的核级数可延至全部 \(j\)，延长的尾有两个阶乘压制。得 (3)。

形如 (3) 的序列对乘法及求倒数封闭。乘法取卷积，截断 \(x+y>T\) 部分至多 \(O_T(e^{-\ell T})\)。求逆的核取 \(\sum_{p\ge1}(-1)^p f^{*p}\)，因 \(|f^{*p}(x)|\le\|f\|_\infty^p x^{p-1}/(p-1)!\) 一致收敛。相乘后用 \(M_\ell\to1\) 即得逆的误差。特别
\[
             D_\ell(r)=J_\ell(k)\frac{H_\ell(kr)}{H_\ell(k)}-J_\ell(k/r)
                =\int_0^T e^{-\ell x} f_r(x)\,dx+O_T(e^{-\ell T}) .       \tag{4}
\]
\(H_\ell(k)\ne0\) 由实正参数的 Wronskian 得到，增加误差常数可把有限个初阶也包括在内。

## 3　精确平面波相减

由球散射展开及[平面波的球谐展开](https://dlmf.nist.gov/10.60#E7)，
\[
       -r E(r,s)-e^{iks/r}
       =\sum_{\ell\ge0}\frac{(ik/r)^\ell}{(2\ell-1)!!}P_\ell(s)D_\ell(r).
\]
约定 \((-1)!!=1\)。用 [666 §4](poles-666.md) 的 Legendre 积分和
\[
 \frac{2^\ell\ell!}{(2\ell-1)!!}=(2\ell+1)\int_0^1(1-v^2)^\ell\,dv
\]
（右端每阶用分部积分）代入 (4)。核项为
\[
 \frac1\pi\int_0^T\!\int_0^1\!\int_0^\pi f_r(x)(2Z+1)e^Z\,du\,dv\,dx,\quad
 Z=\frac{ik e^{-x}}{2r}(s+\sqrt{s^2-1}\cos u)(1-v^2).
\]
所有换序由绝对可和支配。取大 \(|s|\) 时与 \(s\) 渐近的根，
\[
 \Re Z=\beta h+O_K(1/|s|),\qquad
 h=e^{-x}(1-v^2)(1+\cos u)/2\in[0,1].
\]
(4) 中的误差按项取模可用同一积分在 \(x=T\) 将 \(Z\) 换成 \(|Z|\)，并另乘常数。选 \(T\) 充分大使 \(k e^{-T}/\min_K|r|<\delta/2\)，误差即 \(O((1+|s|)e^{\delta|s|/2})\)。得 (2) 第一行。在 \(\beta\ge\delta|s|\) 时用
\(1-h\ge c_T(x+v^2+u^2)\)，核项至多
\(C(1+|s|)\beta^{-2}e^\beta\)，得第二行。

## 4　核验范围

此式比较同一球纯束的两个精确指数，主项相位为 \(k s/r\)，不是仅在实方向成立的远场近似。有限复半径域的常数随紧集变化，在无穷远处仍须改用[原来的统一大半径估计](../ball-nodal-rigidity.md)。未处理 \(r^2\in\mathbb R\) 时的逃逸，因此后续只能在严格避开两坐标轴的复半径域使用 (1)。
